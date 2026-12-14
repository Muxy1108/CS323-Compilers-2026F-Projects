#!/usr/bin/env python3
"""Generate the final Markdown calibration report from retained evidence."""

from __future__ import annotations

import collections
import csv
import gzip
import hashlib
import json
import math
import statistics
from pathlib import Path
from typing import Any, Iterable


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "benchmark_calibration/data"
OUT = ROOT / "OJ_BENCHMARK_CALIBRATION_REPORT.md"

VERSIONS = ["v0", "v1", "v2", "v3", "v4", "v5", "v6.0", "v6.1"]
REQUESTED = ["v1", "v2", "v3", "v4", "v5", "v6.0", "v6.1"]
BRANCHES = ["B01", "B02", "B03", "B04", "B05"]
ORIGINAL_GROUP = {
    "B01": "B01_equal_input",
    "B02": "B02_equal_input",
    "B03": "B03_equal_input",
    "B04": "B04_frozen_8_4_3",
    "B05": "B05_equal_input",
}


def read_csv(path: Path) -> list[dict[str, str]]:
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="") as stream:
        return list(csv.DictReader(stream))


def md_table(headers: list[str], rows: Iterable[Iterable[Any]]) -> str:
    lines = [
        "| " + " | ".join(headers) + " |",
        "| " + " | ".join("---" for _ in headers) + " |",
    ]
    for row in rows:
        lines.append(
            "| " + " | ".join(str(cell).replace("|", "\\|").replace("\n", " ") for cell in row) + " |"
        )
    return "\n".join(lines)


def n(value: Any, digits: int = 3) -> str:
    if value in (None, "", float("nan")):
        return "—"
    return f"{float(value):.{digits}f}"


def pct(value: Any, digits: int = 3) -> str:
    if value in (None, "", "nan"):
        return "—"
    return f"{float(value):.{digits}f}%"


def pct_change(value: Any, digits: int = 2) -> str:
    if value in (None, "", "nan"):
        return "—"
    return f"{float(value):+.{digits}f}%"


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main() -> None:
    identities = json.loads((DATA / "version_identity_table.json").read_text())
    identity_by_version = {row["version"]: row for row in identities}
    environment = json.loads((DATA / "environment.json").read_text())
    manifest = json.loads((DATA / "benchmark_manifest.json").read_text())
    by_id = {row["id"]: row for row in manifest}
    oj_payload = json.loads((DATA / "known_oj_scores.json").read_text())
    oj = collections.defaultdict(dict)
    for item in oj_payload["scores"]:
        oj[item["branch"]][item["version"]] = float(item["speedup"])
    oj_sources = collections.defaultdict(dict)
    for item in oj_payload["scores"]:
        oj_sources[item["branch"]][item["version"]] = item["source"]
    user_changes = oj_payload["v6_1_user_reported_changes"]

    matrix_rows = read_csv(DATA / "branch_performance_matrix.csv")
    matrix = {
        (row["group"], row["version"]): row for row in matrix_rows
    }
    verification = read_csv(DATA / "verification.csv.gz")
    verification_counts = collections.defaultdict(collections.Counter)
    for row in verification:
        verification_counts[row["version"]][row["status"]] += 1
    static_rows = read_csv(DATA / "static_branch_matrix.csv")
    static = {
        (row["suite"], row["branch"], row["version"]): row
        for row in static_rows
    }
    per_program = read_csv(DATA / "per_program_timing.csv")
    per_program_by_key = {
        (row["program"], row["version"]): row for row in per_program
    }
    classifications = read_csv(DATA / "program_classification.csv")
    corr = read_csv(DATA / "correlation_stats.csv")
    corr_by = {(row["branch"], row["metric"]): row for row in corr}
    local_oj = read_csv(DATA / "local_oj_scores.csv")
    v61 = read_csv(DATA / "v61_local_oj_comparison.csv")
    v61_by = {(row["branch"], row["metric"]): row for row in v61}
    contributions = read_csv(DATA / "per_program_contributions.csv")
    recalibrated = read_csv(DATA / "recalibrated_results.csv")
    recal_by = {(row["version"], row["branch"]): row for row in recalibrated}
    cv_summary = read_csv(DATA / "cross_validation_summary.csv")
    sensitivity = read_csv(DATA / "recalibration_sensitivity.csv")
    recommended = json.loads((DATA / "recommended_suite.json").read_text())
    inventory = json.loads((DATA / "program_inventory_summary.json").read_text())

    # Count timed inputs per version and suite.
    timed_ids = {row["id"] for row in manifest if row["timed"]}
    timed_standard = {
        row["id"] for row in manifest if row["timed"] and row["suite"] == "standard"
    }
    timed_micro = {
        row["id"] for row in manifest if row["timed"] and row["suite"] == "micro"
    }
    valid_by_version = collections.defaultdict(set)
    for row in verification:
        if row["status"] == "PASS" and row["id"] in timed_ids:
            valid_by_version[row["version"]].add(row["id"])

    out: list[str] = []
    out.append("# Project 6 — Benchmark Calibration Report")
    out.append("")
    out.append(
        "This report freezes the actual historical submission packages, reruns "
        "them under one local toolchain and input set, audits the benchmark "
        "programs, measures local–OJ correlation, and proposes a conservatively "
        "regularized three-layer benchmark. No compiler optimization source was "
        "edited, no submission archive was overwritten, no test was removed, no "
        "OJ submission was made, and no Git push was performed."
    )
    out.append("")
    out.append(
        "The main result is a clear separation between mechanism evidence and "
        "OJ prediction. The existing B04 frozen proxy remains the only branch "
        "with a validated absolute match to recorded OJ scores. The B01 and B03 "
        "local proxies are strong mechanism detectors whose aggregate gains are "
        "dominated by a few tailored programs; they overstate the observed v6.1 "
        "OJ change by orders of magnitude. Recalibration improves B03 ordering "
        "and preserves B01/B04 ordering, while absolute scale prediction remains "
        "limited by sparse historical OJ data and distribution shift."
    )
    out.append("")
    out.append("## 1. Historical version identities and package hashes")
    out.append("")
    out.append(
        "The root file `submission_v6.zip` is the **v6.1** package. The actual "
        "**v6.0** package is `forensics/v6_b03/build/M3L/submission.zip`. This "
        "naming ambiguity is material and is frozen explicitly below. `v0` is "
        "included as an extra pre-v1 reference because it has a recorded B04 OJ "
        "score; the requested sequence remains v1 through v6.1."
    )
    out.append("")
    identity_table = []
    for version in VERSIONS:
        record = identity_by_version[version]
        identity_table.append(
            [
                version,
                record["archive"],
                f"`{record['archive_sha256']}`",
                record["git_anchor"],
                "yes" if record["source_matches_package"] else
                f"no ({len(record['source_package_differences'])} files)",
                record.get("note", ""),
            ]
        )
    out.append(
        md_table(
            [
                "Version",
                "Authoritative archive",
                "SHA-256",
                "Git/source anchor",
                "Archive matches source tree",
                "Identity note",
            ],
            identity_table,
        )
    )
    out.append("")
    out.append(
        "Source/package differences are deliberate provenance evidence. The v1 "
        "archive differs from the `ad5b25f` source tree in `IrInstruction.java` "
        "and `ScalarOptimizer.java`; the archive is the submission identity. "
        "The v2 package matches `1f1b747` (and the lowercase duplicate at "
        "`244ceff`). v3 and v4 match `ad6feed` and `96b7dbc`. v5 matches "
        "`forensics/v5a2/T` and `forensics/v6_b03/V5`; v6.0 matches the M3L "
        "snapshot, and v6.1 matches `forensics/v6_1_b01_ipo/lab/D`. Complete "
        "per-member hashes are in "
        "[version_members.csv](benchmark_calibration/data/version_members.csv). "
        "Local candidate archives (the v5 conservative/diagnostic/performance "
        "zips and v6.1 A/B/C/E ablations) are not historical submissions and "
        "are excluded from the version matrix."
    )
    out.append("")
    mech_rows = [
        [
            "v0",
            "Pre-v1 baseline archive",
            "B04 absolute OJ reference only (1.0971×).",
        ],
        [
            "v1",
            "Single-block inlining; scalar simplification, SROA, LICM, pointer induction/termination",
            "Historical B01/B02/B04/B05 baseline; B04 score 1.8022×.",
        ],
        [
            "v2",
            "Multi-block/chain/recursive inlining, constant specialization, tail recursion, FunctionEffects forwarding/DSE/join values, loop transforms, vector/matrix kernels",
            "Large local changes and the B04 local regression.",
        ],
        [
            "v3",
            "v2.1 fixes plus early counted reduction, affine-offset versioning, power budget, short-reduction policy",
            "B03/B04 OJ recover; B02 local gains are much larger than observed OJ changes.",
        ],
        [
            "v4",
            "v3.1/v3.2 policies: deferred partial unroll, short scalar reductions, short store cost, profitability model",
            "Last pre-v5 compiler with the full v2/v4 transform stack.",
        ],
        [
            "v5",
            "Incremental reconstruction: single-block inlining, direct scalar tail recursion, A2 pointer induction/termination, B05 constant-power budget; no v2/v4 multi-block IPO or matrix/vector stack",
            "Actual v5 package is the `T` package; local B04 returns near v1.",
        ],
        [
            "v6.0",
            "v5 plus MemoryOptimizer M1/M2/M3L: precise locations, exact i32 store-to-load forwarding, local DSE",
            "M3L local B03 gain; frozen B04 binaries unchanged from v5.",
        ],
        [
            "v6.1",
            "v6.0 plus multi-block leaf inlining (I1), constant specialization (I2), bounded chain inlining (I3), and post-inline scalar cleanup",
            "B01 local IPO gain; B02/B03/B05 and frozen B04 binaries unchanged locally.",
        ],
    ]
    out.append(
        md_table(["Version", "Compiler mechanisms represented by the archive", "Calibration role"], mech_rows)
    )
    out.append("")

    # Section 2.
    out.append("## 2. Local reproduction and historical performance matrix")
    out.append("")
    out.append("### 2.1 Uniform environment, inputs, and validity")
    out.append("")
    out.append(
        f"All builds were compiled from their authoritative archives in isolated "
        f"trees using OpenJDK 21.0.13.1 with `--release 17`, ANTLR 4.13.2 "
        f"(`{environment['antlr_sha256']}`), LLVM/Clang 19.1.1, the same "
        f"`Makefile`, `Main.java`, `SplLexer.g4`, and `runtime.c` from repository "
        f"HEAD `{environment['repository_head']}`. No `-D` optimization overrides "
        f"were supplied. Student IR used `opt-19 -passes=verify` and "
        f"`clang-19 -O0`; native runs used the 128 MiB stack and exact stdout "
        f"checks. The independent C reference was compiled with "
        f"`clang-19 -O0 -fwrapv`; at `-O0` the checked C files produced identical "
        f"assembly with and without `-fwrapv`."
    )
    out.append("")
    out.append(
        f"Timing was serialized on logical CPU {environment['pinned_cpu']} "
        f"({environment['cpu_model']}), one warmup plus 21 randomized rounds per "
        f"input, recording subprocess user+system CPU time. Byte-identical "
        f"executables were measured once per round and shared. The clean session "
        f"contains {len(timed_ids)} timed inputs: {len(timed_standard)} standard "
        f"inputs (76 historic proxies + 27 frozen B04 inputs) and "
        f"{len(timed_micro)} new microbenchmark inputs, with C `-O0` included in "
        f"every interleaved round. Raw observations are preserved in "
        f"[raw_timing_with_c.csv.gz](benchmark_calibration/data/raw_timing_with_c.csv.gz)."
    )
    out.append("")
    validity_rows = []
    for version in VERSIONS:
        status = verification_counts[version]
        total = sum(status.values())
        passed = status.get("PASS", 0)
        timed_pass = len(valid_by_version[version])
        validity_rows.append(
            [
                version,
                f"{passed}/{total}",
                f"{timed_pass}/{len(timed_ids)}",
                status.get("LLVM_OR_CLANG", 0) + status.get("EMIT", 0),
                status.get("OUTPUT", 0),
                status.get("NATIVE_EXIT", 0) + status.get("TIMEOUT", 0),
            ]
        )
    out.append(
        md_table(
            [
                "Version",
                "All 242 verification rows passed",
                "Timed valid / 142",
                "Compile/LLVM failures",
                "Output mismatches",
                "Native exits/timeouts",
            ],
            validity_rows,
        )
    )
    out.append("")
    out.append(
        "v5, v6.0 and v6.1 pass all 242 rows. The older failures reproduce the "
        "known issues in the archive: v0 has one untimed crash, v1 has five "
        "LLVM/compile failures and two native exits, v2 has six output mismatches "
        "and two native exits, and v3/v4 each have two output mismatches and one "
        "native exit. Only two timed inputs lose one version: v2 fails the two "
        "timed `symbolic_calls` B03 inputs. Cross-version B03 calculations use "
        "the common 17-input set (9 programs); all other timed branches are "
        "complete. No invalid timing is included."
    )
    out.append("")
    out.append("### 2.2 Branch-level local-versus-OJ matrix")
    out.append("")
    out.append(
        "`speedup` is the geometric mean of `C-O0 median / version median` on "
        "the common valid set. OJ values are actual speedups recorded in the "
        "repository; a dash means no actual OJ score is present and none was "
        "invented. The B04 primary row is the frozen 27-input anchor with "
        "8:4:3 family weights; the legacy 34-input B04 proxy is shown separately."
        " Cell-level OJ provenance is retained in "
        "[known_oj_scores.json](benchmark_calibration/data/known_oj_scores.json)."
    )
    out.append("")
    detail_rows = []
    for group_name, label in [
        ("B01_equal_input", "B01 (5 inputs)"),
        ("B02_equal_input", "B02 (13 inputs)"),
        ("B03_equal_input", "B03 (17 common of 19)"),
        ("B04_frozen_8_4_3", "B04 frozen (27, 8:4:3)"),
        ("B04_legacy_equal_input", "B04 legacy (34)"),
        ("B05_equal_input", "B05 (5 inputs)"),
    ]:
        branch = group_name.split("_")[0]
        for version in VERSIONS:
            row = matrix[(group_name, version)]
            oj_value = oj[branch].get(version, "")
            detail_rows.append(
                [
                    label,
                    version,
                    row["n_inputs"],
                    n(row["geomean_us"], 1),
                    n(row["speedup_C"], 3),
                    n(row["speedup_v1"], 3),
                    f'{n(row["median_relative_iqr"], 3)} / {n(row["max_relative_iqr"], 3)}',
                    n(oj_value, 4) if oj_value != "" else "—",
                ]
            )
    out.append(
        md_table(
            [
                "Benchmark group",
                "Version",
                "n",
                "Geo mean µs",
                "Speedup vs C",
                "Speedup vs v1",
                "Median / max relative IQR",
                "Actual OJ speedup",
            ],
            detail_rows,
        )
    )
    out.append("")
    out.append(
        "The B04 comparison is the clearest calibration result. On the frozen "
        "27 inputs, the absolute local speedups for v1–v4 are 1.794, 1.616, "
        "1.604 and 1.518, versus actual OJ 1.8022, 1.5595, 1.5608 and 1.5601. "
        "The absolute errors are −0.4%, +3.6%, +2.8% and −2.7%, and every "
        "version pair agrees within the OJ 1% tie rule. Exact Spearman is "
        "0.40 on requested v1–v4 (0.70 if the extra v0 reference is included), "
        "because the three middle scores are tied within 1%. The legacy 34-input "
        "suite reverses v1 against v4 locally (1.516 versus 2.135) while OJ is "
        "1.8022 versus 1.5601; it must not be used as the B04 score."
    )
    out.append("")
    out.append(
        "The B01 and B03 proxy changes are much larger than OJ. v6.1/v6.0 on "
        "the local B01 proxy is +36.9%, while the reported v6.1 B01 OJ change "
        "(interpreted as v6.1 versus the prior official v5 score) is +0.0065%. "
        "v6.0/v5 on the local "
        "B03 proxy is +9.65% in this clean rerun (the earlier retained reports "
        "record 7.75–7.80%), while the reported v6.1 B03 OJ change carrying "
        "M3L is +0.027% under the same interpretation. The input-weighted B03 "
        "number is dominated by "
        "mechanism probes described in Section 5."
    )
    out.append("")
    out.append("### 2.3 Static code shape and optimization statistics")
    out.append("")
    out.append(
        "Static counts are summed over distinct programs in each standard "
        "proxy branch. They describe generated code shape, not dynamic "
        "execution frequency. `.text` bytes include the fixed runtime. "
        "`phi`/pointer-PHI, vector IR and annotated Spill/Reload counts give "
        "mechanism evidence that timing medians alone cannot provide."
    )
    out.append("")
    static_table = []
    for branch in BRANCHES:
        for version in REQUESTED:
            row = static[("standard", branch, version)]
            static_table.append(
                [
                    branch,
                    version,
                    row["programs"],
                    row["ir_instructions"],
                    row["basic_blocks"],
                    row["asm_instructions"],
                    row["text_bytes"],
                    row["ir_loads"],
                    row["ir_stores"],
                    row["ir_geps"],
                    row["ir_calls"],
                    row["ptr_phi"],
                    row["vector_ir"],
                    f'{row["asm_spills"]}/{row["asm_reloads"]}',
                ]
            )
    out.append(
        md_table(
            [
                "Branch",
                "Version",
                "Progs",
                "IR inst",
                "Blocks",
                "ASM inst",
                ".text B",
                "Loads",
                "Stores",
                "GEPs",
                "Calls",
                "ptr PHI",
                "Vector IR",
                "Spill/Reload",
            ],
            static_table,
        )
    )
    out.append("")
    out.append(
        "The two critical transitions are visible in these totals. v6.0→v6.1 "
        "adds 82 IR instructions, 18 blocks and 432 .text bytes across the "
        "four B01 programs while removing five static call instructions. v5→v6.0 "
        "removes 17 IR instructions, 8 loads, one store, four pointer PHIs and "
        "160 .text bytes across the ten B03 programs. The frozen B04 programs "
        "have byte-identical executables across v5, v6.0 and v6.1."
    )
    out.append("")
    out.append("### 2.4 Per-program median execution time")
    out.append("")
    out.append(
        "The table below reports `median(T_v1), …, median(T_v6.1)` in "
        "microseconds for each timed program; the median is over the per-input "
        "21-round medians. Full per-program geomean time, dispersion, IR/ASM "
        "counts and C-baseline columns are in "
        "[per_program_matrix.csv](benchmark_calibration/data/per_program_matrix.csv)."
    )
    out.append("")
    program_timing_rows = []
    timed_programs = sorted(
        {
            row["program"] for row in manifest
            if row["timed"]
        },
        key=lambda p: (
            next(row["branch"] for row in manifest if row["program"] == p and row["timed"]),
            next(row["suite"] for row in manifest if row["program"] == p and row["timed"]),
            p,
        ),
    )
    for program in timed_programs:
        meta_rows = [row for row in manifest if row["program"] == program and row["timed"]]
        branch = meta_rows[0]["branch"]
        suite = meta_rows[0]["suite"]
        cells = [program, branch, suite, len({row["id"] for row in meta_rows})]
        for version in REQUESTED:
            rec = per_program_by_key.get((program, version))
            cells.append(n(rec["median_us"], 1) if rec else "—")
        program_timing_rows.append(cells)
    out.append(
        md_table(
            ["Program", "Branch", "Suite", "Inputs"] + REQUESTED,
            program_timing_rows,
        )
    )
    out.append("")

    # Section 3.
    out.append("## 3. Per-program benchmark classification")
    out.append("")
    out.append(
        f"The repository contains {inventory['total_unique_programs']} unique SPL "
        f"sources after content-hash deduplication: "
        f"{inventory['canonical_benchmark_programs']} benchmark programs and "
        f"{inventory['extra_validation_programs']} extra validation/forensic "
        f"fixtures. The canonical benchmark set is 95 standard programs "
        f"(86 historic/example/regression programs contributing 76 timed inputs, "
        f"plus 9 frozen B04 programs contributing 27 timed inputs) plus the "
        f"13 new mechanism microbenchmarks. All 108 are classified in "
        f"Appendix A.1; the 36 extra correctness/forensic fixtures are classified "
        f"in [program_classification.csv](benchmark_calibration/data/program_classification.csv)."
    )
    out.append("")
    out.append(
        "The classification is structural and source-based: it records the "
        "optimization candidate patterns, CFG shape, memory access shape, call "
        "structure, loop shape, and exact input tuples. It does not assert that "
        "a historical compiler fired a pass; activation is measured separately "
        "from IR, assembly and timing."
    )
    out.append("")
    out.append("### 3.1 B01: call-shape concentration")
    out.append("")
    out.append(
        "The timed B01 set has only five inputs across four programs: "
        "`specialization_loop`, `multiblock_inline`, `call_chain_loop_example` "
        "and two inputs of `recursive_effect`. Each is a targeted call-shape "
        "probe. In the fresh v6.0→v6.1 run, `specialization_loop` contributes "
        "49.7% and `recursive_effect` 39.6% of the net log gain; the remaining "
        "two programs contribute 10.7%. The set has no large non-inlinable "
        "callee, no chain beyond the inliner depth, no recursive side-effect "
        "variant, and no cold/rare call path. It therefore measures whether a "
        "specific IPO transform fires, with little information about a hidden "
        "program whose hot path may have a different call distribution."
    )
    out.append("")
    out.append("### 3.2 B03: memory-shape concentration")
    out.append("")
    out.append(
        "The B03 timed set has 19 declared inputs across ten programs. Its "
        "programs cover same-iteration load forwarding (`raw`), write-after-read "
        "(`war`), write-after-write/DSE (`waw`), branch/join forwarding (`join`), "
        "call-parameter forwarding and overlap (`same`, `distinct`, `overlap`), "
        "multiple streams (`streams`), scope allocation (`allocation`) and "
        "interprocedural effects (`symbolic_calls`). This is a useful mechanism "
        "matrix, but it is not a random sample of a hidden memory workload. "
        "In v5→v6.0, `raw`, `war`, and `waw` account for 97.6% of the net local "
        "log gain; all six inputs of those three programs change, while most of "
        "the other programs are byte-identical. Two timed `symbolic_calls` "
        "inputs fail under v2, so the common 17-input cross-version comparison "
        "drops that program entirely."
    )
    out.append("")
    out.append("### 3.3 Other branches and input-scale issues")
    out.append("")
    out.append(
        "B02 has 13 inputs across eight scalar-loop programs. v2 is locally "
        "+15.0% faster than v1, while recorded OJ is 1.8582 versus 1.8701 "
        "(−0.64%, inside the OJ 1% tie band). B04's legacy 34-input proxy "
        "reverses the historical v1/v4 order and is therefore rejected; only "
        "the frozen 27-input, 8:4:3 anchor is retained. B05 has five inputs "
        "across three programs, all with stable or unchanged binaries between "
        "v6.0 and v6.1, while the reported OJ B05 change is −1.11%. The "
        "per-program source classification and exact stdin tuples show which "
        "loop trip counts and input sizes are actually represented."
    )
    out.append("")
    out.append(
        "Input-count weighting is a second representativeness problem. The "
        "standard suite has 5 B01 inputs, 13 B02, 17 common B03, 27 frozen "
        "B04 and 5 B05. Averaging inputs equally lets B04 (27) and B03 (17) "
        "dominate a five-branch total even though the course specifies five "
        "equal hidden benchmarks, each worth 10 points. The previous v5 "
        "weights (0.20/0.15/0.20/0.35/0.10) were local heuristics rather than "
        "course weights; the official rule is 20% per benchmark."
    )
    out.append("")

    # Section 4.
    out.append("## 4. Local–OJ correlation")
    out.append("")
    out.append(
        "The correlation table uses only scores actually recorded in repository "
        "evidence. Missing cells are intentionally blank. Correlation estimates "
        "with two or three versions are descriptive and have wide uncertainty; "
        "they are not significance tests. Relative error compares "
        "`local_v/local_ref` with `OJ_v/OJ_ref`, using v1 as reference except "
        "for B04 (v4 reference)."
    )
    out.append("")
    correlation_table = []
    for branch in BRANCHES:
        metrics = (
            ("recalibrated_v1_v4", "recalibrated")
            if branch == "B04"
            else ("original", "representative", "recalibrated")
        )
        for metric in metrics:
            row = corr_by[(branch, metric)]
            metric_label = (
                "frozen v1–v4"
                if metric == "recalibrated_v1_v4"
                else "frozen v0–v4"
                if branch == "B04"
                else metric
            )
            tol = row["tolerance_agreement"]
            tol_concordant = int(row["tolerance_concordant"])
            tol_discordant = int(row["tolerance_discordant"])
            tol_display = (
                f"{float(tol):.3f} ({tol_concordant}/{tol_concordant + tol_discordant})"
                if tol not in ("", "nan")
                else f'— ({row["tolerance_ties"]} ties)'
            )
            correlation_table.append(
                [
                    branch,
                    metric_label,
                    row["n_versions"],
                    n(row["spearman_rho"], 3) if row["spearman_rho"] else "—",
                    f'{row["exact_concordant"]}/{row["pairwise_pairs"]}',
                    tol_display,
                    pct(row["relative_mape_pct"], 1),
                    pct(row["absolute_mape_pct"], 1),
                ]
            )
    out.append(
        md_table(
            [
                "Branch",
                "Metric",
                "OJ n",
                "Spearman ρ",
                "Exact pair agreement",
                "1% tie-adjusted agreement",
                "Relative MAPE vs reference",
                "Absolute C-baseline MAPE",
            ],
            correlation_table,
        )
    )
    out.append("")
    out.append(
        "Measured facts from this table: B04's frozen anchor has Spearman "
        "0.40 for requested v1–v4 and 0.70 when v0 is added, but 1.00 "
        "tie-adjusted pair agreement in both cases; absolute errors are "
        "within 3.6% for v1–v4, and the extra v0 reference is the 10.4% "
        "outlier. B03's original equal-input proxy has "
        "−0.05 Spearman and 0.67 tie-adjusted agreement; replacing synthetic "
        "memory probes with the representative combined set raises Spearman "
        "to 0.67 and tie-adjusted agreement to 1.00. B01 has 0.50 exact "
        "Spearman but 1.00 tie-adjusted agreement because v2 and v4 differ by "
        "less than 1% locally and are within the OJ tie band. B05's recorded "
        "v1/v2 OJ scores are 2.0909 and 2.0876 (a 0.16% OJ decline inside the "
        "tie band), while local v2/v1 is +1.3%. B02 and B05 each have only one "
        "non-baseline OJ observation; their negative two-point correlations "
        "are not evidence of a usable predictive law."
    )
    out.append("")
    missing_text = "; ".join(
        f"{branch}: {', '.join(version for version in REQUESTED if version not in oj[branch])}"
        for branch in BRANCHES
    )
    out.append(
        f"Recorded OJ coverage is {len(oj_payload['scores'])} of 36 covered "
        f"branch/version slots (the 35 requested v1–v6.1 cells plus v0 B04). "
        f"Missing requested cells are {missing_text}. The v6.1 user-reported "
        f"changes are recorded under the explicit interpretation that they "
        f"compare with the prior official v5 score, because the retained "
        f"reports say v6.0 was a local candidate and was not submitted. No "
        f"absolute v6.0/v6.1 OJ speedup is inferred."
    )
    out.append("")
    out.append("### 4.1 v6.1 reported changes against local proxies")
    out.append("")
    v61_table = []
    for branch in BRANCHES:
        for metric in ("original", "recalibrated"):
            row = v61_by[(branch, metric)]
            reported = row["reported_oj_v6_1_vs_v5_pct"]
            v61_table.append(
                [
                    branch,
                    metric,
                    pct_change(row["local_v6_1_vs_v5_pct"], 3),
                    pct_change(row["local_v6_1_vs_v6_0_pct"], 3),
                    pct_change(reported, 4) if reported != "" else "—",
                    row["reported_note"],
                ]
            )
    out.append(
        md_table(
            [
                "Branch",
                "Local metric",
                "Local v6.1 vs v5",
                "Local v6.1 vs v6.0",
                "Reported OJ v6.1 vs v5",
                "Reported comparison",
            ],
            v61_table,
        )
    )
    out.append("")
    out.append(
        "The B01 IPO local change is +36.9% for v6.1/v6.0, matching the "
        "reported 35–39% local observation, while the reported OJ improvement "
        "is only +0.0065%. The B03 M3L local change is +9.65% in this rerun "
        "(+7.75–7.80% in the earlier retained runs), while the reported OJ "
        "change is +0.027%. B04 is stable at the frozen anchor locally and "
        "consistent with OJ; B05 is exactly unchanged locally while reported "
        "OJ is −1.11%."
    )
    out.append("")
    out.append("### 4.2 Per-program contribution and the two observed failures")
    out.append("")
    out.append(
        "The contribution table reports each input's share of the net "
        "log-geometric-mean gain. A positive input contribution is "
        "`weight * log(T_base/T_new)`; shares approach 100% when a small group "
        "of programs dominates."
    )
    out.append("")
    transition_rows = []
    for transition in (
        "v1_to_v2", "v2_to_v3", "v3_to_v4", "v4_to_v5", "v5_to_v6.0", "v6.0_to_v6.1"
    ):
        row = [transition.replace("_to_", " → ")]
        for branch in BRANCHES:
            matching = [
                item for item in contributions
                if item["transition"] == transition and item["branch"] == branch
            ]
            row.append(n(matching[0]["aggregate_geomean_speedup"], 3) if matching else "—")
        transition_rows.append(row)
    out.append(
        md_table(
            ["Transition", "B01", "B02", "B03", "B04 frozen", "B05"],
            transition_rows,
        )
    )
    out.append("")
    b01_contrib = [
        row for row in contributions
        if row["transition"] == "v6.0_to_v6.1" and row["branch"] == "B01"
    ]
    b03_contrib = [
        row for row in contributions
        if row["transition"] == "v5_to_v6.0" and row["branch"] == "B03"
        and float(row["log_contribution_to_geomean"]) != 0.0
    ]
    focus_rows = []
    for title, rows in (
        ("B01 v6.0→v6.1", b01_contrib),
        ("B03 v5→v6.0", b03_contrib),
    ):
        for row in rows:
            focus_rows.append(
                [
                    title,
                    row["program"],
                    row["id"],
                    n(row["input_speedup"], 3),
                    n(row["log_contribution_to_geomean"], 5),
                    pct(float(row["share_of_net_log_gain"]) * 100.0, 1),
                ]
            )
    out.append(
        md_table(
            ["Transition", "Program", "Input", "Input speedup", "Log contribution", "Share of net gain"],
            focus_rows,
        )
    )
    out.append("")
    out.append(
        "**Measured fact — B01.** Of the 36.9% v6.0→v6.1 local aggregate gain, "
        "49.7% of the net log gain comes from `specialization_loop` and 39.6% "
        "from the two `recursive_effect` inputs. These two programs account for "
        "89.3%; `call_chain_loop_example` and `multiblock_inline` supply the "
        "remaining 10.7%. The B01 result is therefore a direct consequence of "
        "the four deliberately inlinable call shapes in the proxy."
    )
    out.append("")
    out.append(
        "**Measured fact — B03.** Of the 9.65% v5→v6.0 local aggregate gain, "
        "`raw`, `war` and `waw` account for 97.6% of the net log gain. Their "
        "inputs are the ones where M2 exact store-to-load forwarding removes a "
        "redundant i32 load and M3L removes a dead overwritten store. "
        "`allocation` contributes 2.4%; the remaining five programs in the "
        "common set contribute zero in this run. The two `symbolic_calls` "
        "inputs are not in the common comparison because v2 outputs are wrong."
    )
    out.append("")
    out.append(
        "**Working explanation (hypothesis).** The hidden benchmarks are "
        "single programs with ten inputs, where only the final input is timed. "
        "Their hot paths need not contain the exact small inlinable leaves, "
        "constant arguments, recursive wrappers, or exact repeated i32 "
        "store/load shapes selected by the local probes. Even when one of "
        "those shapes occurs, its dynamic cost can be small relative to "
        "arithmetic, memory latency, startup, or code-size effects. The B05 "
        "local binaries are byte-identical between v6.0 and v6.1 while OJ "
        "reports −1.11%, so a hidden call/loop shape or roughly 1% OJ "
        "measurement noise is required to explain that difference; the local "
        "benchmark alone cannot distinguish them."
    )
    out.append("")
    out.append(
        "A second measured clue is B02: v1 and v4 historical OJ scores are "
        "similar in the reports, while v2 is locally 15.0% faster than v1 and "
        "OJ v2 is slightly lower than v1 (1.8582 versus 1.8701, both within "
        "the 1% tie rule). This shows that a local proxy can move substantially "
        "while the hidden program remains inside the OJ tie band. It also "
        "means the flat local B05 result is more plausible than treating a "
        "small OJ movement as a deterministic compiler effect."
    )
    out.append("")

    # Section 5.
    out.append("## 5. Identified benchmark representativeness problems")
    out.append("")
    problems = [
        [
            "B01",
            "Only five timed inputs across four call-focused programs. All are designed to expose an inliner/specializer path; there is no non-inlinable large callee, deep chain, side-effecting recursion, or cold call. 89.3% of the v6.0→v6.1 local gain comes from two programs.",
            "Use B01 as mechanism evidence only; add balanced non-inlinable and deep-call controls, and do not tune their weights against one OJ report.",
        ],
        [
            "B03",
            "Nineteen selected inputs across ten programs are dominated by targeted raw/war/waw, join and alias probes. `raw`+`war`+`waw` contribute 97.6% of the M3L local gain; v2 fails both timed symbolic_calls inputs; the original common-set rank correlation is −0.05.",
            "Separate micro mechanism probes from representative combined programs; use equal program weights and exclude failed versions from common comparisons.",
        ],
        [
            "B04",
            "The legacy 34-input proxy reverses v1/v4 (1.516 vs 2.135 locally while OJ is 1.8022 vs 1.5601). The frozen 27-input 8:4:3 anchor reproduces v1–v4 absolute OJ within 3.6%.",
            "Keep the frozen anchor fixed; do not mix in synthetic microbenchmarks or the legacy suite for B04 ranking.",
        ],
        [
            "B02",
            "The 13-input set mixes scalar-loop mechanisms with very different weights. Local v2 is +15.0% over v1; recorded OJ v2 is −0.64% (inside tie). Only two actual OJ versions are recorded.",
            "Represent scalar patterns with equal program weights, and collect more historical OJ observations before fitting a scale.",
        ],
        [
            "B05",
            "Five inputs across three programs emphasize constant exponentiation and signed arithmetic. v6.0/v6.1 outputs are identical in the local suite; reported OJ regresses 1.11%.",
            "Keep the local result stable, treat small OJ deltas as unresolved, and add hidden-like call/loop composition controls.",
        ],
        [
            "Global",
            "Input-count weighting differs from the official equal five-benchmark scoring; there are many more B04 and B03 inputs than B01/B05 inputs. Missing OJ cells are common, so global scale fitting has high variance.",
            "Use 20% branch weights, equal program weights within each representative branch, and report missing cells explicitly.",
        ],
    ]
    out.append(md_table(["Area", "Measured representativeness problem", "Calibration implication"], problems))
    out.append("")

    # Section 6.
    out.append("## 6. Recalibrated three-layer benchmark")
    out.append("")
    out.append(
        "The recalibrated suite keeps all existing benchmarks and adds one "
        "mechanism microbenchmark per optimization shape. It uses three "
        "layers and no fitted per-program OJ weights."
    )
    out.append("")
    out.append("### 6.1 Layer 1 — mechanism microbenchmarks")
    out.append("")
    micro_rows = []
    micro_programs = [
        "ipo_callchain",
        "ipo_multiblock",
        "ipo_specialization",
        "scalar_counted",
        "memory_alias",
        "memory_dse",
        "memory_forward",
        "memory_join",
        "loop_affine",
        "loop_matrix",
        "loop_offset",
        "scalar_arithmetic",
        "scalar_power",
    ]
    for program in micro_programs:
        meta = [x for x in manifest if x["program"] == program]
        if not meta:
            continue
        class_row = next(x for x in classifications if x["program"] == program)
        branch = meta[0]["branch"]
        micro_rows.append(
            [
                program,
                branch,
                len(meta),
                class_row["optimization_patterns"],
                "3 sizes; equal program weight",
            ]
        )
    out.append(
        md_table(
            ["Microbenchmark", "Branch", "Inputs", "Mechanism", "Weighting"],
            micro_rows,
        )
    )
    out.append("")
    out.append(
        "These 13 programs provide 39 timed inputs. They are deliberately "
        "small and separable: a mechanism that does not fire has a clear "
        "baseline, and a regression in a mechanism can be localized from IR "
        "and assembly before looking at an aggregate. Their branch assignment "
        "is equal-program within each branch; no microbenchmark is used for "
        "the B04 absolute score."
    )
    out.append("")
    out.append("### 6.2 Layer 2 — representative combined-behavior programs")
    out.append("")
    rep_rows = []
    for branch in BRANCHES:
        programs = recommended["layers"]["representative"]["programs"][branch]
        group_name = f"representative_{branch}"
        n_inputs = next(
            int(row["n_inputs"])
            for row in matrix_rows
            if row["group"] == group_name and row["version"] == "v1"
        )
        rep_rows.append(
            [
                branch,
                ", ".join(programs),
                n_inputs,
                "equal program; equal input within program"
                if branch != "B04"
                else "frozen 8:4:3 family weights",
            ]
        )
    out.append(
        md_table(
            ["Branch", "Representative programs", "Inputs", "Within-branch weights"],
            rep_rows,
        )
    )
    out.append("")
    out.append(
        "B04 is deliberately left at the already-frozen 27-input anchor. "
        "For B01/B02/B03/B05, program-level equal weighting prevents a program "
        "with many duplicated inputs from dominating a branch. The selection "
        "was structural, not fitted to the small set of available OJ values."
    )
    out.append("")
    out.append("### 6.3 Layer 3 — OJ-calibrated aggregate")
    out.append("")
    out.append(
        "The official course rule gives each of the five hidden benchmarks "
        "equal maximum weight (10 points each), so the aggregate uses 20% per "
        "branch. Within each branch: representative weight is 95% and micro "
        "weight is 5%, with a geometric combination. B04 uses 100% frozen "
        "representative anchor and 0% micro weight. The 5% cap is a prior, "
        "not an optimized weight: the sensitivity table in Section 8 shows "
        "that 10% or more of the synthetic B03 micro layer reverses its "
        "historical ordering, while 5% preserves it."
    )
    out.append("")
    out.append(
        "This is an **ordering-calibrated** aggregate. A regularized global "
        "log-scale exponent (`γ`) was also analyzed as a way to predict "
        "absolute OJ magnitudes, but leave-one-version-out errors remain "
        "large (about 12–14 percentage points) and the sparse B01/B02/B05 "
        "series cannot identify branch-specific scales. We therefore retain "
        "the raw local speedup, the OJ-anchored relative index, and the "
        "validated B04 absolute anchor, and we label exploratory scale "
        "predictions as such in the data files."
    )
    out.append("")
    out.append("### 6.4 Conservative regularization and proposed changes")
    out.append("")
    out.append(
        "1. Keep 20% equal branch weights from the course rule.  \n"
        "2. Keep the frozen B04 27-input 8:4:3 anchor unchanged; it has the "
        "only validated absolute scale.  \n"
        "3. Use equal program weights in the representative layer and equal "
        "input weights within a program.  \n"
        "4. Cap isolated microbenchmarks at 5% of the non-B04 branch score; "
        "use them first as mechanism diagnostics and regression gates.  \n"
        "5. Do not fit branch-specific local-to-OJ multipliers from the "
        "current 2–5 observations. Collect additional independent OJ versions "
        "before estimating them.  \n"
        "6. Add future B01 controls that cover large non-inlinable callees, "
        "chains longer than depth two, side-effecting recursion and cold "
        "calls; retain equal program weights rather than selecting weights to "
        "match the single v6.1 OJ change."
    )
    out.append("")

    # Section 7.
    out.append("## 7. Original versus recalibrated results")
    out.append("")
    out.append(
        "The original aggregate here is the v6 convention: equal input weight "
        "inside B01/B02/B03/B05, the frozen B04 anchor, and equal 20% branch "
        "weights. The legacy v5 aggregate uses the old 0.20/0.15/0.20/0.35/0.10 "
        "weights and the legacy 34-input B04 proxy; it is shown only to make "
        "the weighting change explicit. The recalibrated aggregate uses 20% "
        "branches, 95% representative / 5% micro for non-B04, and the frozen "
        "B04 anchor."
    )
    out.append("")
    original_recal_table = []
    for version in VERSIONS:
        recal_row = recal_by[(version, "B01")]
        original_recal_table.append(
            [
                version,
                n(recal_row["original_aggregate_speedup_C"], 4),
                n(recal_row["legacy_v5_weighted_aggregate_speedup_C"], 4),
                n(recal_row["recalibrated_aggregate_speedup_C"], 4),
            ]
        )
    out.append(
        md_table(
            [
                "Version",
                "Original v6 aggregate (vs C)",
                "Legacy v5 weighted aggregate (vs C)",
                "Recalibrated aggregate (vs C)",
            ],
            original_recal_table,
        )
    )
    out.append("")
    branch_recal_table = []
    for branch in BRANCHES:
        for version in VERSIONS:
            row = recal_by[(version, branch)]
            branch_recal_table.append(
                [
                    branch,
                    version,
                    n(row["original_local_speedup_C"], 4),
                    n(row["recalibrated_local_speedup_C"], 4),
                    n(row["recalibrated_relative_index_vs_v1"], 4),
                ]
            )
    out.append(
        md_table(
            [
                "Branch",
                "Version",
                "Original local speedup C",
                "Recalibrated local speedup C",
                "Recalibrated relative index vs v1",
            ],
            branch_recal_table,
        )
    )
    out.append("")
    b03_original_gain = float(
        v61_by[("B03", "original")]["local_v6_1_vs_v5_pct"]
    )
    b03_recal_gain = float(
        v61_by[("B03", "recalibrated")]["local_v6_1_vs_v5_pct"]
    )
    b03_rep_gain = (
        float(matrix[("representative_B03", "v6.0")]["speedup_C"])
        / float(matrix[("representative_B03", "v5")]["speedup_C"])
        - 1.0
    ) * 100.0
    b03_micro_gain = (
        float(matrix[("micro_B03", "v6.0")]["speedup_C"])
        / float(matrix[("micro_B03", "v5")]["speedup_C"])
        - 1.0
    ) * 100.0
    b01_ipo_gain = float(
        v61_by[("B01", "recalibrated")]["local_v6_1_vs_v6_0_pct"]
    )
    out.append(
        f"The recalibrated suite changes the B03 conclusion materially: the "
        f"original v5→v6.0 local gain of {b03_original_gain:+.2f}% becomes "
        f"{b03_recal_gain:+.2f}% at the combined representative/micro score "
        f"(the fresh representative layer is {b03_rep_gain:+.2f}% over v5 and "
        f"the micro layer is {b03_micro_gain:+.2f}%). The reported OJ change "
        f"is +0.027%, so the recalibrated proxy is much closer in sign and "
        f"magnitude, while the original gain was driven by raw/war/waw. B04 "
        f"remains unchanged at the frozen anchor. B01 remains overconfident "
        f"in magnitude ({b01_ipo_gain:+.2f}% locally for v6.1/v6.0 versus "
        f"+0.0065% OJ), which is reported rather than hidden by a weight fit. "
        f"B05 remains locally unchanged and cannot explain the reported "
        f"−1.11% OJ change."
    )
    out.append("")

    # Section 8.
    out.append("## 8. Cross-validation results")
    out.append("")
    out.append(
        "Leave-one-version-out (LOVO) validation held out all recorded OJ "
        "observations for one non-baseline version at a time, fitted one "
        "regularized global damping exponent (`ridge = 0.25`, shrunk toward "
        "1) on the remaining versions, and predicted the held-out relative "
        "change against v1. Each branch received equal total weight in the "
        "fit. Only one global parameter was learned; no per-program weights "
        "or per-branch multipliers were learned from the small historical "
        "sample."
    )
    out.append("")
    cv_table = []
    for row in cv_summary:
        cv_table.append(
            [
                row["metric"],
                row["n_predictions"],
                pct(row["mae_percentage_points"], 2).replace("%", " pp"),
                pct(row["bias_percentage_points"], 2).replace("%", " pp"),
                pct(row["max_abs_error_percentage_points"], 2).replace("%", " pp"),
                pct(row["rmse_percentage_points"], 2).replace("%", " pp"),
            ]
        )
    out.append(
        md_table(
            [
                "Metric",
                "Held-out predictions",
                "LOVO MAE",
                "LOVO bias",
                "Max abs error",
                "LOVO RMSE",
            ],
            cv_table,
        )
    )
    out.append("")
    sensitivity_table = []
    for row in sensitivity:
        sensitivity_table.append(
            [
                n(row["micro_layer_weight"], 2),
                n(row["global_gamma"], 3),
                pct(row["lovo_mae_percentage_points"], 2).replace("%", " pp"),
                pct(row["lovo_bias_percentage_points"], 2).replace("%", " pp"),
                n(row["rho_B01"], 2) if row["rho_B01"] else "—",
                n(row["rho_B02"], 2) if row["rho_B02"] else "—",
                n(row["rho_B03"], 2) if row["rho_B03"] else "—",
                n(row["rho_B04"], 2) if row["rho_B04"] else "—",
                n(row["rho_B05"], 2) if row["rho_B05"] else "—",
            ]
        )
    out.append(
        md_table(
            [
                "Micro weight",
                "Global γ",
                "LOVO MAE",
                "LOVO bias",
                "ρ B01",
                "ρ B02",
                "ρ B03",
                "ρ B04 (v0–v4)",
                "ρ B05",
            ],
            sensitivity_table,
        )
    )
    out.append("")
    out.append(
        "The 12 held-out predictions include the extra v0 B04 reference; the "
        "remaining 11 are the available requested-version cells. "
        "Cross-validation exposes the limit of the available history: "
        "LOVO scale error remains about 12–14 percentage points regardless "
        "of the weighting candidate. The direct ordering checks are more "
        "informative: B03's representative/recalibrated score raises "
        "Spearman ρ from −0.05 to 0.67 and tie-adjusted agreement from 0.67 "
        "to 1.00; B04's frozen anchor stays at ρ 0.40 for v1–v4 (0.70 with "
        "v0), with 1.00 tie-adjusted agreement and absolute errors ≤3.6% "
        "for v1–v4; B01 stays at ρ 0.50 (1.00 "
        "tie-adjusted). B02 and B05 have only two recorded versions, so "
        "LOVO cannot establish a reliable correlation."
    )
    out.append("")
    out.append(
        "For B04, the retained repository evidence independently includes "
        "leave-one-program-out checks on the frozen proxy: R1/R4 relative "
        "speedup ranges remain approximately 1.16–1.19 across omitted programs "
        "and the absolute C-baseline match remains within 4.1% for v1–v4. "
        "The fresh uniform run reproduces the same conclusion (absolute "
        "errors ≤3.6% for v1–v4)."
    )
    out.append("")

    # Section 9.
    out.append("## 9. Recommended benchmark suite for future v6.x development")
    out.append("")
    out.append(
        "Use the following order for every compiler change; this keeps "
        "mechanism diagnosis, representative behavior and OJ calibration "
        "separate."
    )
    out.append("")
    out.append(
        "1. **Mechanism micro layer (diagnostic gate).** Run the 13 "
        "microbenchmarks at their three sizes. Require exact output and the "
        "LLVM verifier; flag any mechanism whose large-size median regresses "
        "more than 5% relative to the previous version. Do not promote a "
        "mechanism solely because its microbenchmark improves.  \n"
        "2. **Representative layer (primary within-branch ranking).** Use "
        "equal program weights over the combined-behavior programs, the "
        "frozen B04 27-input 8:4:3 anchor, and exact C `-O0` comparison in "
        "the same timing session. Check that non-affected branches remain "
        "within noise before interpreting small differences.  \n"
        "3. **OJ-aligned aggregate (submission decision).** Use 20% per "
        "branch, 95% representative / 5% micro for B01/B02/B03/B05, and "
        "100% frozen anchor for B04. Report the original local score, "
        "recalibrated score, C-baseline speedup and dispersion side by side. "
        "Keep missing OJ cells missing.  \n"
        "4. **Calibration data discipline.** Do not fit per-program weights "
        "or branch-specific absolute multipliers from the 2–5 current OJ "
        "points. Collect new independent OJ submissions and only then "
        "re-estimate a shrinkage model. Use leave-one-version-out and "
        "leave-one-program-out before accepting any new weight.  \n"
        "5. **Required negative controls.** Add B01 programs with a large "
        "non-inlinable callee, a chain deeper than the inliner limit, a "
        "side-effecting recursive function and a cold call path. Add B03 "
        "programs with control-flow merges, unknown aliases, partial overlap "
        "and read-only calls. Do not tune their weights to the single v6.1 "
        "observation.  \n"
        "6. **Measurement hygiene.** Pin one CPU, interleave all versions plus "
        "the independent C baseline, warm up once, use at least 21 rounds, "
        "retain all raw rounds, and run the timing session while no other "
        "calibration job is active."
    )
    out.append("")
    out.append(
        "The executable specification is "
        "[recommended_suite.json](benchmark_calibration/data/recommended_suite.json). "
        "The recalibrated suite is intentionally conservative: it changes "
        "test aggregation and selection only, and leaves every historical "
        "archive and existing test intact."
    )
    out.append("")
    out.append("## Reproduction and retained artifacts")
    out.append("")
    out.append(
        "From the repository root, in this order:"
    )
    out.append("")
    out.append("```bash")
    out.append("python3 -B benchmark_calibration/scripts/freeze_versions.py")
    out.append("python3 -B benchmark_calibration/scripts/run_benchmark.py --stage build")
    out.append("python3 -B benchmark_calibration/scripts/run_benchmark.py --stage verify")
    out.append("python3 -B benchmark_calibration/scripts/time_with_c_baseline.py")
    out.append("python3 -B benchmark_calibration/scripts/analyze_calibration.py")
    out.append("python3 -B benchmark_calibration/scripts/classify_benchmarks.py")
    out.append("python3 -B benchmark_calibration/scripts/generate_report.py")
    out.append("python3 -B benchmark_calibration/scripts/validate_outputs.py")
    out.append("```")
    out.append("")
    out.append(
        "The first preliminary timing sessions ran while other commands "
        "shared the host and showed roughly doubled CPU times and high "
        "dispersion. They are preserved with `_contended` names for audit "
        "and are excluded from every calculation in this report. The clean "
        "session is `raw_timing_with_c.csv.gz`; it has exact 21 observations "
        "for every valid version/input, one C baseline per input, and no "
        "concurrent calibration workload."
    )
    out.append("")
    artifact_rows = [
        ["Version identities", "[version_identity_table.json](benchmark_calibration/data/version_identity_table.json)", "Archive hashes, git/source anchors, package-member differences."],
        ["Package members", "[version_members.csv](benchmark_calibration/data/version_members.csv)", "SHA-256 of every archive member."],
        ["Environment", "[environment.json](benchmark_calibration/data/environment.json)", "Toolchain, CPU, flags, timing method."],
        ["Verification", "[verification.csv.gz](benchmark_calibration/data/verification.csv.gz)", "All compile/output checks, including known historical failures."],
        ["Raw clean timing", "[raw_timing_with_c.csv.gz](benchmark_calibration/data/raw_timing_with_c.csv.gz)", "26,796 interleaved observations, including C -O0."],
        ["Recorded OJ cells", "[known_oj_scores.json](benchmark_calibration/data/known_oj_scores.json)", "Actual OJ speedups, source paths, and user-reported v6.1 changes; missing cells remain absent."],
        ["Per-input timing", "[per_input_timing_with_c.csv](benchmark_calibration/data/per_input_timing_with_c.csv)", "Medians, quartiles, min/max, CV and wall time."],
        ["Per-program matrix", "[per_program_matrix.csv](benchmark_calibration/data/per_program_matrix.csv)", "Per-program medians, geomeans, dispersion, IR/ASM counts."],
        ["Static branch matrix", "[static_branch_matrix.csv](benchmark_calibration/data/static_branch_matrix.csv)", "Branch/version code-shape totals."],
        ["Program classification", "[program_classification.csv](benchmark_calibration/data/program_classification.csv)", "All 144 unique SPL sources, including 36 validation fixtures."],
        ["Correlation statistics", "[correlation_stats.csv](benchmark_calibration/data/correlation_stats.csv)", "Spearman, pairwise agreement and errors for all branches."],
        ["Contribution analysis", "[per_program_contributions.csv](benchmark_calibration/data/per_program_contributions.csv)", "Per-input contribution for every transition."],
        ["Recalibrated results", "[recalibrated_results.csv](benchmark_calibration/data/recalibrated_results.csv)", "Original and recalibrated branch/aggregate results."],
        ["Cross-validation", "[cross_validation_summary.csv](benchmark_calibration/data/cross_validation_summary.csv)", "LOVO magnitude validation and sensitivity."],
        ["Recommended suite", "[recommended_suite.json](benchmark_calibration/data/recommended_suite.json)", "Machine-readable layers, weights and development gates."],
        ["Preliminary contended runs", "[raw_timing_contended_versions_only.csv.gz](benchmark_calibration/data/raw_timing_contended_versions_only.csv.gz) and [raw_timing_contended_with_c.csv.gz](benchmark_calibration/data/raw_timing_contended_with_c.csv.gz)", "Preserved but excluded due concurrent host load."],
    ]
    out.append(md_table(["Evidence", "Path", "Contents"], artifact_rows))
    out.append("")

    # Appendix A: complete classification.
    out.append("## Appendix A. Complete per-program classification")
    out.append("")
    out.append(
        "A.1 lists the 108 canonical benchmark programs (95 standard, including "
        "the 9 frozen B04 programs, plus 13 new microbenchmarks). The exact "
        "input tuples are shown in full in the CSV; the report gives up to "
        "three tuples per program for readability. The input tuples are "
        "positional integers; the `Scale` column is their largest absolute "
        "value. The CFG and loop columns identify what controls trip count "
        "(for example `rounds`/`n` in the standard generators and the first "
        "integer in each new microbenchmark)."
    )
    out.append("")
    class_rows = []
    canonical = [
        row for row in classifications
        if row["suite_role"] != "validation/forensic fixture"
    ]
    for row in sorted(
        canonical,
        key=lambda x: (x["branch"], x["suite_role"], x["program"]),
    ):
        inputs = row["input_parameters"]
        parts = [
            part.strip()
            for part in inputs.split(";")
            if part.strip() and part.strip() != "..."
        ]
        short_inputs = "; ".join(parts[:3])
        if int(row["n_inputs"]) > 3:
            short_inputs += f"; ... ({row['n_inputs']} total)"
        class_rows.append(
            [
                row["program"],
                row["branch"],
                row["suite_role"].replace("timed/proxy benchmark", "benchmark")
                .replace("repository example/regression", "example/regression"),
                row["n_inputs"],
                short_inputs or "—",
                row["largest_numeric_parameter"],
                row["optimization_patterns"],
                row["cfg_structure"],
                row["memory_patterns"],
                row["call_structure"],
                row["loop_structure"],
            ]
        )
    out.append(
        md_table(
            [
                "Program",
                "Branch",
                "Role",
                "Unique inputs",
                "Input tuples (sample)",
                "Scale",
                "Optimization patterns",
                "CFG",
                "Memory",
                "Calls",
                "Loops",
            ],
            class_rows,
        )
    )
    out.append("")
    out.append(
        "A.2 lists the 36 additional unique validation/forensic fixtures. They "
        "are included in the inventory to satisfy the requirement to inspect "
        "all local SPL sources, but they are not used as performance scores."
    )
    out.append("")
    extra_rows = [
        [
            row["program"],
            row["branch"],
            row["paths"].split("|")[0] if row.get("paths") else "",
            row["cfg_structure"],
            row["memory_patterns"],
            row["call_structure"],
        ]
        for row in sorted(
            classifications,
            key=lambda x: x["program"],
        )
        if row["suite_role"] == "validation/forensic fixture"
    ]
    out.append(
        md_table(
            ["Fixture", "Group", "Primary path", "CFG", "Memory", "Calls"],
            extra_rows,
        )
    )
    out.append("")
    out.append(
        "All numeric tables above are generated from the retained CSV/JSON "
        "artifacts; the raw timing file is the sole source for medians and "
        "dispersion, and the package hashes are recomputed from disk by the "
        "freeze script."
    )
    out.append("")
    OUT.write_text("\n".join(out))
    print(f"wrote {OUT} ({OUT.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
