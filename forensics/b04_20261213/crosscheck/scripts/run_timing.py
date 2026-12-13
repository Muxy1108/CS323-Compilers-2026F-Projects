import csv
import json
import os
import random
import resource
import statistics
import subprocess as sp
from pathlib import Path

ROOT = Path("/tmp/b04-ir-asm-forensics-20261213")
CASES = ROOT / "artifacts" / "cases"
EXEC = ROOT / "artifacts" / "executables"
manifest = json.loads((CASES / "manifest.json").read_text())
versions = ("v1", "v2", "v3")
rounds = 21

available = sorted(os.sched_getaffinity(0))
os.sched_setaffinity(0, {available[0]})

def child_cpu_us():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((usage.ru_utime + usage.ru_stime) * 1_000_000)

rng = random.Random(20261213)
rows = []
for case in manifest:
    name = case["name"]
    input_bytes = (CASES / f"{name}.stdin").read_bytes()
    expected = (ROOT / "artifacts" / "reference" / f"{name}.stdout").read_bytes()
    samples = {version: [] for version in versions}
    for version in versions:
        exe = EXEC / name / version
        actual = sp.check_output([exe], input=input_bytes)
        if actual != expected:
            raise RuntimeError(f"warmup mismatch {name} {version}")
    for cycle in range(rounds + 1):
        order = list(versions)
        rng.shuffle(order)
        for version in order:
            exe = EXEC / name / version
            start = child_cpu_us()
            actual = sp.check_output([exe], input=input_bytes)
            elapsed = child_cpu_us() - start
            if actual != expected:
                raise RuntimeError(f"timed mismatch {name} {version}")
            if cycle:
                samples[version].append(elapsed)
    medians = {version: statistics.median(samples[version]) for version in versions}
    rows.append({
        "name": name,
        "stdin": case["stdin"],
        "v1_median_us": medians["v1"],
        "v2_median_us": medians["v2"],
        "v3_median_us": medians["v3"],
        "v1_min_us": min(samples["v1"]),
        "v1_max_us": max(samples["v1"]),
        "v2_min_us": min(samples["v2"]),
        "v2_max_us": max(samples["v2"]),
        "v3_min_us": min(samples["v3"]),
        "v3_max_us": max(samples["v3"]),
        "v2_over_v1": medians["v2"] / medians["v1"],
        "v3_over_v1": medians["v3"] / medians["v1"],
        "v1_samples_us": " ".join(map(str, samples["v1"])),
        "v2_samples_us": " ".join(map(str, samples["v2"])),
        "v3_samples_us": " ".join(map(str, samples["v3"])),
    })
    print(name, medians, flush=True)

output = ROOT / "artifacts" / "timing.csv"
with output.open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fieldnames=rows[0].keys(), lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
print(f"wrote {output}")
