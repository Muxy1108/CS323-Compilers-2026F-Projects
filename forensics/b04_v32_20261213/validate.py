#!/usr/bin/env python3
import csv
import os
import subprocess as sp
import sys
from pathlib import Path

REPO = Path("/home/muxy/code/CS323-Compilers-2026F-Projects")
ROOT = Path("/tmp/v31-dev/validation")
JAR = REPO / "target/project.jar"
ANTLR = "/tmp/antlr.jar"
RUNTIME = REPO / "runtime/runtime.c"
CONFIGS = {
    "E0": ("false", "false", "false"),
    "E1": ("true", "false", "false"),
    "E2": ("false", "true", "false"),
    "E3": ("false", "false", "true"),
    "E4": ("true", "true", "true"),
}

sys.path.insert(0, str(REPO / "benchmarks/b04"))
from cases import cases


def compile_and_run(name, source, stdin, expected, config, options):
    folder = ROOT / config / name
    folder.mkdir(parents=True, exist_ok=True)
    spl = folder / "program.spl"
    ll = folder / "program.ll"
    exe = folder / "program"
    spl.write_text(source)
    flags = [
        f"-Dp6.v31.pointer.defer-partial-unroll={options[0]}",
        f"-Dp6.v31.reduction.short-scalar={options[1]}",
        f"-Dp6.v31.store.short-cost={options[2]}",
    ]
    ir = sp.run(
        ["java", *flags, "-XX:ActiveProcessorCount=1",
         "-cp", f"{JAR}:{ANTLR}", "Main", "--emit-ir", str(spl)],
        check=True, capture_output=True, timeout=20,
    ).stdout
    ll.write_bytes(ir)
    sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)],
           check=True, capture_output=True, timeout=20)
    sp.run(["clang-19", "-Wno-override-module", "-O0", str(ll),
            str(RUNTIME), "-o", str(exe)], check=True, capture_output=True, timeout=20)
    actual = sp.check_output([exe], input=stdin, timeout=20)
    if actual != expected:
        raise AssertionError((name, config, actual, expected))


def main():
    ROOT.mkdir(parents=True, exist_ok=True)
    rows = []
    examples = sorted((REPO / "examples").glob("*.spl"))
    for source in examples:
        name = source.stem
        stdin = (source.with_suffix(".stdin")).read_bytes()
        expected = (source.with_suffix(".stdout")).read_bytes()
        text = source.read_text()
        for config, options in CONFIGS.items():
            compile_and_run(name, text, stdin, expected, config, options)
            rows.append((name, config, "example"))

    source_map = {(name, value): code for name, code, inputs in cases() for value in inputs}
    edge_cases = []
    for value in ("1 0", "1 1", "1 2", "3 3", "3 4", "100 7", "100 8",
                  "100 15", "100 16", "100 17", "20 63"):
        edge_cases.append(("edge_dot_" + value.replace(" ", "_"),
                           source_map["dot_product", "1300 4096"], value))
        edge_cases.append(("edge_sum_" + value.replace(" ", "_"),
                           source_map["sum", "1200 4093"], value))
    for name, code, stdin_value in edge_cases:
        reference_code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
        ref = ROOT / "refs" / name
        ref.parent.mkdir(parents=True, exist_ok=True)
        sp.run(["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", str(ref)],
               input=(RUNTIME.read_text() + reference_code).encode(),
               check=True, timeout=20)
        stdin = (stdin_value + "\n").encode()
        expected = sp.check_output([ref], input=stdin, timeout=20)
        for config, options in CONFIGS.items():
            compile_and_run(name, code, stdin, expected, config, options)
            rows.append((name, config, "edge"))

    with (ROOT / "results.csv").open("w", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("case", "config", "kind"))
        writer.writerows(rows)
    print("validated", len(rows), "case/config executions")


if __name__ == "__main__":
    main()
