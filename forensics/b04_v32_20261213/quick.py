#!/usr/bin/env python3
import csv
import os
import random
import resource
import statistics
import subprocess as sp
import sys
from pathlib import Path

REPO = Path("/home/muxy/code/CS323-Compilers-2026F-Projects")
OUT = Path("/tmp/v31-dev/quick")
JAR = REPO / "target/project.jar"
ANTLR = "/tmp/antlr.jar"
RUNTIME = REPO / "runtime/runtime.c"
ROUNDS = int(os.environ.get("V31_ROUNDS", "31"))
CPU = 2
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
    "V1": {},
    "V31": {
        "p6.v31.pointer.defer-partial-unroll": "true",
        "p6.v31.reduction.short-scalar": "true",
        "p6.v31.store.short-cost": "true",
        "p6.v32.pointer-pair": "false",
    },
    "V32": {
        "p6.v31.pointer.defer-partial-unroll": "true",
        "p6.v31.reduction.short-scalar": "true",
        "p6.v31.store.short-cost": "true",
        "p6.v32.pointer-pair": "true",
    },
}
ACTIVE_CONFIGS = os.environ.get("V31_CONFIGS", ",".join(CONFIGS)).split(",")
CONFIGS = {name: CONFIGS[name] for name in ACTIVE_CONFIGS}
CASES = {
    "sum_4093": ("sum", "1200 4093"),
    "cube_4093": ("cube", "1200 4093"),
    "dot_short": ("dot_product", "700000 7"),
    "dot_long": ("dot_product", "1300 4096"),
    "overlap_short": ("overlap", "500000 7"),
    "overlap_long": ("overlap", "1500 4096"),
    "vector_short": ("array_transform_vector", "800000 5"),
    "vector_long": ("array_transform_vector", "1500 4096"),
    "raw_long": ("raw", "1200 4093"),
    "counted": ("loop_alias_perf", "6000000"),
    "matrix_update_1019": ("matrix_update_blocked", "1019"),
    "same_short": ("same", "500000 7"),
    "cube_63": ("cube", "60000 63"),
    "nested_31": ("nested_loop", "220000 31 7"),
}

sys.path.insert(0, str(REPO / "benchmarks/b04"))
from cases import cases


def cpu_us():
    value = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((value.ru_utime + value.ru_stime) * 1_000_000)


def main():
    os.sched_setaffinity(0, {CPU})
    sources = {(name, item): (code, item)
               for name, code, inputs in cases() for item in inputs}
    selected = {}
    active_cases = os.environ.get("V31_CASES", ",".join(CASES)).split(",")
    for label, (name, item) in CASES.items():
        if label not in active_cases:
            continue
        code, item = sources[name, item]
        selected[label] = (name, code, item)
    outputs = {}
    expected = {}
    for label, (name, code, item) in selected.items():
        folder = OUT / label
        folder.mkdir(parents=True, exist_ok=True)
        source = folder / "program.spl"
        source.write_text(code)
        reference_code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
        ref = folder / "reference"
        sp.run(
            ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", str(ref)],
            input=(RUNTIME.read_text() + reference_code).encode(),
            check=True,
        )
        expected[label] = sp.check_output([ref], input=(item + "\n").encode())
        for config, options in CONFIGS.items():
            print("build", label, config, flush=True)
            if config == "V1":
                if name == "vector_offset":
                    exe = REPO / "forensics/b04_20261213/extra/v1/vector_offset/final.exe"
                else:
                    exe = REPO / f"forensics/b04_20261213/artifacts/v1/{name}.exe"
                if sp.check_output([exe], input=(item + "\n").encode()) != expected[label]:
                    raise RuntimeError((label, config))
                outputs[label, config] = exe
                continue
            variant = folder / config
            variant.mkdir(exist_ok=True)
            flags = [f"-D{key}={value}" for key, value in options.items()]
            ll = variant / "program.ll"
            asm = variant / "program.s"
            exe = variant / "program"
            ir = sp.run(
                ["java", *flags, "-XX:ActiveProcessorCount=1",
                 "-cp", f"{JAR}:{ANTLR}", "Main", "--emit-ir", str(source)],
                check=True, capture_output=True,
            ).stdout
            ll.write_bytes(ir)
            sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)],
                   check=True, capture_output=True)
            sp.run(["clang-19", "-Wno-override-module", "-O0", "-S", str(ll),
                    "-o", str(asm)], check=True, capture_output=True)
            sp.run(["clang-19", "-Wno-override-module", "-O0", str(ll),
                    str(RUNTIME), "-o", str(exe)], check=True, capture_output=True)
            if sp.check_output([exe], input=(item + "\n").encode()) != expected[label]:
                raise RuntimeError((label, config))
            outputs[label, config] = exe

    rng = random.Random(20261213)
    rows = []
    for label, (_, _, item) in selected.items():
        samples = {config: [] for config in CONFIGS}
        for cycle in range(ROUNDS + 1):
            order = list(CONFIGS)
            rng.shuffle(order)
            for config in order:
                exe = outputs[label, config]
                start = cpu_us()
                result = sp.check_output([exe], input=(item + "\n").encode(), timeout=20)
                elapsed = cpu_us() - start
                if result != expected[label]:
                    raise RuntimeError((label, config, "timed"))
                if cycle:
                    samples[config].append(elapsed)
        for config in CONFIGS:
            values = samples[config]
            rows.append({
                "case": label,
                "config": config,
                "median_us": statistics.median(values),
                "min_us": min(values),
                "max_us": max(values),
                "samples_us": " ".join(map(str, values)),
            })
        print(label, {config: statistics.median(samples[config])
                      for config in CONFIGS}, flush=True)
    with (OUT / "results.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()
