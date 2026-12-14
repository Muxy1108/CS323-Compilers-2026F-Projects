#!/usr/bin/env python3
"""Run one interleaved 21-round session containing all versions and C -O0.

The C baseline uses the same independent reference programs and Clang -O0
settings described by the course specification. It is timed as one additional
cohort member in each randomized round, so absolute speedups against C and
version-to-version ratios come from the same timing sessions.
"""

from __future__ import annotations

import collections
import gzip
import json
import os
import random
import resource
import statistics
import subprocess as sp
import sys
import time
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
sys.path.insert(0, str(SCRIPTS))
import run_benchmark as rb  # noqa: E402


def read_gz_csv(path: Path) -> list[dict[str, str]]:
    with gzip.open(path, "rt", newline="") as stream:
        return list(rb.csv.DictReader(stream))


def prepare_c_baselines(rows: list[dict]) -> dict[str, Path]:
    folder = rb.WORK / "native" / "C-O0"
    folder.mkdir(parents=True, exist_ok=True)
    suite = rb.WORK / "suite"
    binaries: dict[str, Path] = {}
    grouped: dict[str, list[dict]] = collections.defaultdict(list)
    for row in rows:
        if row["timed"]:
            grouped[row["program"]].append(row)
    for program, items in sorted(grouped.items()):
        if "reference_c" in items[0]:
            c_source = folder / f"{program}.c"
            c_source.write_text(
                (rb.ROOT / "runtime/runtime.c").read_text()
                + "\n"
                + items[0]["reference_c"]
            )
        elif not (suite / f"{program}.c").is_file():
            # The frozen B04 fixtures use the C-compatible subset of SPL.
            c_source = folder / f"{program}.c"
            c_source.write_text(
                (rb.ROOT / "runtime/runtime.c").read_text()
                + "\n"
                + (suite / f"{program}.spl").read_text()
            )
        else:
            c_source = suite / f"{program}.c"
        binary = folder / f"{program}.exe"
        rb.run(
            [rb.CLANG, "-O0", "-fwrapv", c_source, "-o", binary],
            timeout=120,
        )
        for row in items:
            expected = (suite / f"{row['id']}.out").read_bytes()
            completed = sp.run(
                [str(binary)],
                input=bytes.fromhex(row["stdin"]),
                capture_output=True,
                timeout=90,
            )
            if completed.returncode != 0 or completed.stdout != expected:
                raise RuntimeError(
                    f"C -O0 baseline mismatch for {row['id']} {program}: "
                    f"exit={completed.returncode}, out={completed.stdout[:80]!r}"
                )
        binaries[program] = binary
    return binaries


def summarize(
    version: str,
    row: dict,
    observations: list[tuple[float, float]],
    measured_as: str,
) -> dict:
    cpu = sorted(value[0] for value in observations)
    wall = [value[1] for value in observations]
    median = statistics.median(cpu)
    q1, q3 = statistics.quantiles(cpu, n=4, method="inclusive")[0::2]
    mean = statistics.fmean(cpu)
    stdev = statistics.stdev(cpu) if len(cpu) > 1 else 0.0
    return {
        "version": version,
        "id": row["id"],
        "program": row["program"],
        "suite": row["suite"],
        "branch": row["branch"],
        "families": "|".join(row["families"]),
        "stdin": row["stdin"],
        "median_us": median,
        "q1_us": q1,
        "q3_us": q3,
        "min_us": min(cpu),
        "max_us": max(cpu),
        "mean_us": round(mean, 2),
        "stdev_us": round(stdev, 2),
        "relative_iqr": round((q3 - q1) / median, 6) if median else "",
        "cv": round(stdev / mean, 6) if mean else "",
        "median_wall_us": statistics.median(wall),
        "measured_as": measured_as,
        "rounds": len(cpu),
    }


def main() -> None:
    rows = rb.materialize_suite()
    rb.generate_references(rows, 6)
    row_by_id = {row["id"]: row for row in rows}
    verification = read_gz_csv(rb.DATA / "verification.csv.gz")
    valid = {
        (item["version"], item["id"])
        for item in verification
        if item["status"] == "PASS"
    }
    c_binaries = prepare_c_baselines(rows)
    version_binaries = {
        version.name: {
            program: rb.WORK / "native" / version.name / f"{program}.exe"
            for program in {row["program"] for row in rows}
        }
        for version in rb.VERSIONS
    }
    timed = [row for row in rows if row["timed"]]
    rb.os.sched_setaffinity(0, {rb.CPU})
    rb.stack_cap()
    rng = random.Random(20261214)
    raw: list[dict] = []
    summary: list[dict] = []
    started = time.time()
    for index, row in enumerate(timed, 1):
        identifier = row["id"]
        program = row["program"]
        stdin = bytes.fromhex(row["stdin"])
        expected = (rb.WORK / "suite" / f"{identifier}.out").read_bytes()
        candidates: list[tuple[str, Path]] = [("C-O0", c_binaries[program])]
        for version in rb.VERSIONS:
            if (version.name, identifier) in valid:
                candidates.append(
                    (version.name, version_binaries[version.name][program])
                )
        # Group byte-identical executables; C -O0 remains a separate baseline.
        by_hash: dict[str, list[tuple[str, Path]]] = collections.defaultdict(list)
        for name, binary in candidates:
            by_hash[rb.digest_file(binary)].append((name, binary))
        groups = list(by_hash.values())
        reps = {group[0][0]: group for group in groups}
        samples: dict[str, list[tuple[float, float]]] = collections.defaultdict(list)
        for rep_name in sorted(reps):
            rb.measure_once(reps[rep_name][0][1], stdin, expected)
        for round_index in range(1, rb.ROUNDS + 1):
            order = sorted(reps)
            rng.shuffle(order)
            for position, rep_name in enumerate(order, 1):
                cpu_us, wall_us = rb.measure_once(
                    reps[rep_name][0][1], stdin, expected
                )
                samples[rep_name].append((cpu_us, wall_us))
                for name, version_binary in reps[rep_name]:
                    raw.append(
                        {
                            "version": name,
                            "id": identifier,
                            "program": program,
                            "suite": row["suite"],
                            "branch": row["branch"],
                            "round": round_index,
                            "order": position,
                            "measured_as": rep_name,
                            "cpu_us": cpu_us,
                            "wall_us": wall_us,
                        }
                    )
        for rep_name, group in sorted(reps.items()):
            for name, version_binary in group:
                summary.append(summarize(name, row, samples[rep_name], rep_name))
        rb.write_csv(rb.DATA / "raw_timing_with_c.csv.gz", raw)
        rb.write_csv(rb.DATA / "per_input_timing_with_c.csv", summary)
        print(
            f"[C+versions {index}/{len(timed)}] {identifier} {program} "
            f"({len(candidates)} configs, {len(groups)} unique binaries, "
            f"{time.time() - started:.1f}s)",
            flush=True,
        )
    # Preserve the version-only timing session under an unambiguous name.
    version_only_raw = rb.DATA / "raw_timing.csv.gz"
    if version_only_raw.is_file() and not (rb.DATA / "raw_timing_versions_only.csv.gz").is_file():
        version_only_raw.rename(rb.DATA / "raw_timing_versions_only.csv.gz")
    version_only_input = rb.DATA / "per_input_timing.csv"
    if version_only_input.is_file() and not (rb.DATA / "per_input_timing_versions_only.csv").is_file():
        version_only_input.rename(rb.DATA / "per_input_timing_versions_only.csv")


if __name__ == "__main__":
    main()
