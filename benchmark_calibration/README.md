# Benchmark Calibration Artifacts

This directory contains the reproducible artifacts for
[OJ_BENCHMARK_CALIBRATION_REPORT.md](../OJ_BENCHMARK_CALIBRATION_REPORT.md).
No compiler optimization source, existing submission archive, or existing test
was modified.

## Reproduce

Run from the repository root in an otherwise idle environment:

```bash
python3 -B benchmark_calibration/scripts/freeze_versions.py
python3 -B benchmark_calibration/scripts/run_benchmark.py --stage build
python3 -B benchmark_calibration/scripts/run_benchmark.py --stage verify
python3 -B benchmark_calibration/scripts/time_with_c_baseline.py
python3 -B benchmark_calibration/scripts/analyze_calibration.py
python3 -B benchmark_calibration/scripts/classify_benchmarks.py
python3 -B benchmark_calibration/scripts/generate_report.py
python3 -B benchmark_calibration/scripts/validate_outputs.py
```

Builds, IR, assembly, and native executables are created under
`/tmp/p6-benchmark-calibration` (override with `CAL_WORK`). Package identities,
verification results, compact per-input/per-program summaries, and raw timing
rounds are retained in `data/`.

`time_with_c_baseline.py` runs one interleaved session containing the historical
versions and an independent `clang-19 -O0 -fwrapv` reference. The primary clean
timing file is `data/raw_timing_with_c.csv.gz`. Earlier preliminary sessions
that ran while the host was busy are preserved with `_contended` names and are
excluded from the report.

## Important identity

- `submission_v6.zip` is the **v6.1** package (SHA-256 `b28d3999…`).
- `forensics/v6_b03/build/M3L/submission.zip` is the **v6.0** package (SHA-256
  `96d3a8f8…`).

The authoritative hashes and source-package comparisons are in
`data/version_identity_table.json`.
