#!/usr/bin/env python3
"""Collect compact, shareable experiment evidence and selected IR/assembly."""
import argparse
import collections
import json
import re
import shutil
import tarfile

from experiment import PROFILE_FLAGS, cases, read_csv, write_csv
from prepare import HERE, WORK, digest

EVIDENCE = HERE / "evidence"


def counts(profile):
    path = WORK / "native" / profile / "emit.log"
    visits = collections.defaultdict(collections.Counter)
    program = ""
    for line in path.read_text().splitlines():
        if line.startswith("#"):
            program = line[1:].removesuffix(".spl")
        record = re.fullmatch(r"((?:p6\.v5|v5) \S+) (.+)", line)
        if record:
            module, text = record.groups()
            visits[(program, module)].update({name: int(value)
                                             for name, value in re.findall(r"(\w+)=(\d+)", text)})
    return [{"config": profile, "program": program, "module": module,
             "events": json.dumps(dict(values), sort_keys=True)}
            for (program, module), values in sorted(visits.items())]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profiles", nargs="+")
    parser.add_argument("--examples", default="dot_product,matrix_multiply_blocked,mixed,"
                       "cross_block_load_example,recursive_effect,loop_address,overlap,"
                       "join,counted,power,streams,loop_fusion_perf,vector_offset_example")
    args = parser.parse_args()
    examples = set(args.examples.split(","))
    rowsets = collections.defaultdict(list)
    baseline_dir = WORK / "native" / "A"
    baseline = {row["program"]: row for row in read_csv(baseline_dir / "structure.csv")}
    candidates = {}
    with tarfile.open(EVIDENCE / "selected-ir-asm.tar.gz", "w:gz") as bundle:
        for config in args.profiles:
            folder = WORK / "native" / config
            root = WORK / PROFILE_FLAGS.get(config, (config, []))[0]
            manifest = json.loads((root / "experiment.json").read_text())
            manifest["jvm_profile_flags"] = PROFILE_FLAGS.get(config, (config, []))[1]
            candidates[config] = manifest
            shutil.copy(root / "build.log", EVIDENCE / f"build-{config}.log")
            rowsets["verification"].extend(read_csv(folder / "verification.csv"))
            rowsets["pass-events"].extend(counts(config))
            for row in read_csv(folder / "structure.csv"):
                previous = baseline.get(row["program"], {})
                rowsets["structure"].append({"config": config, **row,
                    "same_ir_as_A": row["ir"] == previous.get("ir"),
                    "same_asm_as_A": row["asm"] == previous.get("asm"),
                    "same_binary_as_A": row["binary"] == previous.get("binary")})
                if row["program"] in examples:
                    for suffix in (".spl.ll", ".s"):
                        file = folder / (row["program"] + suffix)
                        bundle.add(file, arcname=f"{config}/{file.name}")
        for row in cases():
            if row["program"] in examples:
                file = WORK / "suite" / (row["program"] + ".spl")
                bundle.add(file, arcname=f"source/{file.name}")
                examples.remove(row["program"])
    for key, rows in rowsets.items():
        write_csv(EVIDENCE / (key + ".csv.gz"), rows)
    (EVIDENCE / "candidates.json").write_text(json.dumps(candidates, indent=2) + "\n")
    for pattern in ("raw-*.csv.gz", "per-input-*.csv", "summary-*.csv", "selection-*.csv",
                    "stress*.csv"):
        for path in WORK.glob(pattern):
            shutil.copy(path, EVIDENCE / path.name)
    manifest = cases()
    for row in manifest:
        folder = WORK / "suite"
        row["spl_sha256"] = digest((folder / (row["program"] + ".spl")).read_bytes())
        row["stdout_sha256"] = digest((folder / (row["id"] + ".out")).read_bytes())
        row["reference_kind"] = "fixture" if row["expected"] is not None else "C -fwrapv"
    (EVIDENCE / "suite.json").write_text(json.dumps(manifest, indent=2) + "\n")


if __name__ == "__main__":
    main()
