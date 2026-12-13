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
OUT = ROOT / "artifacts" / "ablations"
JAR = ROOT / "artifacts" / "bin" / "v3.jar"
ANTLR = Path("/tmp/antlr.jar")
RUNTIME = Path("/home/muxy/code/CS323-Compilers-2026F-Projects/runtime/runtime.c")
names = ("dot_short", "dot_long", "overlap_short", "overlap_long",
         "vector_short", "vector_long", "alias_same")
variants = {
    "default": [],
    "no_guard_hoist": ["-Dp6.loop.hoist-version-guard=false"],
    "no_short_dot": ["-Dp6.vector.short-dot=false"],
    "no_store_vector": ["-Dp6.vector.store=false"],
}
OUT.mkdir(parents=True, exist_ok=True)

available = sorted(os.sched_getaffinity(0))
os.sched_setaffinity(0, {available[0]})

def child_cpu_us():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((usage.ru_utime + usage.ru_stime) * 1_000_000)

rows = []
rng = random.Random(1604)
for name in names:
    source = CASES / f"{name}.spl"
    input_bytes = (CASES / f"{name}.stdin").read_bytes()
    expected = (ROOT / "artifacts" / "reference" / f"{name}.stdout").read_bytes()
    samples = {}
    metadata = {}
    for variant, flags in variants.items():
        folder = OUT / name / variant
        folder.mkdir(parents=True, exist_ok=True)
        ir = sp.run(["java", *flags, "-XX:ActiveProcessorCount=1",
                     "-cp", f"{JAR}:{ANTLR}", "Main", "--emit-ir", str(source)],
                    check=True, capture_output=True).stdout
        ll = folder / "program.ll"
        ll.write_bytes(ir)
        sp.run(["opt-19", "-passes=verify", "-disable-output", str(ll)],
               check=True, capture_output=True)
        sp.run(["clang-19", "-Wno-override-module", "-O0", "-S", str(ll), "-o", str(folder / "program.s")],
               check=True, capture_output=True)
        exe = folder / "program"
        sp.run(["clang-19", "-Wno-override-module", "-O0", str(ll), str(RUNTIME), "-o", str(exe)],
               check=True, capture_output=True)
        actual = sp.check_output([exe], input=input_bytes)
        if actual != expected:
            raise RuntimeError(f"output mismatch {name} {variant}")
        samples[variant] = []
        metadata[variant] = {
            "ir_bytes": len(ir),
            "ir_instructions": sum(line.startswith("  ") for line in ir.decode().splitlines()),
            "blocks": sum(bool(line and line.endswith(":") and not line.startswith(" "))
                          for line in ir.decode().splitlines()),
            "vector_lines": ir.count(b" x i32>"),
            "ascii": (folder / "program.s").read_text(),
        }
    for cycle in range(22):
        order = list(variants)
        rng.shuffle(order)
        for variant in order:
            exe = OUT / name / variant / "program"
            start = child_cpu_us()
            sp.check_output([exe], input=input_bytes)
            elapsed = child_cpu_us() - start
            if cycle:
                samples[variant].append(elapsed)
    for variant in variants:
        asm = metadata[variant].pop("ascii")
        rows.append({
            "name": name,
            "variant": variant,
            "median_us": statistics.median(samples[variant]),
            "min_us": min(samples[variant]),
            "max_us": max(samples[variant]),
            **metadata[variant],
            "asm_instructions": sum(bool(line.strip()) and line.startswith("\t")
                                    for line in asm.splitlines()),
            "spill_mentions": asm.count("Spill"),
            "reload_mentions": asm.count("Reload"),
            "simd_instructions": sum("%xmm" in line for line in asm.splitlines()),
            "samples_us": " ".join(map(str, samples[variant])),
        })
    print(name, {v: statistics.median(samples[v]) for v in variants}, flush=True)

with (OUT / "results.csv").open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fieldnames=rows[0].keys(), lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
