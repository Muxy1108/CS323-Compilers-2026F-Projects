import csv
import os
import random
import resource
import statistics
import subprocess as sp
from pathlib import Path

ROOT = Path("/tmp/b04-ir-asm-forensics-20261213")
CASES = ROOT / "artifacts" / "cases"
OUT = ROOT / "artifacts" / "reduction-ablation"
JARS = {
    "v2-default": ROOT / "artifacts" / "bin" / "v2-diag.jar",
    "v2-no-vector": ROOT / "artifacts" / "bin" / "v2-diag.jar",
    "v2-scalar-loop": ROOT / "artifacts" / "bin" / "v2-diag.jar",
    "v3-default": ROOT / "artifacts" / "bin" / "v3-diag.jar",
    "v3-no-vector": ROOT / "artifacts" / "bin" / "v3-diag.jar",
    "v3-no-partial": ROOT / "artifacts" / "bin" / "v3-diag.jar",
    "v3-scalar-loop": ROOT / "artifacts" / "bin" / "v3-diag.jar",
}
FLAGS = {
    "v2-default": [],
    "v2-no-vector": ["-Dp6.vector.reduction=false"],
    "v2-scalar-loop": ["-Dp6.vector.reduction=false", "-Dp6.loop.partial-unroll=false"],
    "v3-default": [],
    "v3-no-vector": ["-Dp6.vector.reduction=false"],
    "v3-no-partial": ["-Dp6.loop.partial-unroll=false"],
    "v3-scalar-loop": ["-Dp6.vector.reduction=false", "-Dp6.loop.partial-unroll=false"],
}
ANTLR = Path("/tmp/antlr.jar")
RUNTIME = Path("/home/muxy/code/CS323-Compilers-2026F-Projects/runtime/runtime.c")
OUT.mkdir(parents=True, exist_ok=True)
available = sorted(os.sched_getaffinity(0))
os.sched_setaffinity(0, {available[0]})

def cpu():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((usage.ru_utime + usage.ru_stime) * 1_000_000)

rows = []
rng = random.Random(903)
for name in ("dot_short", "dot_long"):
    source = CASES / f"{name}.spl"
    input_bytes = (CASES / f"{name}.stdin").read_bytes()
    expected = (ROOT / "artifacts" / "reference" / f"{name}.stdout").read_bytes()
    samples = {}
    for variant in JARS:
        folder = OUT / name / variant
        folder.mkdir(parents=True, exist_ok=True)
        ir = sp.run(["java", *FLAGS[variant], "-XX:ActiveProcessorCount=1",
                     "-cp", f"{JARS[variant]}:{ANTLR}", "Main", "--emit-ir", str(source)],
                    check=True, capture_output=True).stdout
        (folder / "program.ll").write_bytes(ir)
        sp.run(["opt-19", "-passes=verify", "-disable-output", str(folder / "program.ll")],
               check=True, capture_output=True)
        sp.run(["clang-19", "-Wno-override-module", "-O0", "-S", str(folder / "program.ll"),
                "-o", str(folder / "program.s")], check=True, capture_output=True)
        sp.run(["clang-19", "-Wno-override-module", "-O0", str(folder / "program.ll"),
                str(RUNTIME), "-o", str(folder / "program")], check=True, capture_output=True)
        if sp.check_output([folder / "program"], input=input_bytes) != expected:
            raise RuntimeError((name, variant))
        samples[variant] = []
    for cycle in range(22):
        order = list(JARS)
        rng.shuffle(order)
        for variant in order:
            start = cpu()
            sp.check_output([OUT / name / variant / "program"], input=input_bytes)
            elapsed = cpu() - start
            if cycle:
                samples[variant].append(elapsed)
    for variant in JARS:
        ir = (OUT / name / variant / "program.ll").read_text()
        asm = (OUT / name / variant / "program.s").read_text()
        rows.append({
            "name": name,
            "variant": variant,
            "median_us": statistics.median(samples[variant]),
            "min_us": min(samples[variant]),
            "max_us": max(samples[variant]),
            "instructions": sum(line.startswith("  ") for line in ir.splitlines()),
            "blocks": sum(bool(line and line.endswith(":") and not line.startswith(" "))
                          for line in ir.splitlines()),
            "vector_lines": ir.count(" x i32>"),
            "asm_instructions": sum(line.startswith("\t") for line in asm.splitlines()),
            "spill": asm.count("Spill"),
            "reload": asm.count("Reload"),
            "simd": sum("%xmm" in line for line in asm.splitlines()),
            "samples_us": " ".join(map(str, samples[variant])),
        })

with (OUT / "results.csv").open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fieldnames=rows[0].keys(), lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
for row in rows:
    print(row["name"], row["variant"], row["median_us"], row["instructions"],
          row["blocks"], row["asm_instructions"])
