#!/usr/bin/env python3
"""Existing-flag ablations on v3 for causal attribution."""

import csv
import random
import statistics
import subprocess as sp
from pathlib import Path

import forensic_driver as driver


OUT = driver.OUT
V3 = driver.WORKTREES / "v3" / "target" / "project.jar"

CONFIGS = {
    "default": ([], {
        "dot_product", "raw", "update", "array_transform_vector", "offset",
        "overlap", "distinct",
    }),
    "no-short-dot": (["-Dp6.vector.short-dot=false"], {"dot_product"}),
    "no-guard-hoist": (["-Dp6.loop.hoist-version-guard=false"], {
        "dot_product", "array_transform_vector",
    }),
    "block-linear": (["-Dp6.loop.block=true"], {
        "raw", "update", "array_transform_vector", "overlap",
    }),
    "no-offset-version": (["-Dp6.v3.loop.version-offsets=false"], {"offset"}),
    "no-store-vector": (["-Dp6.vector.store=false"], {
        "array_transform_vector", "overlap", "distinct",
    }),
}


def main():
    cases = {case["name"]: case for case in driver.cases()}
    root = OUT / "ablations"
    binaries = root / "bin"
    asm = root / "asm"
    ir = root / "ir"
    for path in (binaries, asm, ir):
        path.mkdir(parents=True, exist_ok=True)

    selected = {}
    for config, (_, names) in CONFIGS.items():
        for name in names:
            case = cases[name]
            source = OUT / case["source"]
            ll = ir / f"{config}-{name}.ll"
            with ll.open("wb") as output, (root / f"{config}-{name}.stderr").open("wb") as error:
                sp.run(
                    [
                        "java",
                        "-XX:ActiveProcessorCount=1",
                        "-XX:-UsePerfData",
                        *CONFIGS[config][0],
                        "-cp",
                        f"{V3}:{driver.ANTLR}",
                        "Main",
                        "--emit-ir",
                        str(source),
                    ],
                    stdout=output,
                    stderr=error,
                    check=True,
                )
            exe = binaries / f"{config}-{name}"
            assembly = asm / f"{config}-{name}.s"
            sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)], check=True)
            sp.run(
                ["clang-19", "-Wno-override-module", "-O0", "-S", str(ll), "-o", str(assembly)],
                check=True,
            )
            sp.run(
                [
                    "clang-19", "-Wno-override-module", "-O0", str(ll),
                    str(driver.RUNTIME), "-o", str(exe),
                ],
                check=True,
            )
            selected[config, name] = exe

    references = {name: driver.reference(case) for name, case in cases.items()}
    driver.os.sched_setaffinity(0, {min(driver.os.sched_getaffinity(0))})
    rng = random.Random(20261214)
    rows = []
    for name, case in cases.items():
        configs = [config for config in CONFIGS if config == "default"
                   or name in CONFIGS[config][1]]
        if len(configs) == 1:
            continue
        for value in case["inputs"]:
            if value not in references[name]:
                continue
            payload = (value + "\n").encode()
            order = [selected[config, name] for config in configs]
            samples = {binary: [] for binary in order}
            for trial in range(22):
                rng.shuffle(order)
                for binary in order:
                    start = driver.child_cpu_us()
                    actual = sp.check_output([binary], input=payload, timeout=20)
                    elapsed = driver.child_cpu_us() - start
                    if actual != references[name][value]:
                        raise AssertionError((name, value, binary, actual, references[name][value]))
                    if trial:
                        samples[binary].append(elapsed)
            default_median = statistics.median(samples[selected["default", name]])
            for config in configs:
                values = samples[selected[config, name]]
                median = statistics.median(values)
                rows.append(
                    {
                        "case": name,
                        "input": value,
                        "config": config,
                        "median_us": int(median),
                        "min_us": min(values),
                        "max_us": max(values),
                        "over_default": round(median / default_median, 6),
                        "samples_us": " ".join(map(str, values)),
                    }
                )
    with (OUT / "timings" / "ablations.csv").open(
        "w", newline="", encoding="utf-8"
    ) as handle:
        writer = csv.DictWriter(handle, fieldnames=rows[0].keys(), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()
