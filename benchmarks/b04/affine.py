"""Compare guarded affine loops with Clang 19 -O0. Run from the repository root."""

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
from cases import cases

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("work", type=Path)
parser.add_argument("antlr", type=Path)
parser.add_argument("v1", type=Path)
parser.add_argument("before", type=Path)
parser.add_argument("after", type=Path)
parser.add_argument(
    "--guards-only", type=Path, help="optional intermediate compiler for ablation"
)
options = parser.parse_args()
w = options.work
w.mkdir(parents=True, exist_ok=True)
jars = {0: options.v1, 1: options.before, 3: options.after}
if options.guards_only:
    jars[2] = options.guards_only
suite = list(cases())
src = dict((n, c) for n, c, _ in suite)["offset"]
start = "int n=read();"
for name, guard, old, new, inputs in [
    (
        "guarded_offset",
        "if (4095 <= n || n < 0) {write(0); return 0;}",
        "",
        "",
        [
            "1200 4093",
            "60000 63",
            "600000 3",
            "1 0",
            "1 1",
            "1 2",
            "1 4095",
            "1 2147483647",
        ],
    ),
    (
        "guarded_stride",
        "if (n >= 4095 || n < 0) {write(0); return 0;}",
        "i=i+1;}  r=r+1",
        "i=i+2;}  r=r+1",
        ["2400 4093", "120000 63", "2 2", "1 4095"],
    ),
    (
        "guarded_reverse",
        "if (n < 2 || 4093 < n) {write(0); return 0;}",
        "i=1; while(i<n){s=s+a[i+2]+a[i-1]; i=i+1;}",
        "i=4092; while(i>=n){s=s+a[i+2]+a[i-1]; i=i-2;}",
        ["2400 2", "120000 4029", "1 4092", "1 4093", "1 -2147483648"],
    ),
]:
    code = (
        src.replace(start, start + guard).replace(old, new)
        if old
        else src.replace(start, start + guard)
    )
    if name != "guarded_reverse":
        code = code.replace("write(a[n-1]);", "if(n>0) {write(a[n-1]);}")
    suite.append((name, code, inputs))


def prepare(case):
    name, code, inputs = case
    d = w / name
    d.mkdir(exist_ok=True)
    src = d / "main.spl"
    src.write_text(code)
    ref = d / "ref"
    c = code.replace("transform(a,a[1],", "transform(a,&a[1],")
    sp.run(
        ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", ref],
        input=(Path("runtime/runtime.c").read_text() + c).encode(),
        check=True,
    )
    exes = {}
    for i, jar in sorted(jars.items()):
        ll = d / f"{i}.ll"
        exe = d / f"{i}"
        ll.write_bytes(
            sp.check_output(
                ["java", "-cp", f"{jar}:{options.antlr}", "Main", "--emit-ir", src]
            )
        )
        sp.run(["opt-19", "-passes=verify", "-disable-output", ll], check=True)
        if name not in (
            "offset",
            "guarded_offset",
            "guarded_stride",
            "guarded_reverse",
        ) and i not in (1, 3):
            continue
        existing = next(
            (j for j in exes if (d / f"{j}.ll").read_bytes() == ll.read_bytes()), None
        )
        if existing is None:
            sp.run(
                [
                    "clang-19",
                    "-Wno-override-module",
                    "-O0",
                    ll,
                    "runtime/runtime.c",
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
        exes[i] = exe if existing is None else exes[existing]
    return name, inputs, ref, exes


def cpu():
    a = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((a.ru_utime + a.ru_stime) * 1e6)


with ThreadPoolExecutor(5) as pool:
    benchmarks = list(pool.map(prepare, suite))
os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
rng = random.Random(1004)
out = csv.writer(sys.stdout, lineterminator="\n")
out.writerow(
    ["program", "input", "config", "median_us", "min_us", "max_us", "samples_us"]
)
for name, inputs, ref, exes in benchmarks:
    for inp in inputs:
        payload = (inp + "\n").encode()
        expected = sp.check_output([ref], input=payload)
        times = {exe: [] for exe in exes.values()}
        order = list(times)
        rounds = 21 if 0 in exes else 9
        for r in range(rounds + 1):
            rng.shuffle(order)
            for exe in order:
                begin = cpu()
                got = sp.check_output([exe], input=payload, timeout=15)
                elapsed = cpu() - begin
                assert got == expected, (name, inp, exe, got, expected)
                if r:
                    times[exe].append(elapsed)
        for i, exe in exes.items():
            samples = times[exe]
            out.writerow(
                [
                    name,
                    inp,
                    ["v1", "before", "guard-proofs", "after"][i],
                    statistics.median(samples),
                    min(samples),
                    max(samples),
                    " ".join(map(str, samples)),
                ]
            )
        sys.stdout.flush()
