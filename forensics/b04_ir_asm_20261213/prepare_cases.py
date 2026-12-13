#!/usr/bin/env python3
"""Materialize a compact, existing-test-derived B04 forensic suite."""

import json
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "benchmarks" / "b04"))

from cases import cases  # noqa: E402


SELECTED = {
    "offset": ["1200 4093", "60000 63"],
    "dot_product": ["700000 7", "1300 4096"],
    "loop_vector": ["1500 4093", "500000 9"],
    "array_transform_vector": ["1500 4096", "800000 5"],
    "raw": ["1200 4093", "60000 63"],
    "waw": ["1200 4093", "60000 63"],
    "overlap": ["1500 4096", "500000 7"],
    "distinct": ["1500 4096", "500000 7"],
    "update": ["1200 4093", "60000 63"],
    "matrix_multiply_blocked": ["192", "187"],
    "nested_loop": ["220000 31 7", "800000 5 -2"],
    "transpose": ["1024", "775"],
    "loop_address": ["4 10"],
    "loop_alias": ["3 4"],
    "cross_block_load": ["3"],
    "cfg_cse": ["7"],
    "block_memory": ["3"],
}


def main():
    cases_dir = OUT / "cases"
    cases_dir.mkdir(parents=True, exist_ok=True)
    selected = []
    emitted = set()
    for name, source, _ in cases():
        if name not in SELECTED:
            continue
        if name == "matrix_multiply_blocked":
            source = source.replace("[64]", "[192]")
        path = cases_dir / f"{name}.spl"
        path.write_text(source, encoding="utf-8")
        selected.append(
            {
                "name": name,
                "source": str(path.relative_to(OUT)),
                "inputs": SELECTED[name],
                "classification": "local proxy, not OJ B04 hidden test",
            }
        )
        emitted.add(name)
    for name in SELECTED:
        if name in emitted:
            continue
        source = (ROOT / "examples" / f"{name}.spl").read_text(encoding="utf-8")
        path = cases_dir / f"{name}.spl"
        path.write_text(source, encoding="utf-8")
        selected.append(
            {
                "name": name,
                "source": str(path.relative_to(OUT)),
                "inputs": SELECTED[name],
                "classification": "existing repository fixture, not OJ B04 hidden test",
            }
        )
    missing = sorted(set(SELECTED) - {item["name"] for item in selected})
    if missing:
        raise SystemExit(f"missing selected cases: {missing}")
    (OUT / "cases.json").write_text(
        json.dumps(selected, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    print(f"wrote {len(selected)} cases to {cases_dir}")


if __name__ == "__main__":
    main()
