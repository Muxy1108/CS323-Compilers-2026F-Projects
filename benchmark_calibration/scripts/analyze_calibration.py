#!/usr/bin/env python3
"""Analyze the frozen historical run, correlation, and recalibrated benchmark."""

from __future__ import annotations

import collections
import csv
import gzip
import json
import math
import statistics
from pathlib import Path
from typing import Any, Callable, Iterable


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "benchmark_calibration/data"
RESEARCH = ROOT / "benchmark_calibration/research"

VERSIONS = ["v0", "v1", "v2", "v3", "v4", "v5", "v6.0", "v6.1"]
CORE = ["v1", "v2", "v3", "v4", "v5", "v6.0", "v6.1"]
BRANCHES = ["B01", "B02", "B03", "B04", "B05"]

REPRESENTATIVE = {
    "B01": [
        "call_chain_loop_example",
        "multiblock_inline",
        "recursive_effect",
        "specialization_loop",
    ],
    "B02": [
        "counted",
        "dynamic_scalar",
        "loop_address",
        "loop_fusion_perf",
        "reverse",
        "stride",
    ],
    "B03": [
        "allocation",
        "join",
        "overlap",
        "same",
        "streams",
    ],
    "B04": [],  # Uses the already-calibrated frozen 27-input B04 anchor.
    "B05": ["power", "sample", "signed_arithmetic"],
}

MICRO_BRANCH = {
    "ipo_specialization": "B01",
    "ipo_multiblock": "B01",
    "ipo_callchain": "B01",
    "scalar_counted": "B02",
    "memory_forward": "B03",
    "memory_join": "B03",
    "memory_dse": "B03",
    "memory_alias": "B03",
    "loop_affine": "B04",
    "loop_offset": "B04",
    "loop_matrix": "B04",
    "scalar_power": "B05",
    "scalar_arithmetic": "B05",
}

# The micro layer is deliberately capped at 5 percent of the calibrated
# per-branch score. Synthetic isolated mechanisms must not dominate a hidden
# benchmark distribution represented by the combined-behavior layer.
MICRO_LAYER_WEIGHT = 0.05
MICRO_LAYER_WEIGHT_BY_BRANCH = {
    "B01": MICRO_LAYER_WEIGHT,
    "B02": MICRO_LAYER_WEIGHT,
    "B03": MICRO_LAYER_WEIGHT,
    "B04": 0.0,  # Preserve the already validated frozen B04 absolute anchor.
    "B05": MICRO_LAYER_WEIGHT,
}


def read_csv(path: Path) -> list[dict[str, str]]:
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="") as stream:
        return list(csv.DictReader(stream))


def write_csv(path: Path, rows: list[dict[str, Any]]) -> None:
    if not rows:
        path.write_text("")
        return
    with path.open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def weighted_geomean(values: list[float], weights: list[float]) -> float:
    total = sum(weights)
    if not values or total <= 0:
        return float("nan")
    return math.exp(sum(w * math.log(v) for v, w in zip(values, weights)) / total)


def ranks(values: list[float]) -> list[float]:
    indexed = sorted(enumerate(values), key=lambda item: item[1])
    result = [0.0] * len(values)
    i = 0
    while i < len(indexed):
        j = i + 1
        while j < len(indexed) and indexed[j][1] == indexed[i][1]:
            j += 1
        average = (i + j - 1) / 2 + 1
        for k in range(i, j):
            result[indexed[k][0]] = average
        i = j
    return result


def pearson(x: list[float], y: list[float]) -> float | None:
    if len(x) < 2 or len(x) != len(y):
        return None
    mx, my = statistics.fmean(x), statistics.fmean(y)
    dx = [a - mx for a in x]
    dy = [b - my for b in y]
    denom = math.sqrt(sum(a * a for a in dx) * sum(b * b for b in dy))
    if denom == 0:
        return None
    return sum(a * b for a, b in zip(dx, dy)) / denom


def spearman(x: list[float], y: list[float]) -> float | None:
    return pearson(ranks(x), ranks(y))


def fmt(value: Any, digits: int = 3) -> str:
    if value is None or value == "":
        return "—"
    if isinstance(value, float):
        if math.isnan(value):
            return "—"
        return f"{value:.{digits}f}"
    return str(value)


class Dataset:
    def __init__(self) -> None:
        self.manifest = json.loads((DATA / "benchmark_manifest.json").read_text())
        self.by_id = {row["id"]: row for row in self.manifest}
        timing_path = DATA / "per_input_timing_with_c.csv"
        if not timing_path.is_file():
            timing_path = DATA / "per_input_timing.csv"
        raw_rows = read_csv(timing_path)
        for row in raw_rows:
            meta = self.by_id.get(row["id"])
            if meta is None:
                continue
            # Current manifest is authoritative for branch/suite/families.
            row["program"] = meta["program"]
            row["suite"] = meta["suite"]
            row["branch"] = meta["branch"]
            row["families"] = "|".join(meta["families"])
            if meta["program"] in MICRO_BRANCH:
                row["branch"] = MICRO_BRANCH[meta["program"]]
        self.rows = raw_rows
        self.by_key = {(row["version"], row["id"]): row for row in raw_rows}
        self.timed_ids = [
            row["id"] for row in self.manifest if row["timed"]
        ]
        self.c_med = {
            row["id"]: float(row["median_us"])
            for row in raw_rows
            if row["version"] == "C-O0"
        }
        self.verification = read_csv(DATA / "verification.csv.gz")
        self.valid = {
            (row["version"], row["id"])
            for row in self.verification
            if row["status"] == "PASS"
        }

    def ids_for(
        self,
        predicate: Callable[[dict[str, Any]], bool],
        versions: Iterable[str] = CORE,
        require_c: bool = True,
    ) -> list[str]:
        versions = list(versions)
        result = []
        for row in self.manifest:
            if not row["timed"] or not predicate(row):
                continue
            identifier = row["id"]
            if require_c and identifier not in self.c_med:
                continue
            if all((version, identifier) in self.valid for version in versions):
                result.append(identifier)
        return result

    def median(self, version: str, identifier: str) -> float | None:
        row = self.by_key.get((version, identifier))
        return float(row["median_us"]) if row else None

    def score(
        self,
        version: str,
        ids: list[str],
        weights: list[float] | None = None,
    ) -> dict[str, float]:
        weights = weights or [1.0] * len(ids)
        rows = [
            self.by_key[(version, identifier)]
            for identifier in ids
            if (version, identifier) in self.by_key
        ]
        if len(rows) != len(ids):
            return {
                "n": len(rows),
                "geomean_us": float("nan"),
                "speedup_C": float("nan"),
                "speedup_v1": float("nan"),
            }
        times = [float(row["median_us"]) for row in rows]
        c_times = [self.c_med[identifier] for identifier in ids]
        v1_times = [float(self.by_key[("v1", identifier)]["median_us"]) for identifier in ids]
        rel_iqr = [
            float(row["relative_iqr"])
            for row in rows
            if row.get("relative_iqr") not in (None, "")
        ]
        return {
            "n": len(ids),
            "geomean_us": weighted_geomean(times, weights),
            "speedup_C": weighted_geomean(
                [c / t for c, t in zip(c_times, times)], weights
            ),
            "speedup_v1": weighted_geomean(
                [v / t for v, t in zip(v1_times, times)], weights
            ),
            "median_relative_iqr": statistics.median(rel_iqr) if rel_iqr else float("nan"),
            "max_relative_iqr": max(rel_iqr) if rel_iqr else float("nan"),
        }


def program_weights(
    ids: list[str],
    by_id: dict[str, dict[str, Any]],
    program_weight: float = 1.0,
) -> list[float]:
    counts = collections.Counter(by_id[identifier]["program"] for identifier in ids)
    return [program_weight / counts[by_id[identifier]["program"]] for identifier in ids]


def build_per_program(ds: Dataset) -> list[dict[str, Any]]:
    by_program: dict[str, list[dict[str, Any]]] = collections.defaultdict(list)
    for row in ds.manifest:
        if row["timed"]:
            by_program[row["program"]].append(row)
    result = []
    for program in sorted(by_program):
        ids = [row["id"] for row in by_program[program]]
        meta = by_program[program][0]
        for version in VERSIONS + ["C-O0"]:
            rows = [
                ds.by_key[(version, identifier)]
                for identifier in ids
                if (version, identifier) in ds.by_key
            ]
            if not rows:
                continue
            times = [float(row["median_us"]) for row in rows]
            riqr = [
                float(row["relative_iqr"])
                for row in rows
                if row.get("relative_iqr") not in (None, "")
            ]
            result.append(
                {
                    "program": program,
                    "branch": meta["branch"],
                    "suite": meta["suite"],
                    "version": version,
                    "n_inputs": len(rows),
                    "median_us": round(statistics.median(times), 3),
                    "geomean_us": round(
                        math.exp(statistics.fmean(math.log(t) for t in times)), 3
                    ),
                    "median_relative_iqr": round(statistics.median(riqr), 6)
                    if riqr
                    else "",
                    "max_relative_iqr": round(max(riqr), 6) if riqr else "",
                }
            )
    return result


def build_groups(ds: Dataset) -> dict[str, dict[str, Any]]:
    def std_branch(branch: str, exclude_frozen: bool = False):
        return lambda row: (
            row["suite"] == "standard"
            and row["branch"] == branch
            and (
                not exclude_frozen
                or "frozen-b04-v1-gate" not in row["families"]
            )
        )

    groups: dict[str, dict[str, Any]] = {}
    for branch in ("B01", "B02", "B03", "B05"):
        ids = ds.ids_for(std_branch(branch))
        groups[f"{branch}_equal_input"] = {
            "branch": branch,
            "layer": "standard",
            "ids": ids,
            "weights": [1.0] * len(ids),
            "description": "Equal weight per timed input in the frozen standard suite.",
        }
    legacy_ids = ds.ids_for(std_branch("B04", exclude_frozen=True))
    groups["B04_legacy_equal_input"] = {
        "branch": "B04",
        "layer": "standard_legacy",
        "ids": legacy_ids,
        "weights": [1.0] * len(legacy_ids),
        "description": "Equal weight per timed input in the legacy 34-input B04 proxy.",
    }
    frozen_ids = ds.ids_for(
        lambda row: (
            row["suite"] == "standard"
            and "frozen-b04-v1-gate" in row["families"]
        )
    )
    groups["B04_frozen_8_4_3"] = {
        "branch": "B04",
        "layer": "standard_frozen",
        "ids": frozen_ids,
        "weights": [float(ds.by_id[identifier]["weight_hint"]) for identifier in frozen_ids],
        "description": "Frozen 27-input B04 anchor with 8:4:3 family weights.",
    }

    for branch in BRANCHES:
        if branch == "B04":
            rep_ids = [
                identifier
                for identifier in frozen_ids
            ]
            rep_weights = [
                float(ds.by_id[identifier]["weight_hint"]) for identifier in rep_ids
            ]
            rep_desc = (
                "Frozen 27-input B04 anchor (matrix_tiles, padded, padded_reverse), "
                "which combines all three B04 mechanisms; family weights 8:4:3."
            )
        else:
            programs = set(REPRESENTATIVE[branch])
            rep_ids = ds.ids_for(
                lambda row, branch=branch, programs=programs: (
                    row["suite"] == "standard"
                    and row["branch"] == branch
                    and row["program"] in programs
                )
            )
            rep_weights = program_weights(rep_ids, ds.by_id)
            rep_desc = (
                "Equal program weight over structurally selected combined-behavior programs: "
                + ", ".join(REPRESENTATIVE[branch])
            )
        groups[f"representative_{branch}"] = {
            "branch": branch,
            "layer": "representative",
            "ids": rep_ids,
            "weights": rep_weights,
            "description": rep_desc,
        }

        micro_programs = {
            program
            for program, assigned in MICRO_BRANCH.items()
            if assigned == branch
        }
        micro_ids = ds.ids_for(
            lambda row, micro_programs=micro_programs: (
                row["suite"] == "micro"
                and row["program"] in micro_programs
            )
        )
        groups[f"micro_{branch}"] = {
            "branch": branch,
            "layer": "micro",
            "ids": micro_ids,
            "weights": program_weights(micro_ids, ds.by_id),
            "description": "Equal program weight across isolated mechanism microbenchmarks.",
        }
    return groups


def build_branch_matrix(
    ds: Dataset, groups: dict[str, dict[str, Any]]
) -> list[dict[str, Any]]:
    rows = []
    for group_name, group in groups.items():
        for version in VERSIONS:
            score = ds.score(version, group["ids"], group["weights"])
            rows.append(
                {
                    "group": group_name,
                    "branch": group["branch"],
                    "layer": group["layer"],
                    "version": version,
                    "n_inputs": score["n"],
                    "geomean_us": round(score["geomean_us"], 3),
                    "speedup_C": round(score["speedup_C"], 6),
                    "speedup_v1": round(score["speedup_v1"], 6),
                    "median_relative_iqr": round(score["median_relative_iqr"], 6),
                    "max_relative_iqr": round(score["max_relative_iqr"], 6),
                    "description": group["description"],
                }
            )
    return rows


def build_static_matrix(ds: Dataset) -> list[dict[str, Any]]:
    static = read_csv(DATA / "static_metrics.csv")
    program_branch: dict[str, str] = {}
    program_suite: dict[str, str] = {}
    for row in ds.manifest:
        if row["timed"]:
            branch = row["branch"]
            if row["program"] in MICRO_BRANCH:
                branch = MICRO_BRANCH[row["program"]]
            program_branch[row["program"]] = branch
            program_suite[row["program"]] = row["suite"]
    by_version: dict[str, list[dict[str, str]]] = collections.defaultdict(list)
    for row in static:
        if row["program"] in program_branch:
            row = dict(row)
            row["branch"] = program_branch[row["program"]]
            row["suite"] = program_suite[row["program"]]
            by_version[row["version"]].append(row)
    numeric = [
        "ir_instructions",
        "basic_blocks",
        "functions",
        "ir_loads",
        "ir_stores",
        "ir_geps",
        "ir_calls",
        "loop_loads",
        "loop_stores",
        "loop_geps",
        "loop_calls",
        "phi",
        "ptr_phi",
        "ptr_compare",
        "vector_ir",
        "asm_instructions",
        "asm_calls",
        "asm_spills",
        "asm_reloads",
        "text_bytes",
    ]
    result = []
    for version in VERSIONS:
        for suite, branches in (("standard", BRANCHES), ("micro", BRANCHES)):
            for branch in branches:
                subset = [
                    row
                    for row in by_version[version]
                    if row["suite"] == suite and row["branch"] == branch
                ]
                if not subset:
                    continue
                item = {
                    "version": version,
                    "suite": suite,
                    "branch": branch,
                    "programs": len(subset),
                }
                for key in numeric:
                    item[key] = sum(int(float(row[key])) for row in subset)
                result.append(item)
    return result


def load_oj() -> list[dict[str, Any]]:
    payload = json.loads((DATA / "known_oj_scores.json").read_text())
    return payload["scores"]


def group_lookup(
    matrix: list[dict[str, Any]], group: str, version: str
) -> dict[str, Any]:
    for row in matrix:
        if row["group"] == group and row["version"] == version:
            return row
    raise KeyError((group, version))


def pairwise_agreement(
    versions: list[str],
    local: dict[str, float],
    oj: dict[str, float],
) -> dict[str, Any]:
    pairs = 0
    exact_concordant = 0
    exact_discordant = 0
    tol_concordant = 0
    tol_discordant = 0
    tol_ties = 0
    details = []
    for i in range(len(versions)):
        for j in range(i + 1, len(versions)):
            a, b = versions[i], versions[j]
            if a not in local or b not in local or a not in oj or b not in oj:
                continue
            pairs += 1
            dl = local[a] - local[b]
            do = oj[a] - oj[b]
            sgn_l = 1 if dl > 0 else -1 if dl < 0 else 0
            sgn_o = 1 if do > 0 else -1 if do < 0 else 0
            exact = (sgn_l == sgn_o and sgn_l != 0) or (sgn_l == 0 and sgn_o == 0)
            if exact:
                exact_concordant += 1
            else:
                exact_discordant += 1
            local_tie = abs(local[a] / local[b] - 1.0) <= 0.01
            oj_tie = abs(oj[a] / oj[b] - 1.0) <= 0.01
            if local_tie or oj_tie:
                tol_ties += 1
                classification = "tie"
            elif sgn_l == sgn_o:
                tol_concordant += 1
                classification = "concordant"
            else:
                tol_discordant += 1
                classification = "discordant"
            details.append(
                {
                    "a": a,
                    "b": b,
                    "local_a": local[a],
                    "local_b": local[b],
                    "oj_a": oj[a],
                    "oj_b": oj[b],
                    "exact": exact,
                    "within_1pct": classification,
                }
            )
    return {
        "pairs": pairs,
        "exact_concordant": exact_concordant,
        "exact_discordant": exact_discordant,
        "exact_agreement": exact_concordant / pairs if pairs else float("nan"),
        "tolerance_concordant": tol_concordant,
        "tolerance_discordant": tol_discordant,
        "tolerance_ties": tol_ties,
        "tolerance_agreement": tol_concordant / (tol_concordant + tol_discordant)
        if (tol_concordant + tol_discordant)
        else float("nan"),
        "details": details,
    }


def fit_exponent(
    pairs: list[tuple[float, float, float]], ridge: float = 0.25
) -> float:
    """Ridge-shrunk weighted slope through the origin, shrunk toward 1."""
    numerator = sum(w * x * y for x, y, w in pairs) + ridge
    denominator = sum(w * x * x for x, y, w in pairs) + ridge
    return numerator / denominator if denominator else 1.0


def blended_score(rep: float, micro: float, micro_weight: float) -> float:
    return (rep ** (1.0 - micro_weight)) * (micro ** micro_weight)


def main() -> None:
    ds = Dataset()
    groups = build_groups(ds)
    matrix = build_branch_matrix(ds, groups)
    write_csv(DATA / "branch_performance_matrix.csv", matrix)
    per_program = build_per_program(ds)
    write_csv(DATA / "per_program_timing.csv", per_program)
    static_matrix = build_static_matrix(ds)
    write_csv(DATA / "static_branch_matrix.csv", static_matrix)
    write_csv(DATA / "micro_mechanism_timing.csv", [
        row for row in matrix if row["layer"] == "micro"
    ])

    static_rows = read_csv(DATA / "static_metrics.csv")
    static_by_key = {
        (row["version"], row["program"]): row for row in static_rows
    }
    combined_program_rows = []
    static_fields = [
        "ir_instructions",
        "basic_blocks",
        "asm_instructions",
        "text_bytes",
        "ir_loads",
        "ir_stores",
        "ir_geps",
        "ir_calls",
        "loop_loads",
        "loop_stores",
        "loop_geps",
        "loop_calls",
        "ptr_phi",
        "vector_ir",
        "asm_spills",
        "asm_reloads",
    ]
    for row in per_program:
        if row["version"] == "C-O0":
            continue
        static_row = static_by_key.get((row["version"], row["program"]), {})
        combined = dict(row)
        for key in static_fields:
            combined[key] = static_row.get(key, "")
        combined_program_rows.append(combined)
    write_csv(DATA / "per_program_matrix.csv", combined_program_rows)

    oj_scores = load_oj()
    oj_by_branch: dict[str, dict[str, float]] = collections.defaultdict(dict)
    for item in oj_scores:
        oj_by_branch[item["branch"]][item["version"]] = float(item["speedup"])
    oj_meta = {
        (item["version"], item["branch"]): item
        for item in oj_scores
    }
    for row in matrix:
        oj_item = oj_meta.get((row["version"], row["branch"]))
        row["actual_oj_speedup"] = (
            oj_item["speedup"] if oj_item else ""
        )
        row["oj_evidence"] = oj_item["source"] if oj_item else ""
    write_csv(DATA / "branch_performance_matrix.csv", matrix)

    # Build recalibrated scores and aggregate tables.
    recalibrated_scores: dict[tuple[str, str], float] = {}
    original_group = {
        "B01": "B01_equal_input",
        "B02": "B02_equal_input",
        "B03": "B03_equal_input",
        "B04": "B04_frozen_8_4_3",
        "B05": "B05_equal_input",
    }
    for version in VERSIONS:
        for branch in BRANCHES:
            rep = group_lookup(matrix, f"representative_{branch}", version)["speedup_C"]
            micro = group_lookup(matrix, f"micro_{branch}", version)["speedup_C"]
            recalibrated_scores[(version, branch)] = blended_score(
                rep, micro, MICRO_LAYER_WEIGHT_BY_BRANCH[branch]
            )

    # Correlation and prediction-error tables.
    correlation_rows = []
    local_oj_rows = []
    pairwise_rows = []
    metric_definitions = [
        ("original", "original"),
        ("representative", "representative"),
        ("recalibrated", "recalibrated"),
    ]
    for branch in BRANCHES:
        obs = oj_by_branch[branch]
        for metric_name, metric_kind in metric_definitions:
            if metric_kind == "original":
                group_name = original_group[branch]
                local = {
                    version: group_lookup(matrix, group_name, version)["speedup_C"]
                    for version in obs
                }
            elif metric_kind == "representative":
                local = {
                    version: group_lookup(
                        matrix, f"representative_{branch}", version
                    )["speedup_C"]
                    for version in obs
                }
            else:
                local = {
                    version: recalibrated_scores[(version, branch)]
                    for version in obs
                }
            versions = [version for version in VERSIONS if version in obs and version in local]
            local_values = [local[version] for version in versions]
            oj_values = [obs[version] for version in versions]
            rho = spearman(local_values, oj_values) if len(versions) >= 2 else None
            agreement = pairwise_agreement(versions, local, obs)
            pairwise_rows.extend(
                {
                    "branch": branch,
                    "metric": metric_name,
                    **detail,
                }
                for detail in agreement["details"]
            )
            ref = "v4" if branch == "B04" else "v1"
            rel_errors = []
            if ref in versions:
                for version in versions:
                    if version == ref:
                        continue
                    pred_rel = local[version] / local[ref]
                    obs_rel = obs[version] / obs[ref]
                    rel_errors.append((pred_rel / obs_rel - 1.0) * 100.0)
            abs_errors = [
                (local[version] / obs[version] - 1.0) * 100.0
                for version in versions
            ]
            correlation_rows.append(
                {
                    "branch": branch,
                    "metric": metric_name,
                    "n_versions": len(versions),
                    "versions": "|".join(versions),
                    "reference_version": ref,
                    "spearman_rho": rho if rho is not None else "",
                    "pairwise_pairs": agreement["pairs"],
                    "exact_concordant": agreement["exact_concordant"],
                    "exact_agreement": agreement["exact_agreement"],
                    "tolerance_concordant": agreement["tolerance_concordant"],
                    "tolerance_discordant": agreement["tolerance_discordant"],
                    "tolerance_ties": agreement["tolerance_ties"],
                    "tolerance_agreement": agreement["tolerance_agreement"],
                    "relative_mape_pct": statistics.fmean(abs(x) for x in rel_errors)
                    if rel_errors
                    else "",
                    "relative_bias_pct": statistics.fmean(rel_errors)
                    if rel_errors
                    else "",
                    "absolute_mape_pct": statistics.fmean(abs(x) for x in abs_errors)
                    if abs_errors
                    else "",
                    "absolute_bias_pct": statistics.fmean(abs_errors)
                    if abs_errors
                    else "",
                }
            )
            for version in versions:
                source = oj_meta[(version, branch)]
                rel_error = ""
                if ref in obs and version != ref:
                    rel_error = (
                        (local[version] / local[ref]) / (obs[version] / obs[ref])
                        - 1.0
                    ) * 100.0
                local_oj_rows.append(
                    {
                        "branch": branch,
                        "metric": metric_name,
                        "version": version,
                        "local_speedup_C": round(local[version], 6),
                        "oj_speedup": obs[version],
                        "absolute_error_pct": round(
                            (local[version] / obs[version] - 1.0) * 100.0, 3
                        ),
                        "reference_version": ref,
                        "relative_error_pct": round(rel_error, 3) if rel_error != "" else "",
                        "oj_source": source["source"],
                    }
                )
    # B04 has an extra v0 reference. Keep a separate requested-version
    # (v1-v4) statistic so v0 cannot inflate the rank correlation.
    b04_versions = ["v1", "v2", "v3", "v4"]
    b04_local = {
        version: recalibrated_scores[(version, "B04")]
        for version in b04_versions
    }
    b04_obs = {
        version: oj_by_branch["B04"][version]
        for version in b04_versions
    }
    b04_agreement = pairwise_agreement(b04_versions, b04_local, b04_obs)
    b04_rel_errors = [
        (
            (b04_local[version] / b04_local["v4"])
            / (b04_obs[version] / b04_obs["v4"])
            - 1.0
        )
        * 100.0
        for version in ("v1", "v2", "v3")
    ]
    b04_abs_errors = [
        (b04_local[version] / b04_obs[version] - 1.0) * 100.0
        for version in b04_versions
    ]
    correlation_rows.append(
        {
            "branch": "B04",
            "metric": "recalibrated_v1_v4",
            "n_versions": 4,
            "versions": "v1|v2|v3|v4",
            "reference_version": "v4",
            "spearman_rho": spearman(
                [b04_local[version] for version in b04_versions],
                [b04_obs[version] for version in b04_versions],
            ),
            "pairwise_pairs": b04_agreement["pairs"],
            "exact_concordant": b04_agreement["exact_concordant"],
            "exact_agreement": b04_agreement["exact_agreement"],
            "tolerance_concordant": b04_agreement["tolerance_concordant"],
            "tolerance_discordant": b04_agreement["tolerance_discordant"],
            "tolerance_ties": b04_agreement["tolerance_ties"],
            "tolerance_agreement": b04_agreement["tolerance_agreement"],
            "relative_mape_pct": statistics.fmean(
                abs(value) for value in b04_rel_errors
            ),
            "relative_bias_pct": statistics.fmean(b04_rel_errors),
            "absolute_mape_pct": statistics.fmean(
                abs(value) for value in b04_abs_errors
            ),
            "absolute_bias_pct": statistics.fmean(b04_abs_errors),
        }
    )
    write_csv(DATA / "correlation_stats.csv", correlation_rows)
    write_csv(DATA / "local_oj_scores.csv", local_oj_rows)
    write_csv(DATA / "pairwise_ranking.csv", pairwise_rows)

    # User-reported v6.1 changes versus the prior official v5 submission.
    user = json.loads((DATA / "known_oj_scores.json").read_text())[
        "v6_1_user_reported_changes"
    ]
    v61_rows = []
    for branch in BRANCHES:
        for metric_name, metric_kind in metric_definitions:
            def metric(version: str) -> float:
                if metric_kind == "original":
                    return group_lookup(matrix, original_group[branch], version)["speedup_C"]
                if metric_kind == "representative":
                    return group_lookup(
                        matrix, f"representative_{branch}", version
                    )["speedup_C"]
                return recalibrated_scores[(version, branch)]
            local_vs_v5 = (metric("v6.1") / metric("v5") - 1.0) * 100.0
            local_vs_v60 = (metric("v6.1") / metric("v6.0") - 1.0) * 100.0
            branch_report = user.get(branch, {})
            v61_rows.append(
                {
                    "branch": branch,
                    "metric": metric_name,
                    "local_v6_1_vs_v5_pct": round(local_vs_v5, 4),
                    "local_v6_1_vs_v6_0_pct": round(local_vs_v60, 4),
                    "reported_oj_v6_1_vs_v5_pct": branch_report.get("oj_change_percent", ""),
                    "reported_note": branch_report.get("comparison", "Not reported"),
                }
            )
    write_csv(DATA / "v61_local_oj_comparison.csv", v61_rows)

    # Contribution analysis for key transitions.
    transitions = [
        ("v1_to_v2", "v1", "v2"),
        ("v2_to_v3", "v2", "v3"),
        ("v3_to_v4", "v3", "v4"),
        ("v4_to_v5", "v4", "v5"),
        ("v5_to_v6.0", "v5", "v6.0"),
        ("v6.0_to_v6.1", "v6.0", "v6.1"),
    ]
    contribution_rows = []
    for transition, base, new in transitions:
        for branch in BRANCHES:
            if branch == "B04":
                group = groups["B04_frozen_8_4_3"]
            else:
                group = groups[f"{branch}_equal_input"]
            ids = group["ids"]
            weights = group["weights"]
            total_weight = sum(weights)
            logs = []
            for identifier, weight in zip(ids, weights):
                t0 = ds.median(base, identifier)
                t1 = ds.median(new, identifier)
                if t0 is None or t1 is None:
                    continue
                logs.append((identifier, weight / total_weight, math.log(t0 / t1)))
            sum_log = sum(weight * log for _, weight, log in logs)
            geomean = math.exp(sum_log)
            for identifier, rel_weight, log_value in logs:
                meta = ds.by_id[identifier]
                contribution_rows.append(
                    {
                        "transition": transition,
                        "base": base,
                        "new": new,
                        "branch": branch,
                        "id": identifier,
                        "program": meta["program"],
                        "families": "|".join(meta["families"]),
                        "weight_share": round(rel_weight, 6),
                        "input_speedup": round(math.exp(log_value), 4),
                        "log_contribution_to_geomean": round(
                            rel_weight * log_value, 6
                        ),
                        "share_of_net_log_gain": round(
                            (rel_weight * log_value) / sum_log, 4
                        )
                        if abs(sum_log) > 1e-9
                        else "",
                        "aggregate_geomean_speedup": round(geomean, 6),
                        "n_inputs": len(logs),
                    }
                )
    write_csv(DATA / "per_program_contributions.csv", contribution_rows)

    # Fit a regularized global damping exponent for OJ calibration, and
    # leave-one-version-out validation for each candidate metric.
    def local_metric(
        metric_kind: str,
        version: str,
        branch: str,
        micro_weight: float = MICRO_LAYER_WEIGHT,
    ) -> float:
        if metric_kind == "original":
            return group_lookup(matrix, original_group[branch], version)["speedup_C"]
        if metric_kind == "representative":
            return group_lookup(
                matrix, f"representative_{branch}", version
            )["speedup_C"]
        if metric_kind == "recalibrated":
            return recalibrated_scores[(version, branch)]
        if metric_kind == "blend":
            rep = group_lookup(
                matrix, f"representative_{branch}", version
            )["speedup_C"]
            if branch == "B04":
                return rep
            micro = group_lookup(matrix, f"micro_{branch}", version)["speedup_C"]
            return blended_score(rep, micro, micro_weight)
        raise ValueError(metric_kind)

    def observed_pairs(
        metric_kind: str,
        micro_weight: float = MICRO_LAYER_WEIGHT,
    ) -> list[tuple[str, str, float, float, float]]:
        result: list[tuple[str, str, float, float, float]] = []
        for branch in BRANCHES:
            obs = oj_by_branch[branch]
            if "v1" not in obs:
                continue
            versions = [
                version for version in VERSIONS
                if version != "v1" and version in obs
            ]
            if not versions:
                continue
            # Give every branch equal total weight in the global calibration.
            branch_weight = 1.0 / len(versions)
            local_ref = local_metric(metric_kind, "v1", branch, micro_weight)
            for version in versions:
                local_now = local_metric(metric_kind, version, branch, micro_weight)
                x = math.log(local_now / local_ref)
                y = math.log(obs[version] / obs["v1"])
                result.append((version, branch, x, y, branch_weight))
        return result

    fit_rows = []
    for metric_kind in ("original", "representative", "recalibrated"):
        pairs = observed_pairs(metric_kind)
        for ridge in (0.0, 0.25, 1.0):
            gamma = fit_exponent(
                [(x, y, weight) for _, _, x, y, weight in pairs],
                ridge=ridge,
            )
            fit_rows.append(
                {
                    "metric": metric_kind,
                    "ridge": ridge,
                    "n_observations": len(pairs),
                    "branch_weighting": "equal_total_weight_per_branch",
                    "gamma": round(gamma, 6),
                }
            )
    write_csv(DATA / "calibration_exponent.csv", fit_rows)

    cv_rows = []
    cv_prediction_rows = []
    for metric_kind in ("original", "representative", "recalibrated"):
        pairs = observed_pairs(metric_kind)
        versions = sorted(
            {version for version, _, _, _, _ in pairs},
            key=VERSIONS.index,
        )
        for held_out in versions:
            train = [
                (x, y, weight)
                for version, _, x, y, weight in pairs
                if version != held_out
            ]
            gamma = fit_exponent(train, ridge=0.25)
            for version, branch, x, y, weight in pairs:
                if version != held_out:
                    continue
                predicted_log = gamma * x
                error_pct = (math.exp(predicted_log) - 1.0) * 100.0
                observed_pct = (math.exp(y) - 1.0) * 100.0
                cv_prediction_rows.append(
                    {
                        "metric": metric_kind,
                        "held_out_version": held_out,
                        "branch": branch,
                        "train_n": len(train),
                        "gamma": round(gamma, 6),
                        "predicted_relative_change_pct": round(error_pct, 4),
                        "observed_relative_change_pct": round(observed_pct, 4),
                        "error_pct": round(error_pct - observed_pct, 4),
                    }
                )
                cv_rows.append(
                    {
                        "metric": metric_kind,
                        "held_out_version": held_out,
                        "branch": branch,
                        "error_pct": error_pct - observed_pct,
                        "absolute_error_pct": abs(error_pct - observed_pct),
                    }
                )
    write_csv(DATA / "cross_validation_predictions.csv", cv_prediction_rows)
    write_csv(DATA / "cross_validation_raw.csv", cv_rows)

    cv_summary = []
    for metric_kind in ("original", "representative", "recalibrated"):
        subset = [row for row in cv_rows if row["metric"] == metric_kind]
        errors_by_branch: dict[str, list[float]] = collections.defaultdict(list)
        for row in subset:
            errors_by_branch[row["branch"]].append(row["error_pct"])
        branch_mae = [
            statistics.fmean(abs(x) for x in values)
            for values in errors_by_branch.values()
        ]
        branch_bias = [
            statistics.fmean(values) for values in errors_by_branch.values()
        ]
        cv_summary.append(
            {
                "metric": metric_kind,
                "n_predictions": len(subset),
                "mae_percentage_points": round(statistics.fmean(branch_mae), 4),
                "bias_percentage_points": round(statistics.fmean(branch_bias), 4),
                "max_abs_error_percentage_points": round(
                    max(abs(row["error_pct"]) for row in subset), 4
                ),
                "rmse_percentage_points": round(
                    math.sqrt(
                        statistics.fmean(
                            statistics.fmean(x * x for x in values)
                            for values in errors_by_branch.values()
                        )
                    ),
                    4,
                ),
            }
        )
    write_csv(DATA / "cross_validation_summary.csv", cv_summary)

    # Conservative sensitivity check for the micro layer weight. The
    # recalibrated setting is a prior (5%), not a grid-selected optimum.
    sensitivity_rows = []
    for micro_weight in (0.0, 0.05, 0.10, 0.20, 0.50):
        pairs = observed_pairs("blend", micro_weight)
        gamma = fit_exponent(
            [(x, y, weight) for _, _, x, y, weight in pairs],
            ridge=0.25,
        )
        fold_errors: list[dict[str, Any]] = []
        versions = sorted(
            {version for version, _, _, _, _ in pairs},
            key=VERSIONS.index,
        )
        for held_out in versions:
            train = [
                (x, y, weight)
                for version, _, x, y, weight in pairs
                if version != held_out
            ]
            fold_gamma = fit_exponent(train, ridge=0.25)
            for version, branch, x, y, weight in pairs:
                if version == held_out:
                    predicted_pct = (math.exp(fold_gamma * x) - 1.0) * 100.0
                    observed_pct = (math.exp(y) - 1.0) * 100.0
                    fold_errors.append(
                        {
                            "branch": branch,
                            "error": predicted_pct - observed_pct,
                        }
                    )
        by_branch: dict[str, list[float]] = collections.defaultdict(list)
        for item in fold_errors:
            by_branch[item["branch"]].append(item["error"])
        mae = statistics.fmean(
            statistics.fmean(abs(x) for x in values)
            for values in by_branch.values()
        )
        bias = statistics.fmean(
            statistics.fmean(values) for values in by_branch.values()
        )
        row: dict[str, Any] = {
            "micro_layer_weight": micro_weight,
            "global_gamma": round(gamma, 6),
            "lovo_mae_percentage_points": round(mae, 4),
            "lovo_bias_percentage_points": round(bias, 4),
        }
        for branch in BRANCHES:
            obs = oj_by_branch[branch]
            versions = [version for version in VERSIONS if version in obs]
            rho = spearman(
                [local_metric("blend", version, branch, micro_weight) for version in versions],
                [obs[version] for version in versions],
            )
            row[f"rho_{branch}"] = round(rho, 4) if rho is not None else ""
        sensitivity_rows.append(row)
    write_csv(DATA / "recalibration_sensitivity.csv", sensitivity_rows)

    # Original versus recalibrated aggregate and per-branch results.
    recal_rows = []
    gamma_by_metric = {
        row["metric"]: row["gamma"]
        for row in fit_rows
        if row["ridge"] == 0.25
    }
    for version in VERSIONS:
        original_branches = [
            group_lookup(matrix, original_group[branch], version)["speedup_C"]
            for branch in BRANCHES
        ]
        recal_branches = [
            recalibrated_scores[(version, branch)] for branch in BRANCHES
        ]
        original_agg = weighted_geomean(original_branches, [1.0] * 5)
        recal_agg = weighted_geomean(recal_branches, [1.0] * 5)
        # Legacy v5 weighting (0.20/0.15/0.20/0.35/0.10), B04 legacy 34 inputs.
        legacy_branches = [
            group_lookup(matrix, "B01_equal_input", version)["speedup_C"],
            group_lookup(matrix, "B02_equal_input", version)["speedup_C"],
            group_lookup(matrix, "B03_equal_input", version)["speedup_C"],
            group_lookup(matrix, "B04_legacy_equal_input", version)["speedup_C"],
            group_lookup(matrix, "B05_equal_input", version)["speedup_C"],
        ]
        legacy_agg = weighted_geomean(
            legacy_branches, [0.20, 0.15, 0.20, 0.35, 0.10]
        )
        for branch in BRANCHES:
            original_score = group_lookup(
                matrix, original_group[branch], version
            )["speedup_C"]
            recal_score = recalibrated_scores[(version, branch)]
            oj_v1 = oj_by_branch[branch]["v1"]
            recal_v1 = recalibrated_scores[("v1", branch)]
            relative_index = recal_score / recal_v1
            predicted_oj = oj_v1 * relative_index ** gamma_by_metric["recalibrated"]
            recal_rows.append(
                {
                    "version": version,
                    "branch": branch,
                    "original_local_speedup_C": round(original_score, 6),
                    "recalibrated_local_speedup_C": round(recal_score, 6),
                    "recalibrated_relative_index_vs_v1": round(relative_index, 6),
                    "known_oj_v1_anchor_speedup": round(oj_v1, 6),
                    "exploratory_global_scale_prediction": round(predicted_oj, 6),
                    "adopted_absolute_oj_estimate": (
                        round(recal_score, 6) if branch == "B04" else ""
                    ),
                    "original_aggregate_speedup_C": round(original_agg, 6),
                    "recalibrated_aggregate_speedup_C": round(recal_agg, 6),
                    "legacy_v5_weighted_aggregate_speedup_C": round(legacy_agg, 6),
                }
            )
    write_csv(DATA / "recalibrated_results.csv", recal_rows)

    recommended_suite = {
        "name": "Project 6 OJ-calibrated benchmark v1",
        "official_scoring_alignment": {
            "branch_weights": {branch: 0.20 for branch in BRANCHES},
            "reason": "The course specifies five hidden benchmarks with equal maximum weight (10 points each).",
        },
        "layers": {
            "microbenchmarks": {
                "weight_within_branch": MICRO_LAYER_WEIGHT_BY_BRANCH,
                "weighting": "Equal program weight; equal input weight within a program.",
                "programs": {
                    branch: sorted(
                        program
                        for program, assigned in MICRO_BRANCH.items()
                        if assigned == branch
                    )
                    for branch in BRANCHES
                },
            },
            "representative": {
                "weight_within_branch": {
                    branch: round(1.0 - MICRO_LAYER_WEIGHT_BY_BRANCH[branch], 6)
                    for branch in BRANCHES
                },
                "weighting": (
                    "Equal program weight for B01/B02/B03/B05; equal input weight "
                    "within each program. B04 uses the frozen 27-input anchor with "
                    "8:4:3 family weights."
                ),
                "programs": {
                    branch: sorted(REPRESENTATIVE[branch])
                    if branch != "B04"
                    else [
                        "matrix_tiles-6",
                        "matrix_tiles-7",
                        "matrix_tiles-8",
                        "padded-15",
                        "padded-16",
                        "padded-17",
                        "padded_reverse-15",
                        "padded_reverse-16",
                        "padded_reverse-17",
                    ]
                    for branch in BRANCHES
                },
            },
            "aggregate": {
                "formula_for_branch": (
                    "B04: frozen representative anchor at weight 1.0; "
                    "B01/B02/B03/B05: representative^0.95 * micro^0.05"
                ),
                "formula_across_branches": "geometric mean with equal 0.20 branch weights",
                "calibration_scope": (
                    "Relative ordering uses the fixed weighted score. The frozen B04 "
                    "proxy is the absolute OJ anchor. A single regularized global "
                    "log-scale exponent is retained only as a reported sensitivity "
                    "model because leave-one-version-out errors remain large for "
                    "branches with sparse historical OJ results."
                ),
            },
        },
        "development_gates": [
            "Use microbenchmarks to detect mechanism activation or >5% branch regressions; do not use them as the primary OJ score.",
            "Use the representative layer and equal 20% branch weights for submission ranking.",
            "Keep the frozen 27-input B04 8:4:3 proxy fixed; it is the only branch with a validated absolute C-baseline match.",
            "Require new OJ observations before fitting any branch-specific local-to-OJ multiplier.",
            "Do not tune B01 call-program weights against a single v6.1 OJ observation; add non-inlinable and deep-call controls instead and retain equal program weights.",
        ],
    }
    (DATA / "recommended_suite.json").write_text(
        json.dumps(recommended_suite, indent=2) + "\n"
    )

    # A compact machine-readable summary for report generation.
    summary = {
        "versions": VERSIONS,
        "groups": {
            name: {
                "branch": group["branch"],
                "layer": group["layer"],
                "n_inputs": len(group["ids"]),
                "description": group["description"],
            }
            for name, group in groups.items()
        },
        "calibration_gamma": gamma_by_metric,
        "micro_layer_weight": MICRO_LAYER_WEIGHT,
        "micro_layer_weight_by_branch": MICRO_LAYER_WEIGHT_BY_BRANCH,
        "cv_summary": cv_summary,
    }
    (DATA / "analysis_summary.json").write_text(
        json.dumps(summary, indent=2) + "\n"
    )
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
