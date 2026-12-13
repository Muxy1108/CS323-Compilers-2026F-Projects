#!/usr/bin/env python3
"""Emit, compile, benchmark, and summarize v1/v2/v3 B04 evidence."""

import argparse
import csv
import difflib
import hashlib
import json
import os
import random
import re
import resource
import statistics
import subprocess as sp
import sys
from collections import Counter
from pathlib import Path


OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
ANTLR = Path("/tmp/antlr.jar")
WORKTREES = Path("/tmp/b04-forensics-20261213/worktrees")
RUNTIME = WORKTREES / "v3" / "runtime" / "runtime.c"
VERSIONS = ("v1", "v2", "v3")


def run(command, *, stdout=None, stderr=None, input_bytes=None, cwd=None):
    return sp.run(
        command,
        stdout=stdout,
        stderr=stderr,
        input=input_bytes,
        cwd=cwd,
        check=True,
    )


def cases():
    return json.loads((OUT / "cases.json").read_text(encoding="utf-8"))


def emit(set_name):
    destination = OUT / "ir" / set_name
    logs = OUT / "logs" / f"emit-{set_name}"
    destination.mkdir(parents=True, exist_ok=True)
    logs.mkdir(parents=True, exist_ok=True)
    for version in VERSIONS:
        jar = WORKTREES / version / "target" / "project.jar"
        for case in cases():
            name = case["name"]
            case_dir = OUT / "ir" / "stages" / set_name / version / name
            case_dir.mkdir(parents=True, exist_ok=True)
            ll = destination / f"{version}-{name}.spl.ll"
            with ll.open("wb") as output, (
                logs / f"{version}-{name}.stderr"
            ).open("wb") as error:
                run(
                    [
                        "java",
                        "-XX:ActiveProcessorCount=1",
                        "-XX:-UsePerfData",
                        f"-Dp6.forensic.dir={case_dir}",
                        "-cp",
                        f"{jar}:{ANTLR}",
                        "Main",
                        "--emit-ir",
                        str(OUT / case["source"]),
                    ],
                    stdout=output,
                    stderr=error,
                )


def compare_ir_sets(first, second):
    rows = []
    for case in cases():
        name = case["name"]
        for version in VERSIONS:
            a = OUT / "ir" / first / f"{version}-{name}.spl.ll"
            b = OUT / "ir" / second / f"{version}-{name}.spl.ll"
            rows.append(
                {
                    "version": version,
                    "case": name,
                    "identical": a.read_bytes() == b.read_bytes(),
                    "sha256": hashlib.sha256(b.read_bytes()).hexdigest(),
                }
            )
    with (OUT / "logs" / "diagnostic-ir-equivalence.csv").open(
        "w", newline="", encoding="utf-8"
    ) as handle:
        writer = csv.DictWriter(handle, fieldnames=rows[0].keys(), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    if not all(row["identical"] for row in rows):
        raise SystemExit("diagnostic instrumentation changed final IR")


def compile_native(ir_set="final"):
    binaries = OUT / "bin"
    asm = OUT / "asm"
    logs = OUT / "logs" / "compile"
    binaries.mkdir(parents=True, exist_ok=True)
    asm.mkdir(parents=True, exist_ok=True)
    logs.mkdir(parents=True, exist_ok=True)
    for case in cases():
        name = case["name"]
        for version in VERSIONS:
            ll = OUT / "ir" / ir_set / f"{version}-{name}.spl.ll"
            exe = binaries / f"{version}-{name}"
            assembly = asm / f"{version}-{name}.s"
            with (logs / f"{version}-{name}.log").open("wb") as log:
                run(
                    ["opt-19", "-passes=verify", "-disable-output", str(ll)],
                    stdout=log,
                    stderr=log,
                )
                run(
                    [
                        "clang-19",
                        "-Wno-override-module",
                        "-O0",
                        "-S",
                        str(ll),
                        "-o",
                        str(assembly),
                    ],
                    stdout=log,
                    stderr=log,
                )
                run(
                    [
                        "clang-19",
                        "-Wno-override-module",
                        "-O0",
                        str(ll),
                        str(RUNTIME),
                        "-o",
                        str(exe),
                    ],
                    stdout=log,
                    stderr=log,
                )


def reference(case):
    source = (OUT / case["source"]).read_text(encoding="utf-8")
    source = source.replace("transform(a,a[1],", "transform(a,&a[1],")
    exe = OUT / "bin" / f"{case['name']}.ref"
    run(
        ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", str(exe)],
        input_bytes=(RUNTIME.read_text(encoding="utf-8") + source).encode(),
    )
    return {
        value: sp.check_output([exe], input=(value + "\n").encode(), timeout=20)
        for value in case["inputs"]
    }


def child_cpu_us():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((usage.ru_utime + usage.ru_stime) * 1_000_000)


def benchmark(rounds):
    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    rng = random.Random(20261213)
    rows = []
    for case in cases():
        expected = reference(case)
        for value in case["inputs"]:
            payload = (value + "\n").encode()
            binaries = [
                OUT / "bin" / f"{version}-{case['name']}" for version in VERSIONS
            ]
            order = list(binaries)
            samples = {binary: [] for binary in binaries}
            for trial in range(rounds + 1):
                rng.shuffle(order)
                for binary in order:
                    start = child_cpu_us()
                    actual = sp.check_output([binary], input=payload, timeout=20)
                    elapsed = child_cpu_us() - start
                    if actual != expected[value]:
                        raise AssertionError(
                            (case["name"], value, binary, actual, expected[value])
                        )
                    if trial:
                        samples[binary].append(elapsed)
            medians = {
                version: statistics.median(samples[binaries[index]])
                for index, version in enumerate(VERSIONS)
            }
            for index, version in enumerate(VERSIONS):
                values = samples[binaries[index]]
                rows.append(
                    {
                        "case": case["name"],
                        "input": value,
                        "version": version,
                        "median_us": int(medians[version]),
                        "min_us": min(values),
                        "max_us": max(values),
                        "v2_over_v1": round(medians["v2"] / medians["v1"], 6),
                        "v3_over_v1": round(medians["v3"] / medians["v1"], 6),
                        "samples_us": " ".join(map(str, values)),
                    }
                )
    path = OUT / "timings" / "results.csv"
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(
            handle, fieldnames=rows[0].keys(), lineterminator="\n"
        )
        writer.writeheader()
        writer.writerows(rows)


def cyclic_blocks(ir):
    result = {}
    for match in re.finditer(r"(?ms)^define .*?^}", ir):
        function = match.group(0)
        parts = re.split(r"(?m)^(\S+):$", function)
        bodies = dict(zip(parts[1::2], parts[2::2]))
        edges = {
            label: re.findall(r"label %([\w.]+)", body)
            for label, body in bodies.items()
        }
        cyclic = set()
        for start in bodies:
            todo = list(edges.get(start, ()))
            seen = set()
            while todo:
                target = todo.pop()
                if target == start:
                    cyclic.add(start)
                    break
                if target not in seen and target in edges:
                    seen.add(target)
                    todo.extend(edges[target])
        result.update({f"{match.start()}:{label}": body for label, body in bodies.items()
                       if label in cyclic})
    return result


def count_ir(ir):
    instructions = [line for line in ir.splitlines() if line.startswith("  ")]
    cyclic = cyclic_blocks(ir)
    cyclic_lines = [line for body in cyclic.values() for line in body.splitlines()
                    if line.startswith("  ")]

    def counts(lines):
        text = "\n".join(lines)
        return {
            "instructions": len(lines),
            "phi": sum(" phi " in line for line in lines),
            "phi_ptr": sum(" phi ptr " in line for line in lines),
            "load": sum(" load " in line for line in lines),
            "store": sum(" store " in line for line in lines),
            "gep": sum("getelementptr" in line for line in lines),
            "br": sum(" br " in line for line in lines),
            "icmp": sum(" icmp " in line for line in lines),
            "ptr_neq": sum("icmp ne ptr" in line for line in lines),
            "mul_i32": sum("mul i32" in line for line in lines),
            "add_i32": sum("add i32" in line for line in lines),
            "sub_i32": sum("sub i32" in line for line in lines),
            "sext": sum(" sext " in line for line in lines),
            "vector_ops": sum(" x i32>" in line for line in lines),
            "vector_load": sum(" load <" in line for line in lines),
            "vector_store": sum(" store <" in line for line in lines),
            "shuffle": sum("shufflevector" in line for line in lines),
            "insert": sum("insertelement" in line for line in lines),
            "extract": sum("extractelement" in line for line in lines),
            "call": sum(" call " in line for line in lines),
            "stacksave": text.count("@llvm.stacksave"),
        }

    value = counts(instructions)
    value["blocks"] = len(re.findall(r"(?m)^\S+:$", ir))
    value["functions"] = ir.count("\ndefine ") + ir.startswith("define ")
    value["cyclic_blocks"] = len(cyclic)
    for key, amount in counts(cyclic_lines).items():
        value[f"loop_{key}"] = amount
    return value


def assembly_loops(assembly):
    labels = {}
    instructions = []
    current_name = None
    for raw in assembly.splitlines():
        line = raw.split("#", 1)[0].strip()
        if not line:
            continue
        if line.endswith(":"):
            label = line[:-1]
            if not label.startswith("."):
                current_name = label
            labels[(current_name, label)] = len(instructions)
            continue
        if line.startswith("."):
            continue
        parts = line.split(None, 1)
        if not parts:
            continue
        instructions.append((current_name, parts[0], parts[1] if len(parts) > 1 else ""))
    ranges = []
    for index, (function, mnemonic, operands) in enumerate(instructions):
        if not (mnemonic.startswith("j") or mnemonic in {"loop", "loopne", "loope"}):
            continue
        target = operands.split(",", 1)[0].strip()
        start = labels.get((function, target))
        if start is not None and start < index:
            ranges.append((function, start, index))
    unique = sorted(set(ranges))
    result = []
    for function, start, end in unique:
        body = instructions[start : end + 1]
        mnemonics = Counter(item[1] for item in body)
        result.append(
            {
                "function": function,
                "instructions": len(body),
                "branches": sum(name.startswith("j") for name in mnemonics.elements()),
                "mnemonics": dict(sorted(mnemonics.items())),
            }
        )
    return result


def metrics():
    rows = []
    loop_rows = []
    for case in cases():
        name = case["name"]
        for version in VERSIONS:
            ll = OUT / "ir" / "final" / f"{version}-{name}.spl.ll"
            assembly = OUT / "asm" / f"{version}-{name}.s"
            ir = ll.read_text(encoding="utf-8")
            asm = assembly.read_text(encoding="utf-8")
            row = {
                "version": version,
                "case": name,
                **count_ir(ir),
                "asm_spill_comments": asm.count("Spill"),
                "asm_reload_comments": asm.count("Reload"),
                "asm_stack_refs": len(re.findall(r"\(%rsp\)", asm)),
                "asm_simd": len(
                    re.findall(
                        r"\b(?:mov(?:dqu|dqa|ups|aps)|paddd|pmul(?:udq|ld)|"
                        r"pshufd|punpckldq|pblendw)\b",
                        asm,
                    )
                ),
            }
            rows.append(row)
            for loop in assembly_loops(asm):
                loop_rows.append({"version": version, "case": name, **loop})
    with (OUT / "stats" / "ir-asm.csv").open(
        "w", newline="", encoding="utf-8"
    ) as handle:
        writer = csv.DictWriter(handle, fieldnames=rows[0].keys(), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    with (OUT / "stats" / "asm-loops.json").open("w", encoding="utf-8") as handle:
        json.dump(loop_rows, handle, indent=2, sort_keys=True)
        handle.write("\n")


def save_diffs():
    destination = OUT / "diffs"
    destination.mkdir(parents=True, exist_ok=True)
    for case in cases():
        name = case["name"]
        for kind, suffix in (("ir", ".ll"), ("asm", ".s")):
            for first, second in (("v1", "v2"), ("v2", "v3"), ("v1", "v3")):
                a = OUT / kind / "final" / f"{first}-{name}{suffix}"
                b = OUT / kind / "final" / f"{second}-{name}{suffix}"
                if kind == "asm":
                    a = OUT / "asm" / f"{first}-{name}.s"
                    b = OUT / "asm" / f"{second}-{name}.s"
                else:
                    a = OUT / "ir" / "final" / f"{first}-{name}.spl.ll"
                    b = OUT / "ir" / "final" / f"{second}-{name}.spl.ll"
                diff = difflib.unified_diff(
                    a.read_text(encoding="utf-8").splitlines(keepends=True),
                    b.read_text(encoding="utf-8").splitlines(keepends=True),
                    fromfile=str(a.relative_to(OUT)),
                    tofile=str(b.relative_to(OUT)),
                )
                (destination / f"{name}.{kind}.{first}-{second}.diff").write_text(
                    "".join(diff), encoding="utf-8"
                )
    stage_pairs = {
        "dot_product": [
            ("v2", "0004-scalar-03-before-unroll.ll", "0005-scalar-04-after-unroll.ll", "v2-before-after-unroll"),
            ("v3", "0005-scalar-04-before-unroll.ll", "0006-scalar-05-after-unroll.ll", "v3-before-after-unroll"),
            ("v3", "0013-scalar-12-after-counted-reduction.ll", "0014-scalar-13-after-version-guard-hoist.ll", "v3-before-after-guard-hoist"),
        ],
        "offset": [
            ("v3", "0008-scalar-07-after-dse.ll", "0009-scalar-08-after-affine-versioning.ll", "v3-before-after-affine-versioning"),
        ],
        "update": [
            ("v2", "0004-scalar-03-before-unroll.ll", "0005-scalar-04-after-unroll.ll", "v2-before-after-unroll"),
        ],
        "array_transform_vector": [
            ("v2", "0004-scalar-03-before-unroll.ll", "0005-scalar-04-after-unroll.ll", "v2-before-after-unroll"),
            ("v3", "0005-scalar-04-before-unroll.ll", "0006-scalar-05-after-unroll.ll", "v3-before-after-unroll"),
        ],
    }
    for name, pairs in stage_pairs.items():
        for version, first, second, label in pairs:
            a = OUT / "ir" / "stages" / "final" / version / name / first
            b = OUT / "ir" / "stages" / "final" / version / name / second
            diff = difflib.unified_diff(
                a.read_text(encoding="utf-8").splitlines(keepends=True),
                b.read_text(encoding="utf-8").splitlines(keepends=True),
                fromfile=f"{version}/{name}/{first}",
                tofile=f"{version}/{name}/{second}",
            )
            (destination / f"{name}.stage.{label}.diff").write_text(
                "".join(diff), encoding="utf-8"
            )


def assemble_initial_modules():
    destination = OUT / "ir" / "initial"
    destination.mkdir(parents=True, exist_ok=True)
    for case in cases():
        name = case["name"]
        for version in VERSIONS:
            stages = OUT / "ir" / "stages" / "final" / version / name
            module_path = max(
                stages.glob("*-module-frontend.ll"),
                key=lambda path: path.stat().st_mtime_ns,
            )
            width = len(re.match(r"(\d+)-", module_path.name).group(1))
            module = module_path.read_text(encoding="utf-8")
            bodies = [
                path.read_text(encoding="utf-8")
                for path in sorted(
                    path
                    for path in stages.glob("*-function-scalar-input.ll")
                    if re.match(rf"\d{{{width}}}-", path.name)
                )
            ]
            matches = list(
                re.finditer(r"(?ms)^define .*?^\}", module)
            )
            if len(bodies) < len(matches):
                raise AssertionError(
                    f"{version}/{name}: {len(matches)} functions, "
                    f"{len(bodies)} scalar inputs"
                )
            bodies = bodies[: len(matches)]
            output = []
            cursor = 0
            for match, body in zip(matches, bodies):
                output.append(module[cursor : match.start()])
                definition = match.group(0)
                open_brace = definition.index("{") + 1
                trailer = definition[definition.rfind("}"):]
                output.append(definition[:open_brace] + "\n")
                output.append(body)
                if not body.endswith("\n"):
                    output.append("\n")
                output.append(trailer + "\n")
                cursor = match.end()
            output.append(module[cursor:])
            (destination / f"{version}-{name}.spl.ll").write_text(
                "".join(output), encoding="utf-8"
            )


def environment():
    commands = {
        "clang": ["clang-19", "--version"],
        "opt": ["opt-19", "--version"],
        "java": ["java", "-version"],
        "uname": ["uname", "-a"],
        "cpu_affinity": ["taskset", "-pc", "$$"],
    }
    lines = []
    for name, command in commands.items():
        if name == "cpu_affinity":
            value = str(sorted(os.sched_getaffinity(0)))
            lines.append(f"[{name}]\n{value}")
            continue
        result = sp.run(command, stdout=sp.PIPE, stderr=sp.STDOUT, text=True)
        lines.append(f"[{name}]\n{result.stdout.strip()}")
    for version in VERSIONS:
        jar = WORKTREES / version / "target" / "project.jar"
        lines.append(
            f"[{version}]\n"
            f"jar={jar}\n"
            f"sha256={hashlib.sha256(jar.read_bytes()).hexdigest()}"
        )
    (OUT / "logs" / "environment.txt").write_text(
        "\n\n".join(lines) + "\n", encoding="utf-8"
    )


def main():
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="command", required=True)
    emit_parser = sub.add_parser("emit")
    emit_parser.add_argument("set_name")
    compare_parser = sub.add_parser("compare")
    compare_parser.add_argument("first")
    compare_parser.add_argument("second")
    compile_parser = sub.add_parser("compile")
    compile_parser.add_argument("ir_set", nargs="?", default="final")
    bench_parser = sub.add_parser("benchmark")
    bench_parser.add_argument("--rounds", type=int, default=21)
    sub.add_parser("metrics")
    sub.add_parser("diffs")
    sub.add_parser("assemble-initial")
    sub.add_parser("environment")
    args = parser.parse_args()
    if args.command == "emit":
        emit(args.set_name)
    elif args.command == "compare":
        compare_ir_sets(args.first, args.second)
    elif args.command == "compile":
        compile_native(args.ir_set)
    elif args.command == "benchmark":
        benchmark(args.rounds)
    elif args.command == "metrics":
        metrics()
    elif args.command == "diffs":
        save_diffs()
    elif args.command == "assemble-initial":
        assemble_initial_modules()
    elif args.command == "environment":
        environment()


if __name__ == "__main__":
    main()
