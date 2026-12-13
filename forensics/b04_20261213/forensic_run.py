#!/usr/bin/env python3
"""Unified v1/v2/v3 B04 IR, assembly, correctness, and timing harness."""

import csv
import hashlib
import json
import os
import random
import re
import resource
import statistics
import subprocess as sp
import sys
from pathlib import Path


ROOT = Path("/tmp/b04-forensics-20261213")
WORKTREES = {
    "v1": ROOT / "worktrees/v1",
    "v2": ROOT / "worktrees/v2",
    "v3": ROOT / "worktrees/v3",
}
ARTIFACTS = ROOT / "artifacts"
ANTLR = Path("/tmp/antlr.jar")
CLANG = "clang-19"
OPT = "opt-19"
ROUNDS = 21
CPU = min(os.sched_getaffinity(0))

sys.path.insert(0, str(WORKTREES["v3"] / "benchmarks/b04"))
from cases import cases  # noqa: E402


def checked(command, **kwargs):
    return sp.run(command, check=True, text=True, **kwargs)


def reference(case):
    name, code, inputs = case
    executable = ARTIFACTS / "references" / name
    executable.parent.mkdir(parents=True, exist_ok=True)
    code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
    runtime = (WORKTREES["v1"] / "runtime/runtime.c").read_text()
    checked(
        [CLANG, "-O1", "-fwrapv", "-x", "c", "-", "-o", str(executable)],
        input=runtime + code,
    )
    return [sp.check_output([executable], input=(item + "\n").encode()) for item in inputs]


def emit(version, name, code, directory):
    worktree = WORKTREES[version]
    source = directory / (name + ".spl")
    ll = directory / (name + ".ll")
    asm = directory / (name + ".s")
    exe = directory / (name + ".exe")
    source.write_text(code)
    checked(
        [
            "java",
            "-XX:ActiveProcessorCount=1",
            "-cp",
            f"{worktree}/target/project.jar:{ANTLR}",
            "Main",
            "--emit-ir",
            str(source),
        ],
        stdout=ll.open("w"),
    )
    checked([OPT, "-passes=verify", "-disable-output", str(ll)])
    checked(
        [
            CLANG,
            "-Wno-override-module",
            "-O0",
            "-S",
            str(ll),
            "-o",
            str(asm),
        ]
    )
    checked(
        [
            CLANG,
            "-Wno-override-module",
            "-O0",
            str(ll),
            str(WORKTREES["v1"] / "runtime/runtime.c"),
            "-o",
            str(exe),
        ]
    )
    return ll, asm, exe


def cyclic_memory(ir):
    loads = stores = 0
    for function in re.findall(r"(?ms)^define .*?^}", ir):
        parts = re.split(r"(?m)^(\S+):$", function)
        bodies = dict(zip(parts[1::2], parts[2::2]))
        edges = {label: re.findall(r"label %([\w.]+)", body) for label, body in bodies.items()}
        for start, body in bodies.items():
            todo = edges[start].copy()
            seen = set()
            while todo:
                label = todo.pop()
                if label == start:
                    loads += body.count(" load ")
                    stores += body.count(" store ")
                    break
                if label not in seen:
                    seen.add(label)
                    todo.extend(edges[label])
    return loads, stores


def metrics(ll, asm):
    ir = ll.read_text()
    assembly = asm.read_text()
    functions = re.findall(r"(?ms)^define .*?^}", ir)
    ir_lines = [line for line in ir.splitlines() if line.startswith("  ")]
    loop_loads, loop_stores = cyclic_memory(ir)
    assembly_lines = assembly.splitlines()
    vector_instructions = re.findall(
        r"(?m)^\s+(?:paddd|psubd|pmuludq|pmullw|pmulld|movdqa|movdqu|movups|movaps|"
        r"pshufd|pshufb|punpck\w+|v\w+)\b",
        assembly,
    )
    return {
        "functions": len(functions),
        "ir_instructions": len(ir_lines),
        "blocks": len(re.findall(r"(?m)^\S+:$", ir)),
        "phi": ir.count(" phi "),
        "load": ir.count(" load "),
        "store": ir.count(" store "),
        "gep": ir.count("getelementptr"),
        "mul_i32": len(re.findall(r"\bmul i32\b", ir)),
        "add_i32": len(re.findall(r"\badd i32\b", ir)),
        "br": ir.count(" br "),
        "ptr_phi": ir.count("phi ptr"),
        "ptr_icmp": len(re.findall(r"icmp (?:ne|eq|ult|slt) ptr", ir)),
        "vector_ir": sum(" x i32>" in line for line in ir_lines),
        "shuffle": ir.count("shufflevector"),
        "insertelement": ir.count("insertelement"),
        "extractelement": ir.count("extractelement"),
        "runtime_alias_ptrtoint": ir.count("ptrtoint"),
        "stacksave": ir.count("@llvm.stacksave"),
        "loop_loads": loop_loads,
        "loop_stores": loop_stores,
        "asm_lines": len(assembly_lines),
        "asm_branches": len(re.findall(r"(?m)^\s+j\w+\s", assembly)),
        "asm_calls": len(re.findall(r"(?m)^\s+call", assembly)),
        "asm_vector": len(vector_instructions),
        "spill_comment": assembly.count("Spill"),
        "reload_comment": assembly.count("Reload"),
        "stack_adjust": len(re.findall(r"(?m)^\s+(?:subq|addq)\s+\$[1-9]\d*,\s*%rsp", assembly)),
    }


def child_cpu_us():
    value = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((value.ru_utime + value.ru_stime) * 1_000_000)


def main():
    os.sched_setaffinity(0, {CPU})
    suite = list(cases())
    ARTIFACTS.mkdir(parents=True, exist_ok=True)
    expected = [reference(case) for case in suite]
    labels = {}
    metric_rows = []

    for version, worktree in WORKTREES.items():
        directory = ARTIFACTS / version
        directory.mkdir(parents=True, exist_ok=True)
        for name, code, _ in suite:
            ll, asm, exe = emit(version, name, code, directory)
            digest = hashlib.sha256(ll.read_bytes()).hexdigest()[:20]
            labels[version, name] = exe
            metric_rows.append(
                {
                    "version": version,
                    "name": name,
                    "ir_hash": digest,
                    "ir_path": str(ll),
                    "asm_path": str(asm),
                    "exe_path": str(exe),
                    **metrics(ll, asm),
                }
            )

    with (ROOT / "metrics.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=metric_rows[0].keys())
        writer.writeheader()
        writer.writerows(metric_rows)

    # Identical IR is compiled once and its measurement is shared.
    unique = {}
    for row in metric_rows:
        unique.setdefault(row["ir_hash"], row["exe_path"])
    timing_cache = {}
    rng = random.Random(20261213)

    for (name, _code, inputs), outputs in zip(suite, expected):
        for input_text, output in zip(inputs, outputs):
            current = {version: labels[version, name] for version in WORKTREES}
            order = list(dict.fromkeys(current.values()))
            samples = {path: [] for path in order}
            rng.shuffle(order)
            for round_index in range(ROUNDS + 1):
                rng.shuffle(order)
                for path in order:
                    start = child_cpu_us()
                    result = sp.check_output(
                        [path], input=(input_text + "\n").encode(), timeout=20
                    )
                    elapsed = child_cpu_us() - start
                    if result != output:
                        raise AssertionError((name, input_text, path, result, output))
                    if round_index:
                        samples[path].append(elapsed)
            for path, values in samples.items():
                timing_cache[path] = {
                    "median_us": statistics.median(values),
                    "min_us": min(values),
                    "max_us": max(values),
                    "samples": values,
                }

            rows = []
            for version in WORKTREES:
                values = timing_cache[labels[version, name]]
                rows.append((version, values))
            v1_median = next(values["median_us"] for version, values in rows if version == "v1")
            for version, values in rows:
                record = {
                    "name": name,
                    "input": input_text,
                    "version": version,
                    "median_us": values["median_us"],
                    "min_us": values["min_us"],
                    "max_us": values["max_us"],
                    "v1_over_version": round(v1_median / values["median_us"], 4),
                    "samples_us": " ".join(map(str, values["samples"])),
                }
                with (ROOT / "timings.csv").open("a", newline="") as stream:
                    writer = csv.DictWriter(stream, fieldnames=record.keys())
                    if stream.tell() == 0:
                        writer.writeheader()
                    writer.writerow(record)
            print(
                name,
                input_text,
                *(f"{version}={values['median_us']}" for version, values in rows),
                flush=True,
            )

    metadata = {
        "cwd": str(ROOT),
        "cpu": CPU,
        "rounds": ROUNDS,
        "suite_programs": len(suite),
        "suite_inputs": sum(len(case[2]) for case in suite),
        "antlr_jar": str(ANTLR),
        "clang": sp.check_output([CLANG, "--version"], text=True).splitlines()[0],
        "opt": sp.check_output([OPT, "--version"], text=True).splitlines()[0],
        "java": sp.check_output(["java", "-version"], stderr=sp.STDOUT, text=True).splitlines()[0],
        "worktrees": {version: str(path) for version, path in WORKTREES.items()},
        "runtime_sha256": hashlib.sha256(
            (WORKTREES["v1"] / "runtime/runtime.c").read_bytes()
        ).hexdigest(),
    }
    (ROOT / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")


if __name__ == "__main__":
    main()
