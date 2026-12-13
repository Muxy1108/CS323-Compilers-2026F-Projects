"""Compare short-dot lowering against v1 and v3 from the repository root."""

import argparse
import csv
import os
import random
import resource
import statistics
import subprocess as sp
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
for argument in ("work", "antlr", "v1", "v3", "candidate"):
    parser.add_argument(argument, type=Path)
args = parser.parse_args()
root = args.work.resolve()
root.mkdir(parents=True, exist_ok=True)
repo = Path.cwd()
antlr = args.antlr
jars = [args.v1, args.v3, args.candidate]
cases = {}
sample = (repo / "examples/dot_product.spl").read_text()
cases["dot"] = sample
cases["dot_same"] = sample.replace("left[i] * right[i]", "left[i] * left[i]")
cases["dot_offset"] = sample.replace(
    "i = 0;\n        while (i < count)", "i = 1;\n        while (i < count)"
)
cases["dot_row"] = (
    sample.replace("left[4096]", "left[1][4096]", 1)
    .replace("right[4096]", "right[1][4096]", 1)
    .replace("left[", "left[0][")
    .replace("right[", "right[0][")
    .replace("int left[0][1]", "int left[1]")
    .replace("int right[0][1]", "int right[1]")
)
cases["dot_index"] = sample.replace(
    "round = round + 1;", "total = total + i;\n        round = round + 1;"
)
for name in ("loop_vector", "matrix_multiply_blocked"):
    cases[name] = (
        (repo / f"examples/{name}.spl").read_text().replace("[64]", "[192]")
        if name.startswith("matrix")
        else (repo / f"examples/{name}.spl").read_text()
    )


def compile_case(item):
    name, code = item
    d = root / name
    d.mkdir(exist_ok=True)
    spl = d / "program.spl"
    spl.write_text(code)
    ref = d / "ref"
    sp.run(
        ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", ref],
        input=((repo / "runtime/runtime.c").read_text() + code).encode(),
        check=True,
    )
    exes = {}
    for i, jar in enumerate(jars):
        ll = d / f"{i}.ll"
        exe = d / str(i)
        ll.write_bytes(
            sp.check_output(["java", "-cp", f"{jar}:{antlr}", "Main", "--emit-ir", spl])
        )
        sp.run(["opt-19", "-passes=verify", "-disable-output", ll], check=True)
        same = next(
            (j for j in exes if (d / f"{j}.ll").read_bytes() == ll.read_bytes()), None
        )
        if same is not None:
            exes[i] = exes[same]
            continue
        sp.run(
            [
                "clang-19",
                "-Wno-override-module",
                "-O0",
                ll,
                repo / "runtime/runtime.c",
                "-o",
                exe,
            ],
            check=True,
        )
        sp.run(
            [
                "clang-19",
                "-Wno-override-module",
                "-O0",
                "-S",
                ll,
                "-o",
                str(exe) + ".s",
            ],
            check=True,
        )
        exes[i] = exe
    return name, exes, ref


def cpu():
    r = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((r.ru_utime + r.ru_stime) * 1e6)


with ThreadPoolExecutor(4) as pool:
    compiled = list(pool.map(compile_case, cases.items()))
os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
rng = random.Random(1703)
out = csv.writer(sys.stdout, lineterminator="\n")
out.writerow(
    ["program", "input", "config", "median_us", "min_us", "max_us", "samples_us"]
)
for name, exes, ref in compiled:
    if name.startswith("matrix"):
        inputs = ["192", "187"]
    else:
        inputs = [
            f"1900 {n}"
            for n in (
                -2147483648,
                -1,
                0,
                1,
                2,
                7,
                8,
                9,
                15,
                16,
                17,
                31,
                32,
                63,
                4093,
                4096,
            )
        ]
        inputs += (
            [f"500000 {n}" for n in (1, 2, 3, 4, 5, 6, 7, 8, 9, 17)]
            if name == "dot"
            else []
        )
        inputs += ["1300 4096", "700000 7"] if name == "dot" else []
    for inp in inputs:
        data = (inp + "\n").encode()
        output = sp.check_output([ref], input=data)
        order = list(dict.fromkeys(exes.values()))
        samples = {x: [] for x in order}
        for r in range(22 if name == "dot" else 10):
            rng.shuffle(order)
            for exe in order:
                t = cpu()
                actual = sp.check_output([exe], input=data, timeout=15)
                elapsed = cpu() - t
                assert actual == output, (name, inp, exe, actual, output)
                if r:
                    samples[exe].append(elapsed)
        for i, exe in exes.items():
            a = samples[exe]
            out.writerow(
                [
                    name,
                    inp,
                    ["v1", "v3", "candidate"][i],
                    statistics.median(a),
                    min(a),
                    max(a),
                    " ".join(map(str, a)),
                ]
            )
