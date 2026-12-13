import json
import sys
from pathlib import Path

REPO = Path("/home/muxy/code/CS323-Compilers-2026F-Projects")
OUT = Path("/tmp/b04-ir-asm-forensics-20261213/artifacts/cases")
sys.path.insert(0, str(REPO / "benchmarks" / "b04"))
from cases import cases  # noqa: E402

selected = {
    ("dot_product", "700000 7"): "dot_short",
    ("dot_product", "1300 4096"): "dot_long",
    ("offset", "60000 63"): "offset_short",
    ("offset", "1200 4093"): "offset_long",
    ("raw", "60000 63"): "raw_short",
    ("raw", "1200 4093"): "raw_long",
    ("war", "60000 63"): "war_short",
    ("waw", "60000 63"): "waw_short",
    ("overlap", "500000 7"): "overlap_short",
    ("overlap", "1500 4096"): "overlap_long",
    ("array_transform_vector", "800000 5"): "vector_short",
    ("array_transform_vector", "1500 4096"): "vector_long",
    ("nested_loop", "220000 31 7"): "nested",
    ("matrix_multiply_blocked", "192"): "matrix192",
    ("matrix_multiply_blocked", "187"): "matrix187",
    ("loop_address", "600000 11"): "loop_address",
    ("stride", "60000 63"): "stride_dynamic",
    ("same", "500000 7"): "alias_same",
    ("distinct", "500000 7"): "alias_distinct",
    ("loop_alias_perf", "6000000"): "counted_alias",
    ("loop_fusion_perf", "5000000"): "loop_fusion",
    ("loop_blocking", "950000"): "cache_blocking",
    ("matrix_update_blocked", "1024"): "matrix_update",
}

found = {}
for original, code, inputs in cases():
    for value in inputs:
        key = (original, value)
        if key in selected:
            found[selected[key]] = (original, code, value)

missing = set(selected.values()) - set(found)
if missing:
    raise SystemExit(f"missing selected cases: {sorted(missing)}")

for name, input_value in {
    "dynamic_alias": "5",
    "cross_block_load": "3",
    "array_alias_version": "32",
}.items():
    path = REPO / "examples" / f"{name}.spl"
    found[name] = (name, path.read_text(), input_value)

OUT.mkdir(parents=True, exist_ok=True)
manifest = []
for name, (original, code, stdin) in sorted(found.items()):
    source = OUT / f"{name}.spl"
    source.write_text(code)
    (OUT / f"{name}.stdin").write_text(stdin + "\n")
    manifest.append({
        "name": name,
        "source_case": original,
        "stdin": stdin,
        "source": str(source),
    })

(OUT / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
print(f"prepared {len(manifest)} cases in {OUT}")
