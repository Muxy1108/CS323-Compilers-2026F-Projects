"""Compare v1, v2, current baseline and independent v3 ablations at Clang 19 -O0."""

import argparse
import csv
import hashlib
import os
import random
import resource
import statistics
import subprocess as sp
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "b04"))
from cases import cases

FLAGS = {
    "B01": "inline.changed-only",
    "B02": "loop.early-reduction",
    "B03": "memory.join-values",
    "B04": "loop.version-offsets",
    "B05": "arithmetic.power-budget",
}
CLASS = {
    "B01": "specialization_loop multiblock_inline",
    "B02": "loop_alias_perf stride reverse sum loop_address loop_fusion_perf",
    "B03": "same distinct overlap raw war waw streams allocation",
    "B04": "offset dot_product loop_vector array_transform_vector fixed_unroll "
    "matrix_multiply_blocked mixed matrix_update_blocked nested_loop cube transpose "
    "producer update loop_fusion loop_blocking",
    "B05": "sample",
}


def extra_cases():
    yield "B01", "call_chain_loop", Path("examples/call_chain_loop.spl").read_text(), [
        "4000000",
        "0",
    ]
    yield "B02", "counted", """
int main0(){int n=read(); int delta=read(); int s=0; int i=0;
while(i<n){s=s+delta; i=i+1;} write(s); return 0;}
""", [
        "12000000 11",
        "12000000 -2147483648",
        "0 -9",
    ]
    yield "B03", "join", """
int a[2]; int global;
int main0(){int n=read(); int seed=read(); int i=0; int sum=0;
while(i<n){if(i%2==0){a[0]=seed+i;}else{a[0]=seed-i;}
sum=sum+a[0];i=i+1;} write(sum); write(a[0]); return 0;}
""", [
        "8000000 11",
        "8000000 -2147483648",
        "0 7",
    ]
    yield "B05", "power", """
int main0(){int n=read(); int x=read(); int s=0; int i=0;
while(i<n){x=x+1; s=s+(x^32)+(x^17); i=i+1;}
write(s); return 0;}
""", [
        "1000000 7",
        "1000000 -2147483648",
        "0 7",
    ]


def cpu():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((usage.ru_utime + usage.ru_stime) * 1e6)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path)
    parser.add_argument("antlr", type=Path)
    for name in ("v1", "v2", "before", "candidate"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--rounds", type=int, default=13)
    args = parser.parse_args()
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    jobs = {"v1": (args.v1, []), "v2": (args.v2, []), "before": (args.before, [])}
    jobs.update(
        {
            tag: (
                args.candidate,
                [
                    f"-Dp6.v3.{flag}={str(tag != 'off-' + category).lower()}"
                    for category, flag in FLAGS.items()
                ],
            )
            for tag in ("all", *("off-" + category for category in FLAGS))
        }
    )
    jobs["default"] = (args.candidate, [])
    for category, flag in FLAGS.items():
        enabled = category in ("B01", "B03")
        jobs["toggle-" + category] = (
            args.candidate,
            [f"-Dp6.v3.{flag}={str(enabled).lower()}"],
        )
    category = {name: key for key, names in CLASS.items() for name in names.split()}
    suite = [(category[name], name, src, inputs) for name, src, inputs in cases()]
    suite.extend(extra_cases())
    files = []
    for _, name, source, _ in suite:
        path = work / (name + ".spl")
        path.write_text(source)
        files.append(path)

    sp.run(
        [
            "javac",
            "--release",
            "17",
            "-cp",
            f"{args.candidate}:{args.antlr}",
            "-d",
            work,
            "benchmarks/b04/Batch.java",
        ],
        check=True,
    )

    def emit(item):
        tag, (jar, flags) = item
        folder = work / tag
        folder.mkdir(exist_ok=True)
        sp.run(
            [
                "java",
                "-XX:ActiveProcessorCount=1",
                *flags,
                "-cp",
                f"{jar.resolve()}:{args.antlr.resolve()}:{work}",
                "Batch",
                *files,
            ],
            cwd=folder,
            stderr=sp.DEVNULL,
            check=True,
        )

    def compile_native(item):
        exe, ll = item
        sp.run(["opt-19", "-passes=verify", "-disable-output", ll], check=True)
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

    def reference(case):
        _, name, code, inputs = case
        exe = work / (name + ".ref")
        code = code.replace("transform(a,a[1],", "transform(a,&a[1],")
        code = code.replace("(x^32)", "__spl_pow(x,32)").replace(
            "(x^17)", "__spl_pow(x,17)"
        )
        sp.run(
            ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", exe],
            input=(runtime + code).encode(),
            check=True,
        )
        return [
            sp.check_output([exe], input=(value + "\n").encode()) for value in inputs
        ]

    runtime = Path("runtime/runtime.c").read_text()
    exe_by_case = {}
    ll_by_exe = {}
    with ThreadPoolExecutor(4) as pool:
        list(pool.map(emit, jobs.items()))
        for tag in jobs:
            for path in files:
                ll = work / tag / (path.name + ".ll")
                # Blank lines do not affect lowering. Share measurements
                # across compiler configurations that only differ in spacing.
                normalized = b"\n".join(
                    line.strip()
                    for line in ll.read_bytes().splitlines()
                    if line.strip()
                )
                exe = work / hashlib.sha256(normalized).hexdigest()[:24]
                exe_by_case[tag, path.stem] = exe
                ll_by_exe[exe] = ll
        list(pool.map(compile_native, ll_by_exe.items()))
        references = list(pool.map(reference, suite))

    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    rng = random.Random(1307)
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(
        [
            "category",
            "program",
            "input",
            "config",
            "median_us",
            "min_us",
            "max_us",
            "module",
            "samples_us",
        ]
    )
    for (group, name, _, inputs), outputs in zip(suite, references):
        for value, expected in zip(inputs, outputs):
            payload = (value + "\n").encode()
            order = list(dict.fromkeys(exe_by_case[tag, name] for tag in jobs))
            measurements = {exe: [] for exe in order}
            for trial in range(args.rounds + 1):
                rng.shuffle(order)
                for exe in order:
                    start = cpu()
                    actual = sp.check_output([exe], input=payload, timeout=15)
                    elapsed = cpu() - start
                    if actual != expected:
                        raise AssertionError(
                            (name, value, ll_by_exe[exe], actual, expected)
                        )
                    if trial:
                        measurements[exe].append(elapsed)
            for tag in jobs:
                exe = exe_by_case[tag, name]
                ms = measurements[exe]
                writer.writerow(
                    [
                        group,
                        name,
                        value,
                        tag,
                        statistics.median(ms),
                        min(ms),
                        max(ms),
                        exe.name,
                        " ".join(map(str, ms)),
                    ]
                )
            sys.stdout.flush()


if __name__ == "__main__":
    main()
