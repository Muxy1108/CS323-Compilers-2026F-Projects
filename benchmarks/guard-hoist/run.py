"""Measure outer-loop guard hoisting from the repository root (Linux, LLVM 19)."""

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

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "b04"))
from cases import cases


def test_programs():
    dot = Path("examples/dot_product.spl").read_text()
    yield "dot", dot, [
        (r, n) for r in (0, 1, 500000) for n in (-1, 0, 1, 7, 8, 9, 17)
    ] + [(1300, 4096), (700000, 7), (300000, 17)]
    yield "changing_bound", dot.replace("i < count", "i < count + round % 2"), [
        (0, 7),
        (1, 8),
        (25, 6),
        (60, 9),
    ]
    yield "calls", dot.replace(
        "round = round + 1;", "write(round); round = round + 1;"
    ), [(0, 7), (1, 8), (21, 9)]
    offset = next(source for name, source, _ in cases() if name == "offset")
    offset = offset.replace("write(a[n-1]);", "if (0<n) {write(a[n-1]);}")
    yield "affine", offset, [(0, 63), (1, 1), (1, 63), (60000, 63), (1200, 4093)]
    matrix = (
        Path("examples/matrix_multiply_blocked.spl")
        .read_text()
        .replace("[64]", "[192]")
    )
    yield "matrix", matrix, [(187,), (192,)]


def cpu():
    r = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((r.ru_utime + r.ru_stime) * 1e6)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for key in ("work", "antlr", "baseline", "candidate"):
        p.add_argument(key, type=Path)
    p.add_argument("--rounds", type=int, default=21)
    a = p.parse_args()
    a.work.mkdir(parents=True, exist_ok=True)
    runtime = Path("runtime/runtime.c")
    variants = {
        "before": (a.baseline, []),
        "off": (a.candidate, ["-Dp6.loop.hoist-version-guard=false"]),
        "default": (a.candidate, []),
        "affine-on": (a.candidate, ["-Dp6.loop.hoist-affine-guard=true"]),
    }

    def compile_case(item):
        name, code, inputs = item
        folder = a.work / name
        folder.mkdir(exist_ok=True)
        spl = folder / "case.spl"
        spl.write_text(code)
        ref = folder / "reference"
        sp.run(
            ["clang-19", "-O1", "-fwrapv", "-x", "c", "-", "-o", ref],
            input=(runtime.read_text() + code).encode(),
            check=True,
        )
        files = {}
        binaries = {}
        for tag, (jar, flags) in variants.items():
            ll = folder / f"{tag}.ll"
            exe = folder / tag
            code = sp.check_output(
                ["java", *flags, "-cp", f"{jar}:{a.antlr}", "Main", "--emit-ir", spl]
            )
            ll.write_bytes(code)
            files[tag] = code
            if code not in binaries:
                sp.run(["opt-19", "-passes=verify", "-disable-output", ll], check=True)
                sp.run(
                    ["clang-19", "-Wno-override-module", "-O0", ll, runtime, "-o", exe],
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
                        folder / f"{tag}.s",
                    ],
                    check=True,
                )
                binaries[code] = exe
        assert files["before"] == files["off"], name
        return name, inputs, ref, {tag: binaries[code] for tag, code in files.items()}

    with ThreadPoolExecutor(4) as pool:
        built = list(pool.map(compile_case, test_programs()))
    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    rng = random.Random(9182)
    w = csv.writer(sys.stdout, lineterminator="\n")
    w.writerow(
        ["case", "input", "config", "median_us", "min_us", "max_us", "samples_us"]
    )
    for name, inputs, ref, binaries in built:
        for sizes in inputs:
            data = " ".join(map(str, sizes)).encode() + b"\n"
            want = sp.check_output([ref], input=data)
            order = list(dict.fromkeys(binaries.values()))
            samples = {exe: [] for exe in order}
            for trial in range(a.rounds + 1):
                rng.shuffle(order)
                for exe in order:
                    start = cpu()
                    actual = sp.check_output([exe], input=data, timeout=20)
                    elapsed = cpu() - start
                    if actual != want:
                        raise RuntimeError(
                            f"{name} input {sizes} via {exe}: {actual!r} != {want!r}"
                        )
                    if trial:
                        samples[exe].append(elapsed)
            for tag, exe in binaries.items():
                ms = samples[exe]
                w.writerow(
                    [
                        name,
                        data.decode().strip(),
                        tag,
                        statistics.median(ms),
                        min(ms),
                        max(ms),
                        " ".join(map(str, ms)),
                    ]
                )
            sys.stdout.flush()


if __name__ == "__main__":
    main()
