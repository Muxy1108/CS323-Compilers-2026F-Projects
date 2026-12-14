#!/usr/bin/env python3
"""Compute workload-class geomeans, outliers, and candidate frontiers."""
import argparse
import collections
import gzip
import math
import statistics
from pathlib import Path

from experiment import cases, read_csv, write_csv
from prepare import WORK

CLASSES = ("B01", "B02", "B03", "B04", "B05")
WEIGHTS = (0.20, 0.15, 0.20, 0.35, 0.10)


def geomean(values):
    return math.exp(statistics.mean(math.log(value) for value in values))


def score(ratios, weights):
    return math.exp(sum(w * math.log(r) for r, w in zip(ratios, weights)))


def scaled(b04):
    return [b04 if i == 3 else w * (1 - b04) / 0.65 for i, w in enumerate(WEIGHTS)]


def percentile(sorted_values, p):
    return sorted_values[round((len(sorted_values) - 1) * p)]


def main():
    import csv

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tag")
    parser.add_argument("--reference", default="R4")
    parser.add_argument("--match", help="Additional timing session for matching test IDs")
    args = parser.parse_args()

    raw = WORK / f"raw-{args.tag}.csv.gz"
    data = {row["id"]: row for row in cases()}
    cases_by_config = collections.defaultdict(dict)
    with gzip.open(raw, "rt", newline="") as stream:
        for row in csv.DictReader(stream):
            cases_by_config[row["config"]].setdefault(row["id"], {})[int(row["round"])] = float(
                row["cpu_us"])
    if args.match:
        with gzip.open(WORK / f"raw-{args.match}.csv.gz", "rt", newline="") as stream:
            matching = {row["id"] for row in csv.DictReader(stream)}
    else:
        matching = set(data)
    valid = {}
    for config, observed in cases_by_config.items():
        check = read_csv(WORK / "native" / config / "verification.csv")
        valid[config] = len(observed) > 0 and all(row["status"] == "PASS" for row in check)
    baselines = cases_by_config[args.reference]
    ids = set(baselines) & matching
    for config, observed in cases_by_config.items():
        if valid[config]:
            ids.intersection_update(observed)
    details, summaries = [], []
    vectors = {}
    for config, observed in cases_by_config.items():
        ratios = collections.defaultdict(list)
        stable = worst = 0
        minimum = float("inf")
        for identifier in sorted(ids & observed.keys()):
            case = data[identifier]
            base, test = baselines[identifier], observed[identifier]
            median = statistics.median(test.values())
            ratio = statistics.median(base.values()) / median
            paired = sorted(base[i] / test[i] for i in base.keys() & test.keys())
            ratios[case["category"]].append(ratio)
            minimum = min(minimum, ratio)
            worst += int(ratio < 1 / 1.1)
            stable += int(percentile(paired, 0.75) < 1 / 1.1)
            details.append({
                "config": config, "id": identifier, "program": case["program"],
                "category": case["category"], "reference": args.reference,
                "input": bytes.fromhex(case["stdin"]).decode().strip(),
                "median_us": median, "min_us": min(test.values()), "max_us": max(test.values()),
                "iqr_us": percentile(sorted(test.values()), 0.75) -
                          percentile(sorted(test.values()), 0.25),
                "speedup": round(ratio, 6),
                "paired_p25": round(percentile(paired, 0.25), 6),
                "paired_p75": round(percentile(paired, 0.75), 6),
                "stable_slowdown_gt10pct": percentile(paired, 0.75) < 1 / 1.1,
            })
        values = [geomean(ratios[key]) if ratios[key] else None for key in CLASSES]
        if not all(value is not None for value in values):
            continue
        complete = set(observed) >= ids
        eligible = valid[config] and complete
        if eligible and not config.startswith("R"):
            vectors[config] = values
        summary = {"config": config, "correct": valid[config], "complete": complete,
                   "count": sum(map(len, ratios.values())),
                   **{key: round(value, 6) for key, value in zip(CLASSES, values)},
                   "score": round(score(values, WEIGHTS), 6),
                   "equal": round(score(values, (0.2,) * 5), 6),
                   "b04_20": round(score(values, scaled(0.2)), 6),
                   "b04_50": round(score(values, scaled(0.5)), 6),
                   "b04_65": round(score(values, scaled(0.65)), 6),
                   "worst_speedup": round(minimum, 6), "median_slow_gt10pct": worst,
                   "stable_slow_gt10pct": stable}
        summaries.append(summary)

    def dominates(first, second):
        return all(a >= b for a, b in zip(first, second)) and any(
            a > b for a, b in zip(first, second))

    for row in summaries:
        config = row["config"]
        row["pareto"] = config in vectors and not any(
            dominates(vector, vectors[config]) for other, vector in vectors.items()
            if other != config)
    summaries.sort(key=lambda row: (-row["score"], row["config"]))
    suffix = f"{args.tag}-{args.reference}"
    write_csv(WORK / f"per-input-{suffix}.csv", details)
    write_csv(WORK / f"summary-{suffix}.csv", summaries)
    if summaries:
        print(Path(WORK / f"summary-{suffix}.csv").read_text(), end="")
    else:
        print("This timing subset has no full five-category score.")


if __name__ == "__main__":
    main()
