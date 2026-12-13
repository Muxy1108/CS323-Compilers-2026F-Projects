#!/usr/bin/env python3
"""Targeted compile-time option ablation for B04 short-loop regressions."""

import csv
import hashlib
import os
import random
import resource
import statistics
import subprocess as sp
import sys
from pathlib import Path

ROOT = Path("/tmp/b04-forensics-20261213")
ARTIFACTS = ROOT / "ablations"
ANTLR = "/tmp/antlr.jar"
CLANG = "clang-19"
ROUNDS = int(os.environ.get("B04_ROUNDS", "21"))
CPU = int(os.environ.get("B04_CPU", str(min(os.sched_getaffinity(0)))))
CSV = ROOT / os.environ.get("B04_OUT", "ablation.csv")

sys.path.insert(0, str(ROOT / "worktrees/v3/benchmarks/b04"))
from cases import cases  # noqa: E402


CONFIGS = {
    "v1": ("v1", []),
    "v2": ("v2", []),
    "v3": ("v3", []),
    "v3_no_short": ("v3", ["-Dp6.vector.short-dot=false"]),
    "v3_no_hoist": ("v3", ["-Dp6.loop.hoist-version-guard=false"]),
    "v3_no_short_no_hoist": (
        "v3",
        ["-Dp6.vector.short-dot=false", "-Dp6.loop.hoist-version-guard=false"],
    ),
}

NAMES = set(
    os.environ.get(
        "B04_NAMES", "dot_product,overlap,array_transform_vector,sum,loop_vector"
    ).split(",")
)


def child_cpu_us():
    value = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((value.ru_utime + value.ru_stime) * 1_000_000)


def main():
    os.sched_setaffinity(0, {CPU})
    selected = [case for case in cases() if case[0] in NAMES]
    ARTIFACTS.mkdir(parents=True, exist_ok=True)
    references = {}
    runtime = (ROOT / "worktrees/v1/runtime/runtime.c").read_text()
    for name, code, inputs in selected:
        ref = ARTIFACTS / f"{name}.ref"
        code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
        sp.run(
            [CLANG, "-O1", "-fwrapv", "-x", "c", "-", "-o", str(ref)],
            input=(runtime + code).encode(),
            check=True,
        )
        references[name] = [sp.check_output([ref], input=(item + "\n").encode()) for item in inputs]

    outputs = {}
    for config, (version, options) in CONFIGS.items():
        directory = ARTIFACTS / config
        directory.mkdir(exist_ok=True)
        for name, code, _ in selected:
            source = directory / f"{name}.spl"
            ll = directory / f"{name}.ll"
            asm = directory / f"{name}.s"
            exe = directory / f"{name}.exe"
            source.write_text(code)
            sp.run(
                [
                    "java",
                    *options,
                    "-XX:ActiveProcessorCount=1",
                    "-cp",
                    f"{ROOT}/worktrees/{version}/target/project.jar:{ANTLR}",
                    "Main",
                    "--emit-ir",
                    str(source),
                ],
                check=True,
                stdout=ll.open("w"),
            )
            sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)], check=True)
            sp.run(
                [
                    CLANG,
                    "-Wno-override-module",
                    "-O0",
                    "-S",
                    str(ll),
                    "-o",
                    str(asm),
                ],
                check=True,
            )
            sp.run(
                [
                    CLANG,
                    "-Wno-override-module",
                    "-O0",
                    str(ll),
                    str(ROOT / "worktrees/v1/runtime/runtime.c"),
                    "-o",
                    str(exe),
                ],
                check=True,
            )
            outputs[config, name] = exe

    rng = random.Random(20261213)
    for name, _, inputs in selected:
        for input_index, input_text in enumerate(inputs):
            order = list(CONFIGS)
            samples = {config: [] for config in CONFIGS}
            for round_index in range(ROUNDS + 1):
                rng.shuffle(order)
                for config in order:
                    exe = outputs[config, name]
                    start = child_cpu_us()
                    result = sp.check_output(
                        [exe], input=(input_text + "\n").encode(), timeout=20
                    )
                    elapsed = child_cpu_us() - start
                    if result != references[name][input_index]:
                        raise AssertionError((config, name, input_text))
                    if round_index:
                        samples[config].append(elapsed)
            for config in CONFIGS:
                values = samples[config]
                row = {
                    "name": name,
                    "input": input_text,
                    "config": config,
                    "median_us": statistics.median(values),
                    "min_us": min(values),
                    "max_us": max(values),
                    "samples_us": " ".join(map(str, values)),
                }
                with CSV.open("a", newline="") as stream:
                    writer = csv.DictWriter(stream, fieldnames=row.keys())
                    if stream.tell() == 0:
                        writer.writeheader()
                    writer.writerow(row)
            print(
                name,
                input_text,
                *(f"{config}={statistics.median(samples[config])}" for config in CONFIGS),
                flush=True,
            )


if __name__ == "__main__":
    main()
