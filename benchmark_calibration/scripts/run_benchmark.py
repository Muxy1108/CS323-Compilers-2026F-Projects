#!/usr/bin/env python3
"""Build historical packages and run one uniform 21-round benchmark session.

This script never edits compiler source, submission archives, or existing tests.
All build and native artifacts are placed in an isolated temporary work tree.
Compact manifests, verification results, raw timings, and static metrics are
written under benchmark_calibration/data/.
"""

from __future__ import annotations

import argparse
import collections
import concurrent.futures
import csv
import gzip
import hashlib
import json
import os
import random
import re
import resource
import shutil
import statistics
import subprocess as sp
import sys
import tarfile
import tempfile
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[2]
HERE = ROOT / "benchmark_calibration"
DATA = HERE / "data"
ANTLR = Path(os.environ.get("ANTLR_JAR", "/tmp/antlr.jar")).resolve()
WORK = Path(os.environ.get("CAL_WORK", "/tmp/p6-benchmark-calibration")).resolve()
JAVA = shutil.which(os.environ.get("JAVA", "java")) or "java"
JAVAC = shutil.which(os.environ.get("JAVAC", "javac")) or "javac"
CLANG = os.environ.get("CLANG", "clang-19")
OPT = os.environ.get("OPT", "opt-19")
CPU = int(os.environ.get("CAL_CPU", "2"))
ROUNDS = int(os.environ.get("CAL_ROUNDS", "21"))
STACK_BYTES = 128 * 1024 * 1024
FRAMEWORK_COMMIT = "96b7dbc"


@dataclass(frozen=True)
class Version:
    name: str
    archive: Path
    role: str
    note: str


VERSIONS = [
    Version("v0", ROOT / "submission_v0.zip", "reference",
            "Pre-v1 archive retained as an extra B04 reference."),
    Version("v1", ROOT / "submission_v1.zip", "historical",
            "Actual v1 submission archive."),
    Version("v2", ROOT / "submission_v2.zip", "historical",
            "Actual v2 submission archive."),
    Version("v3", ROOT / "submission_v3.zip", "historical",
            "Actual v3 submission archive."),
    Version("v4", ROOT / "submission_v4.zip", "historical",
            "Actual v4 submission archive."),
    Version("v5", ROOT / "submission_v5.zip", "historical",
            "Actual v5 submission archive."),
    Version("v6.0", ROOT / "forensics/v6_b03/build/M3L/submission.zip", "historical",
            "Actual v6.0 M3L submission archive."),
    Version("v6.1", ROOT / "submission_v6.zip", "historical",
            "Actual v6.1 D submission archive; root filename is submission_v6.zip."),
]


def digest_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def digest_file(path: Path) -> str:
    return digest_bytes(path.read_bytes())


def zip_members(path: Path) -> dict[str, str]:
    with ZipFile(path) as archive:
        return {
            info.filename: digest_bytes(archive.read(info.filename))
            for info in archive.infolist()
            if not info.is_dir()
        }


def run(args: list[str | Path], **kwargs: Any) -> sp.CompletedProcess:
    return sp.run([str(item) for item in args], check=True, capture_output=True, **kwargs)


def write_csv(path: Path, rows: list[dict[str, Any]]) -> None:
    if not rows:
        path.write_text("")
        return
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "wt", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def read_csv(path: Path) -> list[dict[str, str]]:
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="") as stream:
        return list(csv.DictReader(stream))


def stack_cap() -> None:
    _, hard = resource.getrlimit(resource.RLIMIT_STACK)
    if hard != resource.RLIM_INFINITY and STACK_BYTES > hard:
        raise RuntimeError(f"stack hard limit {hard} is below {STACK_BYTES}")
    resource.setrlimit(resource.RLIMIT_STACK, (STACK_BYTES, hard))


def materialize_standard_suite() -> list[dict[str, Any]]:
    """Materialize the frozen 176-input v5 suite and the 27-input B04 anchor."""
    suite = WORK / "suite"
    suite.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    env["V5_WORK"] = str(WORK)
    env["ANTLR_JAR"] = str(ANTLR)
    sp.run(
        [sys.executable, "-B", str(ROOT / "v5_experiments/workloads.py")],
        cwd=ROOT,
        env=env,
        check=True,
        capture_output=True,
    )
    rows = json.loads((suite / "manifest.json").read_text())
    frozen_reference = {
        row["id"]: row
        for row in json.loads(
            (ROOT / "v5_experiments/evidence/suite.json").read_text()
        )
    }
    if len(rows) != 176:
        raise RuntimeError(f"expected 176 standard inputs, found {len(rows)}")
    for row in rows:
        ref = frozen_reference[row["id"]]
        if row["program"] != ref["program"]:
            raise RuntimeError(f"suite order drift at {row['id']}")
        if digest_file(suite / f"{row['program']}.spl") != ref["spl_sha256"]:
            raise RuntimeError(f"source hash drift for {row['program']}")
        row["suite"] = "standard"
        row["branch"] = row["category"]
        row["weight_hint"] = 1.0

    # Add the already-frozen B04 v1 gate, which is part of the v6 benchmark suite.
    frozen_dir = ROOT / "forensics/v6_b03/frozen"
    for stdin_path in sorted(frozen_dir.glob("*.stdin")):
        stem = stdin_path.stem
        program = stem.rsplit("-", 1)[0]
        source_path = frozen_dir / f"{program}.spl"
        stdout_path = frozen_dir / f"{stem}.stdout"
        if not source_path.is_file() or not stdout_path.is_file():
            raise RuntimeError(f"incomplete frozen B04 case {stem}")
        shutil.copy2(source_path, suite / source_path.name)
        identifier = f"f-{stem}"
        payload = stdin_path.read_bytes()
        expected = stdout_path.read_bytes()
        (suite / f"{identifier}.out").write_bytes(expected)
        rows.append(
            {
                "id": identifier,
                "program": program,
                "category": "frozen",
                "branch": "B04",
                "aliases": [program],
                "families": ["frozen-b04-v1-gate"],
                "suite": "standard",
                "timed": True,
                "stdin": payload.hex(),
                "expected": expected.hex(),
                "weight_hint": 8.0 if program.startswith("padded-")
                else 4.0 if program.startswith("padded_reverse-")
                else 3.0,
            }
        )
    return rows


def materialize_micro_suite(rows: list[dict[str, Any]]) -> None:
    """Add newly authored mechanism microbenchmarks from a frozen manifest."""
    micro_dir = HERE / "benchmarks/micro"
    manifest_path = micro_dir / "manifest.json"
    if not manifest_path.is_file():
        return
    suite = WORK / "suite"
    manifest = json.loads(manifest_path.read_text())
    for item in manifest:
        program = item["program"]
        source = micro_dir / f"{program}.spl"
        if not source.is_file():
            raise RuntimeError(f"missing microbenchmark source {source}")
        shutil.copy2(source, suite / source.name)
        for index, entry in enumerate(item["inputs"]):
            identifier = f"m-{program}-{index + 1}"
            stdin = (entry["stdin"] + "\n").encode()
            (suite / f"{identifier}.in").write_bytes(stdin)
            # Microbenchmark references are generated below from independent C.
            rows.append(
                {
                    "id": identifier,
                    "program": program,
                    "category": "micro",
                    "branch": item["branch"],
                    "aliases": [program],
                    "families": ["mechanism-microbenchmark", item["mechanism"]],
                    "suite": "micro",
                    "timed": True,
                    "stdin": stdin.hex(),
                    "expected": None,
                    "weight_hint": 1.0,
                    "reference_c": item["reference_c"],
                }
            )


def materialize_suite() -> list[dict[str, Any]]:
    rows = materialize_standard_suite()
    materialize_micro_suite(rows)
    selection = {
        row["id"]
        for row in read_csv(
            ROOT / "v5_experiments/evidence/selection-independent.csv"
        )
        if row["included"] == "True"
    }
    for row in rows:
        if row["suite"] == "standard":
            if row["category"] == "frozen":
                row["timed"] = True
            else:
                row["timed"] = row["id"] in selection
    return rows


def generate_references(rows: list[dict[str, Any]], jobs: int) -> None:
    suite = WORK / "suite"

    def compile_and_run(row: dict[str, Any]) -> None:
        if row.get("expected") is not None:
            (suite / f"{row['id']}.out").write_bytes(bytes.fromhex(row["expected"]))
            return
        identifier = row["id"]
        binary = suite / f"ref-{identifier}"
        if "reference_c" in row:
            code = (ROOT / "runtime/runtime.c").read_text() + "\n" + row["reference_c"]
            ref_source = suite / f"ref-{identifier}.c"
            ref_source.write_text(code)
        else:
            ref_source = suite / f"{row['program']}.c"
        run(
            [CLANG, "-O1", "-fwrapv", ref_source, "-o", binary],
            timeout=120,
        )
        stdin = bytes.fromhex(row["stdin"])
        output = sp.check_output([str(binary)], input=stdin, timeout=90)
        (suite / f"{identifier}.out").write_bytes(output)
        row["expected"] = output.hex()

    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        list(pool.map(compile_and_run, rows))


def prepare_version_tree(version: Version) -> Path:
    tree = WORK / "builds" / version.name
    if tree.exists():
        shutil.rmtree(tree)
    tree.mkdir(parents=True)
    archive = version.archive
    if not archive.is_file():
        raise FileNotFoundError(archive)
    with ZipFile(archive) as zf:
        names = [
            info.filename
            for info in zf.infolist()
            if not info.is_dir()
        ]
        unexpected = [
            name for name in names
            if name != "Splc.g4"
            and not (
                name.startswith("src/main/java/impl/")
                and name.endswith(".java")
            )
        ]
        if unexpected:
            raise RuntimeError(f"{archive} has unexpected members: {unexpected}")
        zf.extractall(tree)
    for name in (
        "Makefile",
        "SplLexer.g4",
        "runtime/runtime.c",
        "src/main/java/Main.java",
        "benchmarks/b04/Batch.java",
    ):
        src = ROOT / name
        dst = tree / name
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
    return tree


def build_version(version: Version) -> dict[str, Any]:
    tree = prepare_version_tree(version)
    log = tree / "build.log"
    with log.open("wb") as stream:
        sp.run(
            [
                "make",
                "build",
                f"ANTLR_JAR={ANTLR}",
                f"JAVA={JAVA}",
                f"JAVAC={JAVAC}",
            ],
            cwd=tree,
            stdout=stream,
            stderr=sp.STDOUT,
            check=True,
            timeout=300,
        )
        lint = tree / "target/lint"
        lint.mkdir(parents=True, exist_ok=True)
        sp.run(
            [
                JAVAC,
                "--release",
                "17",
                "-encoding",
                "UTF-8",
                "-cp",
                f"{tree / 'target/project.jar'}:{ANTLR}",
                "-d",
                str(lint),
                str(ROOT / "benchmarks/b04/Batch.java"),
            ],
            cwd=tree,
            stdout=stream,
            stderr=sp.STDOUT,
            check=True,
            timeout=120,
        )
    return {
        "version": version.name,
        "archive": str(version.archive.relative_to(ROOT)),
        "archive_sha256": digest_file(version.archive),
        "tree": str(tree),
        "project_jar": str(tree / "target/project.jar"),
        "project_jar_sha256": digest_file(tree / "target/project.jar"),
        "source_sha256": {
            name: digest for name, digest in zip_members(version.archive).items()
        },
    }


def emit_ir(version: Version, builds: dict[str, Any], programs: list[str], jobs: int) -> dict[str, str]:
    tree = Path(builds[version.name]["tree"])
    folder = WORK / "native" / version.name
    folder.mkdir(parents=True, exist_ok=True)
    suite = WORK / "suite"
    classpath = f"{tree / 'target/project.jar'}:{ANTLR}:{tree / 'target/lint'}"
    base = [JAVA, "-XX:ActiveProcessorCount=1", "-cp", classpath, "Batch"]
    sources = [suite / f"{program}.spl" for program in programs]
    for path in sources:
        (folder / f"{path.name}.ll").unlink(missing_ok=True)
    result = sp.run(
        [*base, *(str(path) for path in sources)],
        cwd=folder,
        capture_output=True,
        timeout=300,
    )
    (folder / "emit.log").write_bytes(result.stderr)
    errors: dict[str, str] = {}
    for program in programs:
        ir = folder / f"{program}.spl.ll"
        if ir.is_file():
            continue
        attempt = sp.run(
            [*base, str(suite / f"{program}.spl")],
            cwd=folder,
            capture_output=True,
            timeout=120,
        )
        with (folder / "emit.log").open("ab") as stream:
            stream.write(attempt.stderr)
        if not ir.is_file():
            errors[program] = attempt.stderr.decode(errors="replace")[-500:]
    return errors


def compile_native(version: Version, builds: dict[str, Any], program: str) -> dict[str, Any]:
    tree = Path(builds[version.name]["tree"])
    folder = WORK / "native" / version.name
    ir = folder / f"{program}.spl.ll"
    asm = folder / f"{program}.s"
    exe = folder / f"{program}.exe"
    try:
        run([OPT, "-passes=verify", "-disable-output", ir], timeout=90)
        run([CLANG, "-O0", "-S", ir, "-o", asm], timeout=90)
        run(
            [CLANG, "-O0", ir, tree / "runtime/runtime.c", "-o", exe],
            timeout=120,
        )
    except (sp.CalledProcessError, sp.TimeoutExpired) as exc:
        detail = str(exc)
        if isinstance(exc, sp.CalledProcessError):
            detail = exc.stderr.decode(errors="replace")[-800:]
        (folder / f"{program}.failure").write_text(detail)
        return {"program": program, "status": "LLVM_OR_CLANG", "detail": detail}
    return {"program": program, "status": "OK", "detail": ""}


def verify_version(
    version: Version,
    builds: dict[str, Any],
    rows: list[dict[str, Any]],
    jobs: int,
) -> list[dict[str, Any]]:
    version_dir = Path(builds[version.name]["tree"])
    folder = WORK / "native" / version.name
    programs = sorted({row["program"] for row in rows})
    emit_errors = emit_ir(version, builds, programs, jobs)
    verification: list[dict[str, Any]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        compiled = list(pool.map(lambda p: compile_native(version, builds, p), programs))
    by_program = {row["program"]: row for row in compiled}
    suite = WORK / "suite"
    for row in rows:
        program = row["program"]
        compiled_row = by_program[program]
        if program in emit_errors:
            verification.append(
                {
                    "version": version.name,
                    "id": row["id"],
                    "program": program,
                    "suite": row["suite"],
                    "branch": row["branch"],
                    "status": "EMIT",
                    "detail": emit_errors[program],
                }
            )
            continue
        if compiled_row["status"] != "OK":
            verification.append(
                {
                    "version": version.name,
                    "id": row["id"],
                    "program": program,
                    "suite": row["suite"],
                    "branch": row["branch"],
                    "status": compiled_row["status"],
                    "detail": compiled_row["detail"],
                }
            )
            continue
        exe = folder / f"{program}.exe"
        stdin = bytes.fromhex(row["stdin"])
        expected = (suite / f"{row['id']}.out").read_bytes()
        try:
            completed = sp.run(
                [str(exe)],
                input=stdin,
                capture_output=True,
                timeout=90,
            )
            if completed.returncode != 0:
                status = "NATIVE_EXIT"
                detail = f"exit {completed.returncode}: {completed.stderr.decode(errors='replace')[-300:]}"
            elif completed.stdout != expected:
                status = "OUTPUT"
                detail = f"expected {expected[:80]!r}, got {completed.stdout[:80]!r}"
            else:
                status = "PASS"
                detail = ""
        except sp.TimeoutExpired:
            status = "TIMEOUT"
            detail = "90 seconds"
        verification.append(
            {
                "version": version.name,
                "id": row["id"],
                "program": program,
                "suite": row["suite"],
                "branch": row["branch"],
                "status": status,
                "detail": detail,
            }
        )
    return verification


def structure_metrics(version: Version, program: str) -> dict[str, Any]:
    folder = WORK / "native" / version.name
    ir_path = folder / f"{program}.spl.ll"
    asm_path = folder / f"{program}.s"
    exe_path = folder / f"{program}.exe"
    ir = ir_path.read_text()
    asm = asm_path.read_text()
    size_text = sp.check_output(["size", "-A", str(exe_path)], text=True)
    text_bytes = int(re.search(r"(?m)^\.text\s+(\d+)", size_text).group(1))
    memory = collections.Counter()
    cyclic = collections.Counter()
    function_blocks = 0
    for function in re.findall(r"(?ms)^define .*?^}", ir):
        parts = re.split(r"(?m)^([\w.]+):.*$", function)
        bodies = dict(zip(parts[1::2], parts[2::2]))
        function_blocks += len(bodies)
        edges = {
            label: re.findall(r"label %([\w.]+)", body)
            for label, body in bodies.items()
        }
        for label, body in bodies.items():
            features = collections.Counter(
                {
                    inst: body.count(f" {inst} ")
                    for inst in ("load", "store", "getelementptr", "call")
                }
            )
            memory.update(features)
            todo = edges[label].copy()
            seen: set[str] = set()
            while todo:
                successor = todo.pop()
                if successor == label:
                    cyclic.update(features)
                    break
                if successor not in seen:
                    todo.extend(edges.get(successor, []))
                    seen.add(successor)
    return {
        "version": version.name,
        "program": program,
        "ir_instructions": len(re.findall(r"(?m)^  [^;\s]", ir)),
        "basic_blocks": function_blocks,
        "functions": len(re.findall(r"(?m)^define ", ir)),
        "ir_loads": memory["load"],
        "ir_stores": memory["store"],
        "ir_geps": memory["getelementptr"],
        "ir_calls": memory["call"],
        "loop_loads": cyclic["load"],
        "loop_stores": cyclic["store"],
        "loop_geps": cyclic["getelementptr"],
        "loop_calls": cyclic["call"],
        "phi": ir.count(" phi "),
        "ptr_phi": ir.count(" phi ptr "),
        "ptr_compare": len(re.findall(r"icmp \w+ ptr", ir)),
        "vector_ir": len(re.findall(r"<\d+ x i32>", ir)),
        "asm_instructions": len(re.findall(r"(?m)^\s*[a-z][\w.]*\s", asm)),
        "asm_calls": len(re.findall(r"(?m)^\s+call", asm)),
        "asm_spills": asm.count("Spill"),
        "asm_reloads": asm.count("Reload"),
        "text_bytes": text_bytes,
        "exe_bytes": exe_path.stat().st_size,
        "ir_sha256": digest_file(ir_path),
        "asm_sha256": digest_file(asm_path),
        "exe_sha256": digest_file(exe_path),
    }


def measure_once(exe: Path, stdin: bytes, expected: bytes, timeout: int = 90) -> tuple[float, float]:
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    wall_before = time.perf_counter_ns()
    completed = sp.run(
        [str(exe)],
        input=stdin,
        capture_output=True,
        timeout=timeout,
    )
    wall_after = time.perf_counter_ns()
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    cpu_us = (
        (after.ru_utime - before.ru_utime)
        + (after.ru_stime - before.ru_stime)
    ) * 1_000_000
    wall_us = (wall_after - wall_before) / 1_000
    if completed.returncode != 0:
        raise RuntimeError(
            f"timed run failed with exit {completed.returncode}: "
            f"{completed.stderr.decode(errors='replace')[-300:]}"
        )
    if completed.stdout != expected:
        raise RuntimeError("timed run stdout mismatch")
    return round(cpu_us, 1), round(wall_us, 1)


def time_suite(
    versions: list[Version],
    rows: list[dict[str, Any]],
    verification: list[dict[str, Any]],
    rounds: int,
) -> tuple[list[dict[str, Any]], list[dict[str, Any]]]:
    os.sched_setaffinity(0, {CPU})
    stack_cap()
    valid = {
        (row["version"], row["id"])
        for row in verification
        if row["status"] == "PASS"
    }
    timed_rows = [row for row in rows if row["timed"]]
    rng = random.Random(20261214)
    raw: list[dict[str, Any]] = []
    input_summary: list[dict[str, Any]] = []
    suite = WORK / "suite"
    raw_path = DATA / "raw_timing.csv.gz"
    progress_path = DATA / "timing_progress.json"
    started = time.time()
    for index, row in enumerate(timed_rows, 1):
        identifier = row["id"]
        program = row["program"]
        expected = (suite / f"{identifier}.out").read_bytes()
        stdin = bytes.fromhex(row["stdin"])
        configs = [version for version in versions if (version.name, identifier) in valid]
        if not configs:
            continue
        # Share one measurement for byte-identical executables within this input.
        by_hash: dict[str, list[Version]] = collections.defaultdict(list)
        for version in configs:
            exe = WORK / "native" / version.name / f"{program}.exe"
            by_hash[digest_file(exe)].append(version)
        groups = list(by_hash.values())
        reps = {group[0].name: group[0] for group in groups}
        exe_by_rep = {
            group[0].name: WORK / "native" / group[0].name / f"{program}.exe"
            for group in groups
        }
        samples: dict[str, list[tuple[float, float, int]]] = collections.defaultdict(list)
        # Warmup one execution of every distinct binary before timed rounds.
        for rep_name in sorted(reps):
            measure_once(exe_by_rep[rep_name], stdin, expected)
        for round_index in range(1, rounds + 1):
            rep_names = sorted(reps)
            rng.shuffle(rep_names)
            for order, rep_name in enumerate(rep_names, 1):
                cpu_us, wall_us = measure_once(
                    exe_by_rep[rep_name], stdin, expected
                )
                samples[rep_name].append((cpu_us, wall_us, order))
        # Map each executable group to all versions that share it.
        by_rep_versions = {
            group[0].name: [version.name for version in group]
            for group in groups
        }
        for rep_name, observations in samples.items():
            cpu_values = [item[0] for item in observations]
            wall_values = [item[1] for item in observations]
            for version_name in by_rep_versions[rep_name]:
                for round_index, (cpu_us, wall_us, order) in enumerate(observations, 1):
                    raw.append(
                        {
                            "version": version_name,
                            "id": identifier,
                            "program": program,
                            "suite": row["suite"],
                            "branch": row["branch"],
                            "round": round_index,
                            "order": order,
                            "measured_as": rep_name,
                            "cpu_us": cpu_us,
                            "wall_us": wall_us,
                        }
                    )
                sorted_cpu = sorted(cpu_values)
                median = statistics.median(sorted_cpu)
                q1 = statistics.quantiles(sorted_cpu, n=4, method="inclusive")[0]
                q3 = statistics.quantiles(sorted_cpu, n=4, method="inclusive")[2]
                mean = statistics.fmean(sorted_cpu)
                stdev = statistics.stdev(sorted_cpu) if len(sorted_cpu) > 1 else 0.0
                input_summary.append(
                    {
                        "version": version_name,
                        "id": identifier,
                        "program": program,
                        "suite": row["suite"],
                        "branch": row["branch"],
                        "families": "|".join(row["families"]),
                        "stdin": row["stdin"],
                        "median_us": median,
                        "q1_us": q1,
                        "q3_us": q3,
                        "min_us": min(sorted_cpu),
                        "max_us": max(sorted_cpu),
                        "mean_us": round(mean, 2),
                        "stdev_us": round(stdev, 2),
                        "relative_iqr": round((q3 - q1) / median, 6) if median else "",
                        "cv": round(stdev / mean, 6) if mean else "",
                        "median_wall_us": statistics.median(wall_values),
                        "measured_as": rep_name,
                        "rounds": len(sorted_cpu),
                    }
                )
        # Keep a durable checkpoint after every input.
        write_csv(raw_path, raw)
        write_csv(DATA / "per_input_timing.csv", input_summary)
        progress_path.write_text(
            json.dumps(
                {
                    "completed_inputs": index,
                    "total_inputs": len(timed_rows),
                    "current_id": identifier,
                    "elapsed_seconds": round(time.time() - started, 1),
                },
                indent=2,
            )
            + "\n"
        )
        print(
            f"[time {index}/{len(timed_rows)}] {identifier} {program} "
            f"({len(configs)} versions, {len(groups)} unique binaries)",
            flush=True,
        )
    return raw, input_summary


def environment_manifest() -> dict[str, Any]:
    cpuinfo = Path("/proc/cpuinfo").read_text()
    cpu_model = next(
        line.split(":", 1)[1].strip()
        for line in cpuinfo.splitlines()
        if line.startswith("model name")
    )
    return {
        "date_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "repository_head": sp.check_output(
            ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True
        ).strip(),
        "framework_commit": sp.check_output(
            ["git", "rev-parse", FRAMEWORK_COMMIT], cwd=ROOT, text=True
        ).strip(),
        "java": sp.check_output([JAVA, "-version"], stderr=sp.STDOUT, text=True).strip(),
        "javac": sp.check_output(
            [JAVAC, "-version"], stderr=sp.STDOUT, text=True
        ).strip(),
        "clang": sp.check_output([CLANG, "--version"], text=True).strip(),
        "opt": sp.check_output([OPT, "--version"], text=True).strip(),
        "antlr_jar": str(ANTLR),
        "antlr_sha256": digest_file(ANTLR),
        "cpu_model": cpu_model,
        "logical_cpus": os.cpu_count(),
        "pinned_cpu": CPU,
        "rounds": ROUNDS,
        "stack_bytes": STACK_BYTES,
        "compiler_jvm_flags": "Makefile defaults; no -D optimization overrides",
        "native_compile": f"{CLANG} -O0 program.ll runtime/runtime.c -o program",
        "native_verify": f"{OPT} -passes=verify -disable-output program.ll",
        "timing": "subprocess user+system CPU time via RUSAGE_CHILDREN; 1 warmup + interleaved rounds",
        "python": sys.version,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--stage",
        choices=("all", "build", "verify", "time"),
        default="all",
    )
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--rounds", type=int, default=ROUNDS)
    args = parser.parse_args()
    if not ANTLR.is_file():
        raise FileNotFoundError(f"ANTLR jar not found: {ANTLR}")
    DATA.mkdir(parents=True, exist_ok=True)
    WORK.mkdir(parents=True, exist_ok=True)
    rows = materialize_suite()
    generate_references(rows, args.jobs)
    # Public manifests record every input and expected-output hash.
    public_rows = []
    for row in rows:
        public_rows.append(
            {
                "id": row["id"],
                "program": row["program"],
                "branch": row["branch"],
                "category": row["category"],
                "suite": row["suite"],
                "families": row["families"],
                "timed": row["timed"],
                "stdin_sha256": digest_bytes(bytes.fromhex(row["stdin"])),
                "stdout_sha256": digest_bytes(bytes.fromhex(row["expected"])),
                "weight_hint": row["weight_hint"],
            }
        )
    (DATA / "benchmark_manifest.json").write_text(
        json.dumps(public_rows, indent=2) + "\n"
    )
    environment = environment_manifest()
    (DATA / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")

    builds: dict[str, Any] = {}
    for version in VERSIONS:
        if args.stage in ("all", "build"):
            print(f"[build] {version.name}: {version.archive}", flush=True)
            builds[version.name] = build_version(version)
    if args.stage == "build":
        (DATA / "version_identities.json").write_text(
            json.dumps(builds, indent=2) + "\n"
        )
        return
    # Recover build identity if verification/timing is run in a new process.
    for version in VERSIONS:
        if version.name not in builds:
            tree = WORK / "builds" / version.name
            if not (tree / "target/project.jar").is_file():
                raise RuntimeError(f"missing build for {version.name}: {tree}")
            builds[version.name] = {
                "version": version.name,
                "archive": str(version.archive.relative_to(ROOT)),
                "archive_sha256": digest_file(version.archive),
                "tree": str(tree),
                "project_jar": str(tree / "target/project.jar"),
                "project_jar_sha256": digest_file(tree / "target/project.jar"),
                "source_sha256": zip_members(version.archive),
            }
    (DATA / "version_identities.json").write_text(
        json.dumps(builds, indent=2) + "\n"
    )

    verification: list[dict[str, Any]] = []
    for version in VERSIONS:
        if args.stage in ("all", "verify"):
            print(f"[verify] {version.name}", flush=True)
            verification.extend(verify_version(version, builds, rows, args.jobs))
        else:
            saved = DATA / "verification.csv.gz"
            if saved.is_file():
                verification.extend(
                    row for row in read_csv(saved) if row["version"] == version.name
                )
    if args.stage in ("all", "verify"):
        write_csv(DATA / "verification.csv.gz", verification)
        status_counts = collections.Counter(
            (row["version"], row["status"]) for row in verification
        )
        for version in VERSIONS:
            values = {
                status: count
                for (name, status), count in status_counts.items()
                if name == version.name
            }
            print(f"[verify] {version.name}: {values}", flush=True)

    # Static metrics for every successfully compiled program/version.
    static_rows: list[dict[str, Any]] = []
    programs = sorted({row["program"] for row in rows})
    for version in VERSIONS:
        folder = WORK / "native" / version.name
        for program in programs:
            ir = folder / f"{program}.spl.ll"
            asm = folder / f"{program}.s"
            exe = folder / f"{program}.exe"
            if ir.is_file() and asm.is_file() and exe.is_file():
                try:
                    static_rows.append(structure_metrics(version, program))
                except Exception as exc:
                    print(f"[static] {version.name}/{program}: {exc}", file=sys.stderr)
    write_csv(DATA / "static_metrics.csv", static_rows)

    if args.stage in ("all", "time"):
        _, input_summary = time_suite(VERSIONS, rows, verification, args.rounds)
        write_csv(DATA / "per_input_timing.csv", input_summary)


if __name__ == "__main__":
    main()
