#!/usr/bin/env python3
"""Validate calibration artifacts and the final report against raw evidence."""

from __future__ import annotations

import collections
import csv
import gzip
import hashlib
import json
import math
import re
import statistics
import subprocess
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "benchmark_calibration/data"
REPORT = ROOT / "OJ_BENCHMARK_CALIBRATION_REPORT.md"


def read_csv(path: Path) -> list[dict[str, str]]:
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="") as stream:
        return list(csv.DictReader(stream))


def main() -> None:
    # Required deliverables.
    assert REPORT.is_file() and REPORT.stat().st_size > 10_000
    required = [
        "raw_timing_with_c.csv.gz",
        "per_input_timing_with_c.csv",
        "per_program_matrix.csv",
        "static_metrics.csv",
        "program_classification.csv",
        "correlation_stats.csv",
        "per_program_contributions.csv",
        "recalibrated_results.csv",
        "cross_validation_summary.csv",
        "recommended_suite.json",
        "version_identity_table.json",
    ]
    for name in required:
        assert (DATA / name).is_file(), name

    # Package hashes were not modified.
    identities = json.loads((DATA / "version_identity_table.json").read_text())
    for item in identities:
        actual = hashlib.sha256((ROOT / item["archive"]).read_bytes()).hexdigest()
        assert actual == item["archive_sha256"], item["version"]

    # Clean timing has exact 21 observations for every valid version/input.
    raw = read_csv(DATA / "raw_timing_with_c.csv.gz")
    counts = collections.Counter((row["version"], row["id"]) for row in raw)
    assert set(counts.values()) == {21}, collections.Counter(counts.values())
    versions = {"v0", "v1", "v2", "v3", "v4", "v5", "v6.0", "v6.1", "C-O0"}
    assert {row["version"] for row in raw} == versions
    assert len({row["id"] for row in raw}) == 142
    assert all(float(row["cpu_us"]) > 0 for row in raw)
    missing = {
        identifier
        for identifier in {row["id"] for row in raw}
        if counts[("v2", identifier)] != 21
    }
    assert missing == {"141", "142"}, missing

    # Per-input summary agrees with raw medians; no invalid timing slipped in.
    summary = read_csv(DATA / "per_input_timing_with_c.csv")
    grouped = collections.defaultdict(list)
    for row in raw:
        grouped[(row["version"], row["id"])].append(float(row["cpu_us"]))
    for row in summary:
        values = grouped[(row["version"], row["id"])]
        assert len(values) == 21
        assert math.isclose(
            float(row["median_us"]),
            float(statistics.median(values)),
            rel_tol=0,
            abs_tol=1e-6,
        )
        assert int(row["rounds"]) == 21

    # Every timed standard program has a complete merged per-program row for
    # each version in which it compiled.
    matrix = read_csv(DATA / "per_program_matrix.csv")
    assert len({row["program"] for row in matrix}) == 65
    required_static = ("ir_instructions", "basic_blocks", "asm_instructions", "text_bytes")
    for row in matrix:
        for field in required_static:
            assert row[field] not in ("", None), (row["program"], row["version"], field)

    classification = read_csv(DATA / "program_classification.csv")
    assert len(classification) == 144
    assert len({row["source_sha256"] for row in classification}) == 144
    assert sum(row["suite_role"] == "validation/forensic fixture" for row in classification) == 36

    # Required report sections and no accidental numeric sentinel.
    report = REPORT.read_text()
    for heading in (
        "## 1. Historical version identities and package hashes",
        "## 2. Local reproduction and historical performance matrix",
        "## 3. Per-program benchmark classification",
        "## 4. Local–OJ correlation",
        "## 5. Identified benchmark representativeness problems",
        "## 6. Recalibrated three-layer benchmark",
        "## 7. Original versus recalibrated results",
        "## 8. Cross-validation results",
        "## 9. Recommended benchmark suite for future v6.x development",
    ):
        assert heading in report, heading
    assert not re.search(r"\b(?:NaN|nan)\b", report), "numeric NaN sentinel in report"

    # No tracked compiler/source/test file changed.
    changed = subprocess.check_output(
        ["git", "status", "--short", "--untracked-files=no"],
        cwd=ROOT,
        text=True,
    ).strip()
    assert changed == "", changed
    print("validated: 142 inputs, 26,796 clean timed observations, 144 classified sources")


if __name__ == "__main__":
    main()
