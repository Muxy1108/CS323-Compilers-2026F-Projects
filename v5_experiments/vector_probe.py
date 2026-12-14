#!/usr/bin/env python3
"""Measure D3 on the dynamic-start loop that its legality rules actually accept."""
import os
import random
import statistics
import subprocess

from experiment import PROFILE_FLAGS, STATS, RUNTIME, measure, run, stack_cap, write_csv
from prepare import ANTLR, JAVA, REPO, WORK


def signed(value):
    return (value + 2**31) % 2**32 - 2**31


def main():
    os.sched_setaffinity(0, {2})
    stack_cap()
    base = WORK / "vector-probe"
    base.mkdir(exist_ok=True)
    source = base / "probe.spl"
    source.write_text((REPO / "examples/vector_offset.spl").read_text().replace(
        "[64]", "[3000000]"))
    profiles = ["R4", "A", "D3", "D4"]
    commands = {}
    flags_log = []
    for label in profiles:
        tree, flags = PROFILE_FLAGS.get(label, (label, []))
        java = [JAVA, *flags, *STATS, "-cp", f"{WORK / tree / 'target/project.jar'}:{ANTLR}",
                "Main", "--emit-ir", source]
        output = subprocess.run(java, check=True, capture_output=True, timeout=90)
        flags_log.append(f"\n[{label}]\n{output.stderr.decode()}")
        ir = base / f"{label}.ll"
        ir.write_bytes(output.stdout)
        binary = base / f"{label}.exe"
        run(["opt-19", "-passes=verify", "-disable-output", ir])
        run(["clang-19", "-O0", ir, RUNTIME, "-o", binary])
        run(["clang-19", "-O0", "-S", ir, "-o", base / f"{label}.s"])
        commands[label] = binary
    (base / "pass-events.log").write_text("".join(flags_log))
    rng = random.Random(34)
    records = []
    for start, end in ((1, 1500003), (3, 2600000)):
        data = f"{start}\n{end}\n".encode()
        total = signed(3 * (end - start) * (end + start - 1) // 2)
        expected = f"{total}\n{3 if start == 1 else 0}\n33\n".encode()
        for _ in range(2):
            for label in profiles:
                measure(label, commands[label], data, expected)
        for i in range(31):
            rng.shuffle(profiles)
            for order, label in enumerate(profiles, 1):
                cpu, wall = measure(label, commands[label], data, expected)
                records.append({"start": start, "end": end, "config": label, "round": i + 1,
                                "order": order, "cpu_us": cpu, "wall_us": wall})
        print(start, end, {label: statistics.median(row["cpu_us"] for row in records
                                                    if row["start"] == start
                                                    and row["config"] == label)
                           for label in profiles})
    write_csv(WORK / "raw-vector-probe.csv.gz", records)


if __name__ == "__main__":
    main()
