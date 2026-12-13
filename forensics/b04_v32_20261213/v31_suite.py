#!/usr/bin/env python3
import csv
import hashlib
import os
import random
import re
import resource
import statistics
import subprocess as sp
import sys
from pathlib import Path

REPO = Path("/home/muxy/code/CS323-Compilers-2026F-Projects")
ROOT = Path("/tmp/v31-dev/suite")
JAR = REPO / "target/project.jar"
ANTLR = "/tmp/antlr.jar"
RUNTIME = REPO / "runtime/runtime.c"
ROUNDS = int(os.environ.get("V31_ROUNDS", "21"))
CPU = int(os.environ.get("V31_CPU", "2"))
CONFIGS = {
    "E0": {
        "p6.v31.pointer.defer-partial-unroll": "false",
        "p6.v31.reduction.short-scalar": "false",
        "p6.v31.store.short-cost": "false",
    },
    "E1": {
        "p6.v31.pointer.defer-partial-unroll": "true",
        "p6.v31.reduction.short-scalar": "false",
        "p6.v31.store.short-cost": "false",
    },
    "E2": {
        "p6.v31.pointer.defer-partial-unroll": "false",
        "p6.v31.reduction.short-scalar": "true",
        "p6.v31.store.short-cost": "false",
    },
    "E3": {
        "p6.v31.pointer.defer-partial-unroll": "false",
        "p6.v31.reduction.short-scalar": "false",
        "p6.v31.store.short-cost": "true",
    },
    "E4": {
        "p6.v31.pointer.defer-partial-unroll": "true",
        "p6.v31.reduction.short-scalar": "true",
        "p6.v31.store.short-cost": "true",
    },
}

sys.path.insert(0, str(REPO / "benchmarks/b04"))
from cases import cases


def cpu_us():
    value = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((value.ru_utime + value.ru_stime) * 1_000_000)


def prepare_cases():
    rows = []
    for name, code, inputs in cases():
        rows.append((name, code, inputs, None))
    for name in ("dynamic_alias", "cross_block_load", "array_alias_version"):
        rows.append((
            name,
            (REPO / "examples" / f"{name}.spl").read_text(),
            [(REPO / "examples" / f"{name}.stdin").read_text().strip()],
            (REPO / "examples" / f"{name}.stdout").read_bytes(),
        ))
    return rows


def cyclic_memory(ir):
    loads = stores = 0
    for function in re.findall(r"(?ms)^define .*?^}", ir):
        parts = re.split(r"(?m)^(\S+):$", function)
        bodies = dict(zip(parts[1::2], parts[2::2]))
        edges = {label: re.findall(r"label %([\w.]+)", body)
                 for label, body in bodies.items()}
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
    lines = [line for line in ir.splitlines() if line.startswith("  ")]
    loop_loads, loop_stores = cyclic_memory(ir)
    return {
        "instructions": len(lines),
        "blocks": len(re.findall(r"(?m)^\S+:$", ir)),
        "phi": ir.count(" phi "),
        "ptr_phi": ir.count(" phi ptr "),
        "load": ir.count(" load "),
        "store": ir.count(" store "),
        "gep": ir.count("getelementptr"),
        "br": ir.count(" br "),
        "vector_lines": sum(" x i32>" in line for line in lines),
        "extractelement": ir.count("extractelement"),
        "loop_loads": loop_loads,
        "loop_stores": loop_stores,
        "asm_instructions": sum(bool(line.strip()) and line.startswith("\t")
                                for line in assembly.splitlines()),
        "spill": assembly.count("Spill"),
        "reload": assembly.count("Reload"),
        "simd": assembly.count("%xmm"),
    }


def main():
    os.sched_setaffinity(0, {CPU})
    ROOT.mkdir(parents=True, exist_ok=True)
    cases_ = prepare_cases()
    references = {}
    for name, code, inputs, fixed in cases_:
        folder = ROOT / "cases" / name
        folder.mkdir(parents=True, exist_ok=True)
        source = folder / "program.spl"
        source.write_text(code)
        refs = []
        if fixed is not None:
            refs = [fixed for _ in inputs]
        else:
            ref = folder / "reference"
            reference_code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
            sp.run(
                ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", str(ref)],
                input=(RUNTIME.read_text() + reference_code).encode(),
                check=True,
            )
            refs = [sp.check_output([ref], input=(item + "\n").encode())
                    for item in inputs]
        references[name] = refs

        for config, options in CONFIGS.items():
            print("build", name, config, flush=True)
            variant = ROOT / "variants" / config / name
            variant.mkdir(parents=True, exist_ok=True)
            flags = [f"-D{key}={value}" for key, value in options.items()]
            ll = variant / "program.ll"
            asm = variant / "program.s"
            exe = variant / "program"
            ir = sp.run(
                ["java", *flags, "-XX:ActiveProcessorCount=1",
                 "-cp", f"{JAR}:{ANTLR}", "Main", "--emit-ir", str(source)],
                check=True, capture_output=True, timeout=20,
            ).stdout
            ll.write_bytes(ir)
            sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)],
                   check=True, capture_output=True, timeout=20)
            sp.run(["clang-19", "-Wno-override-module", "-O0", "-S",
                    str(ll), "-o", str(asm)], check=True, capture_output=True, timeout=20)
            sp.run(["clang-19", "-Wno-override-module", "-O0", str(ll),
                    str(RUNTIME), "-o", str(exe)], check=True, capture_output=True, timeout=20)
            for item, expected in zip(inputs, refs):
                actual = sp.check_output([exe], input=(item + "\n").encode(), timeout=20)
                if actual != expected:
                    raise RuntimeError((name, config, item, actual, expected))

    metric_rows = []
    for name, _, _, _ in cases_:
        for config in CONFIGS:
            variant = ROOT / "variants" / config / name
            ll = variant / "program.ll"
            asm = variant / "program.s"
            metric_rows.append({
                "name": name,
                "config": config,
                "ir_hash": hashlib.sha256(ll.read_bytes()).hexdigest()[:20],
                **metrics(ll, asm),
            })
    with (ROOT / "metrics.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=metric_rows[0].keys())
        writer.writeheader()
        writer.writerows(metric_rows)

    rng = random.Random(20261213)
    timing_rows = []
    for name, _, inputs, _ in cases_:
        for index, item in enumerate(inputs):
            samples = {config: [] for config in CONFIGS}
            for cycle in range(ROUNDS + 1):
                order = list(CONFIGS)
                rng.shuffle(order)
                for config in order:
                    exe = ROOT / "variants" / config / name / "program"
                    start = cpu_us()
                    actual = sp.check_output(
                        [exe], input=(item + "\n").encode(), timeout=20)
                    elapsed = cpu_us() - start
                    if actual != references[name][index]:
                        raise RuntimeError((name, config, item, "timed"))
                    if cycle:
                        samples[config].append(elapsed)
            for config in CONFIGS:
                values = samples[config]
                timing_rows.append({
                    "name": name,
                    "input": item,
                    "config": config,
                    "median_us": statistics.median(values),
                    "min_us": min(values),
                    "max_us": max(values),
                    "samples_us": " ".join(map(str, values)),
                })
            print(name, item, {config: statistics.median(samples[config])
                               for config in CONFIGS}, flush=True)

    with (ROOT / "timings.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=timing_rows[0].keys())
        writer.writeheader()
        writer.writerows(timing_rows)
    (ROOT / "metadata.txt").write_text(
        f"cpu={CPU}\nrounds={ROUNDS}\nprograms={len(cases_)}\n"
        f"inputs={sum(len(row[2]) for row in cases_)}\n"
        f"jar_sha256={hashlib.sha256(JAR.read_bytes()).hexdigest()}\n"
        f"runtime_sha256={hashlib.sha256(RUNTIME.read_bytes()).hexdigest()}\n"
    )


if __name__ == "__main__":
    main()
