#!/usr/bin/env python3
"""Report historical signature error with equal weights and leave-program-out checks."""
import argparse
import csv
import json
import math
import statistics
from collections import defaultdict
from pathlib import Path

HISTORICAL = {"R0": 1.0971, "R1": 1.8022, "R2": 1.5595, "R3": 1.5608, "R4": 1.5601}
TARGET = {profile: speed / HISTORICAL["R4"] for profile, speed in HISTORICAL.items()}
PACKAGES = ("package-conservative", "package-diagnostic", "package-performance",
            "R4-matrix-off")


def geomean(values):
    return math.exp(statistics.mean(math.log(value) for value in values))


def score(data):
    data = tuple(data)
    tables = {}
    required = ("R1", "R2", "R3", "R4")
    for profile in (*HISTORICAL, *PACKAGES):
        values = [speeds["R4"] / speeds[profile] for speeds in data
                  if profile in speeds and all(p in speeds for p in required)]
        if values:
            average = geomean(values)
            error = average / TARGET[profile] - 1 if profile in TARGET else None
            tables[profile] = (len(values), average, error)
    return tables


def family_score(observations, weights, reference="R4"):
    history = {}
    profiles = (*HISTORICAL, *PACKAGES)
    for profile in profiles:
        ratios = defaultdict(list)
        for key, observations_for_input in observations.items():
            if profile in observations_for_input and reference in observations_for_input:
                ratios[key[0]].append(observations_for_input[reference] /
                                       observations_for_input[profile])
        if set(ratios) != set(weights):
            continue
        weighted = math.exp(sum(weights[family] * math.log(geomean(values))
                                for family, values in ratios.items()))
        reference_history = TARGET if reference == "R4" else HISTORICAL
        error = weighted / reference_history[profile] - 1 if profile in TARGET else None
        history[profile] = (sum(len(values) for values in ratios.values()), weighted, error)
    return history


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("summaries", type=Path, nargs="+")
    parser.add_argument("--family")
    parser.add_argument("--max-trips", type=int)
    parser.add_argument("--min-trips", type=int)
    parser.add_argument("--rule", type=Path, help="Frozen family weights and error thresholds")
    args = parser.parse_args()
    observations = defaultdict(dict)
    excluded = defaultdict(int)
    for summary in args.summaries:
        with summary.open() as stream:
            for row in csv.DictReader(stream):
                n = int(row["trips"])
                family = row["family"]
                if args.family and family != args.family:
                    continue
                if args.max_trips is not None and n > args.max_trips:
                    continue
                if args.min_trips is not None and n < args.min_trips:
                    continue
                profile = row["profile"]
                if row["status"] != "PASS":
                    excluded[profile] += 1
                    continue
                key = (family, row["program"], n)
                if profile in observations[key]:
                    raise ValueError(f"duplicate timing for {key}/{profile}")
                observations[key][profile] = float(row["median_us"])
    print("subset", [p.parent.name for p in args.summaries], args.family,
          args.min_trips, args.max_trips)
    print("excluded output/verification", dict(excluded))
    print("profile cases speedup_vs_R4 relative_historical_error")
    rule = json.loads(args.rule.read_text()) if args.rule else None

    def assess(rows):
        return family_score(rows, rule["family_weights"]) if rule else score(rows.values())

    scores = assess(observations)
    for profile, (count, speedup, error) in scores.items():
        rel = f"{error:+.2%}" if error is not None else "-"
        print(f"{profile:22s} {count:3d} {speedup:.4f} {rel}")
    if rule:
        all_profiles_pass = not excluded and all(
            scores.get(profile, (0,))[0] == len(observations) for profile in HISTORICAL)
        accepted = all_profiles_pass and all(
            abs(scores[profile][2]) <= rule["thresholds"][
                "R0_relative_error" if profile == "R0" else "R1_R2_R3_relative_error"]
            for profile in HISTORICAL)
        print("historical threshold:", "PASS" if accepted else "FAIL")
        if any("C-O0" in row for row in observations.values()):
            print("profile cases absolute_speedup_vs_C relative_historical_error")
            absolute = family_score(observations, rule["family_weights"], reference="C-O0")
            for profile, (count, speedup, error) in absolute.items():
                rel = f"{error:+.2%}" if error is not None else "-"
                print(f"{profile:22s} {count:3d} {speedup:.4f} {rel}")
            if "absolute_thresholds" in rule:
                accepted = all_profiles_pass and all(
                    abs(absolute[profile][2]) <= rule["absolute_thresholds"][
                        "R0_relative_error" if profile == "R0" else "R1_R2_R3_R4_relative_error"]
                    for profile in HISTORICAL)
                print("absolute threshold:", "PASS" if accepted else "FAIL")
    programs = sorted({key[:2] for key in observations})
    if len(programs) > 1:
        print("omitted program, R0 R1 R2 R3")
        for program in programs:
            scores = assess({key: v for key, v in observations.items() if key[:2] != program})
            print(*program, *(f"{scores[p][1]:.4f}" if p in scores else "-"
                             for p in ("R0", "R1", "R2", "R3")))


if __name__ == "__main__":
    main()
