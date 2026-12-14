#!/usr/bin/env python3
"""Classify every local SPL benchmark and validation program.

The classification describes source-level structures and optimization
candidates. It does not assert that a particular historical compiler activated
an optimization; that is measured separately from IR and timings.
"""

from __future__ import annotations

import collections
import csv
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "benchmark_calibration/data"
SCRIPTS = ROOT / "benchmark_calibration/scripts"
sys.path.insert(0, str(SCRIPTS))
import run_benchmark as rb  # noqa: E402


KEYWORDS = {"if", "while", "return", "read", "write", "struct", "int"}


def function_bodies(source: str) -> list[tuple[str, str]]:
    result: list[tuple[str, str]] = []
    headers = list(
        re.finditer(
            r"(?m)^\s*(?:int|struct\s+\w+)\s+(\w+)\s*\([^)]*\)\s*\{",
            source,
        )
    )
    for match in headers:
        depth = 1
        cursor = match.end()
        while cursor < len(source) and depth:
            if source[cursor] == "{":
                depth += 1
            elif source[cursor] == "}":
                depth -= 1
            cursor += 1
        result.append((match.group(1), source[match.end():cursor - 1]))
    return result


def source_features(source: str) -> dict[str, Any]:
    bodies = function_bodies(source)
    functions = [name for name, _ in bodies]
    user_functions = [name for name in functions if name != "main0"]
    calls: dict[str, list[str]] = {}
    for name, body in bodies:
        calls[name] = sorted(
            {
                called
                for called in re.findall(r"\b([A-Za-z_]\w*)\s*\(", body)
                if called in functions and called not in KEYWORDS
            }
        )
    all_user_calls = sorted(
        {
            called
            for values in calls.values()
            for called in values
            if called != "main0"
        }
    )
    recursive = sorted(
        name for name, callees in calls.items() if name in callees
    )
    max_loop_depth = 0
    pending: list[str] = []
    stack: list[str] = []
    body_regions: list[tuple[int, int]] = []
    for token in re.finditer(r"\bwhile\b|\bif\b|[{}]", source):
        text = token.group(0)
        if text in ("while", "if"):
            pending.append(text)
        elif text == "{":
            kind = pending.pop() if pending else "block"
            stack.append(kind)
            if kind == "while":
                max_loop_depth = max(
                    max_loop_depth, sum(item == "while" for item in stack)
                )
                body_regions.append((token.end(), -1))
        elif text == "}":
            if stack:
                kind = stack.pop()
                if kind == "while":
                    open_at, _ = body_regions.pop()
                    body_regions.append((open_at, token.start()))
    while_count = len(re.findall(r"\bwhile\s*\(", source))
    if_count = len(re.findall(r"\bif\s*\(", source))
    total_if_nested = if_count
    arrays = re.findall(
        r"\b\w+\s*((?:\[[^\]]+\])+)",
        source,
    )
    array_declarations = len(
        re.findall(
            r"\bint\s+\w+\s*(?:\[[^\]]+\])+\s*(?:;|=)",
            source,
        )
    )
    structs = re.findall(r"\bstruct\s+(\w+)\s*\{", source)
    dynamic_index = bool(
        re.search(r"\[[^\]]*[A-Za-z_]\w*[^\]]*\]", source)
    )
    constant_index = bool(re.search(r"\[\s*-?\d+\s*\]", source))
    unit_stride = bool(
        re.search(r"\[[^\]]*\b(?:i|j|k)\b[^\]]*\]", source)
        and re.search(r"\b(i|j|k)\b\s*=\s*\1\s*\+\s*1\b", source)
    )
    stride_index = bool(re.search(r"\[\s*[^\]\n]*\b(?:i|j)\s*\*\s*\d+", source))
    reverse_index = bool(
        re.search(r"\[\s*[^\]\n]*\b(?:n|m)\s*-\s*(?:i|j)", source)
        or re.search(r"\b(?:i|j)\s*=\s*(?:i|j)\s*-\s*1\b", source)
    )
    two_offset = bool(
        re.search(r"\[[^\]]*\+\s*1", source)
        and re.search(r"\[[^\]]*\+\s*[23]", source)
    )
    power = bool(re.search(r"\^", source))
    literal_power = bool(re.search(r"\^\s*\d+", source))
    division = bool(re.search(r"(?<!/)/(?!/)", source))
    modulo = bool(re.search(r"%", source))
    array_store = bool(re.search(r"\w+(?:\[[^\]]+\])+\s*=(?!=)", source))
    array_load = bool(re.search(r"=\s*[^;\n]*\w+\[[^\]]+\]", source))
    struct_field = bool(re.search(r"\w+\.\w+", source))
    function_with_branch = any(
        re.search(r"\b(?:if|while)\b", body)
        for name, body in bodies
        if name != "main0"
    )
    multi_return = len(re.findall(r"\breturn\b", source)) > len(functions)
    return {
        "functions": functions,
        "user_functions": user_functions,
        "calls": calls,
        "all_user_calls": all_user_calls,
        "recursive": recursive,
        "while_count": while_count,
        "if_count": total_if_nested,
        "max_loop_depth": max_loop_depth,
        "body_regions": body_regions,
        "array_declarations": array_declarations,
        "structs": structs,
        "dynamic_index": dynamic_index,
        "constant_index": constant_index,
        "unit_stride": unit_stride,
        "stride_index": stride_index,
        "reverse_index": reverse_index,
        "two_offset": two_offset,
        "power": power,
        "literal_power": literal_power,
        "division": division,
        "modulo": modulo,
        "array_store": array_store,
        "array_load": array_load,
        "struct_field": struct_field,
        "function_with_branch": function_with_branch,
        "multi_return": multi_return,
    }


def curated_patterns(program: str, branch: str, suite: str, mechanism: str = "") -> list[str]:
    if suite == "micro":
        return [mechanism]
    exact = {
        "specialization_loop": [
            "IPO: single-block inline",
            "IPO: constant-argument specialization",
            "direct call in loop",
        ],
        "multiblock_inline": [
            "IPO: multi-block inline",
            "branching callee",
            "direct call in loop",
        ],
        "call_chain_loop_example": [
            "IPO: bounded call-chain inline",
            "nested user calls",
            "direct call in loop",
        ],
        "recursive_effect": [
            "IPO: recursive-call handling",
            "IPO: constant-argument specialization",
            "cross-call memory effects",
        ],
        "counted": ["loop: counted reduction", "scalar recurrence folding"],
        "dynamic_scalar": ["mixed branch loop", "scalar strength reduction"],
        "loop_address": ["affine/pointer induction", "strided access"],
        "loop_fusion_perf": ["loop: fusion candidate"],
        "reverse": ["affine/pointer induction", "reverse index"],
        "stride": ["affine/pointer induction", "strided access"],
        "sum": ["affine/pointer induction", "reduction"],
        "loop_alias_perf": ["affine/pointer induction", "alias-sensitive loop"],
        "raw": ["memory: same-iteration load forwarding", "memory: DSE candidate"],
        "war": ["memory: write-after-read dependency", "memory: DSE candidate"],
        "waw": ["memory: write-after-write dependency", "memory: DSE candidate"],
        "join": ["memory: cross-block/join forwarding", "branch/merge"],
        "same": ["memory: call-parameter forwarding", "same-array alias"],
        "distinct": ["memory: call-parameter forwarding", "distinct-array alias"],
        "overlap": [
            "memory: call-parameter forwarding",
            "partial overlap / alias",
        ],
        "allocation": [
            "memory: scope alloca",
            "memory: SROA/aggregate scalarization",
        ],
        "streams": ["memory: multiple array streams", "affine addresses"],
        "symbolic_calls": [
            "memory: interprocedural effects",
            "symbolic/dynamic indices",
            "load forwarding / DSE candidates",
        ],
        "offset": ["loop: two-offset address versioning", "affine induction"],
        "fixed_unroll": ["loop: constant-trip unrolling", "pointer induction"],
        "dot_product": ["loop: vector reduction candidate", "contiguous arrays"],
        "loop_vector": ["loop: vector load/store candidate", "unit stride"],
        "array_transform_vector": ["loop: vector load/store candidate", "unit stride"],
        "array_copy_vector_example": ["loop: vector copy candidate", "unit stride"],
        "matrix_multiply_blocked": [
            "loop: blocking",
            "loop: matrix microkernel candidate",
            "loop interchange/reordering candidate",
        ],
        "matrix_update_blocked": [
            "loop: blocking",
            "loop: vector store candidate",
        ],
        "mixed": [
            "loop: matrix microkernel candidate",
            "mixed scalar and array loop",
        ],
        "cube": ["3D strided array access", "affine induction"],
        "transpose": ["2D strided write", "loop interchange candidate"],
        "nested_loop": ["nested loop dependences", "affine induction"],
        "stencil_rect": ["2D stencil", "mixed array shapes", "branch in loop"],
        "tensor_triangular": ["3D triangular loop", "loop-carried recurrence"],
        "records_stride_call": [
            "struct-of-arrays stride",
            "user call inside loop",
            "memory forwarding candidate",
        ],
        "producer": ["array write stream", "sequential producer/consumer loops"],
        "update": ["read-modify-write recurrence", "multiple arrays"],
        "loop_fusion": ["loop: fusion candidate", "adjacent loops"],
        "loop_blocking": ["loop: cache blocking candidate"],
        "power": ["scalar: constant exponent", "power budget"],
        "sample": ["scalar: constant exponent", "power budget"],
        "signed_arithmetic": [
            "scalar: division/modulo",
            "constant folding",
            "signed i32 arithmetic",
        ],
        "matrix_tiles-6": ["loop: matrix kernel", "affine induction", "row padding"],
        "matrix_tiles-7": ["loop: matrix kernel", "affine induction", "row padding"],
        "matrix_tiles-8": ["loop: matrix kernel", "affine induction", "row padding"],
        "padded-15": ["loop: affine/offset addresses", "row padding"],
        "padded-16": ["loop: affine/offset addresses", "row padding"],
        "padded-17": ["loop: affine/offset addresses", "row padding"],
        "padded_reverse-15": [
            "loop: affine/offset addresses",
            "reverse stream",
            "row padding",
        ],
        "padded_reverse-16": [
            "loop: affine/offset addresses",
            "reverse stream",
            "row padding",
        ],
        "padded_reverse-17": [
            "loop: affine/offset addresses",
            "reverse stream",
            "row padding",
        ],
    }
    if program in exact:
        return exact[program]
    lowered = program.lower()
    patterns: list[str] = []
    if any(word in lowered for word in ("inline", "call_chain", "recursive", "special")):
        patterns.append("IPO: direct/multi-block call optimization candidate")
    if any(word in lowered for word in ("alias", "overlap", "load", "memory", "sroa", "aggregate", "alloca")):
        patterns.append("memory forwarding/alias/SROA candidate")
    if any(word in lowered for word in ("vector", "matrix", "dot", "stencil", "cube", "transpose")):
        patterns.append("loop: vector/matrix transformation candidate")
    if any(word in lowered for word in ("unroll", "fusion", "blocking", "stride", "reverse", "address")):
        patterns.append("loop: affine/loop-shape transformation candidate")
    if any(word in lowered for word in ("power", "counted", "folding", "remainder", "arithmetic")):
        patterns.append("scalar: algebraic/folding candidate")
    if not patterns:
        patterns.append("general scalar/control-flow optimization candidate")
    return patterns


def describe_cfg(features: dict[str, Any]) -> str:
    depth = features["max_loop_depth"]
    loops = features["while_count"]
    branches = features["if_count"]
    pieces = []
    if loops == 0:
        pieces.append("straight-line")
    elif depth >= 3:
        pieces.append("triple-nested loops")
    elif depth == 2:
        pieces.append("nested loops")
    elif loops >= 2:
        pieces.append("sequential loops")
    else:
        pieces.append("single loop")
    if branches:
        pieces.append("branch/merge" if loops else "branch")
    if features["user_functions"]:
        pieces.append(
            f"{len(features['user_functions'])} helper function(s)"
        )
    if features["function_with_branch"] or features["multi_return"]:
        pieces.append("multi-block/helper returns")
    if features["recursive"]:
        pieces.append("recursive cycle")
    return "; ".join(pieces)


def describe_memory(features: dict[str, Any]) -> str:
    items = []
    if features["array_declarations"] == 0 and not features["structs"]:
        return "no user arrays/structs"
    if features["array_declarations"]:
        items.append(f"{features['array_declarations']} array declaration(s)")
    if features["structs"]:
        items.append("struct storage")
    if features["constant_index"]:
        items.append("constant index")
    if features["dynamic_index"]:
        items.append("dynamic/symbolic index")
    if features["unit_stride"]:
        items.append("unit-stride scan")
    if features["stride_index"]:
        items.append("strided/multiplied index")
    if features["reverse_index"]:
        items.append("reverse index")
    if features["two_offset"]:
        items.append("multiple offsets")
    if features["array_store"] and features["array_load"]:
        items.append("array load+store")
    if features["struct_field"]:
        items.append("struct field access")
    return "; ".join(items) if items else "scalar memory only"


def describe_calls(features: dict[str, Any], source: str) -> str:
    user_functions = features["user_functions"]
    if not user_functions:
        return "no user calls"
    calls = features["all_user_calls"]
    loop_calls = False
    for start, end in features["body_regions"]:
        region = source[start:end] if end >= 0 else source[start:]
        if any(re.search(rf"\b{re.escape(name)}\s*\(", region) for name in calls):
            loop_calls = True
            break
    pieces = [f"{len(user_functions)} helper(s)"]
    if features["recursive"]:
        pieces.append("recursive call")
    if loop_calls:
        pieces.append("call(s) inside loop")
    if len(calls) > 1:
        pieces.append("multiple direct callees")
    if not loop_calls and not features["recursive"]:
        pieces.append("direct calls")
    return "; ".join(pieces)


def describe_loops(features: dict[str, Any], program: str) -> str:
    loops = features["while_count"]
    if loops == 0:
        return "none"
    depth = features["max_loop_depth"]
    pieces = [f"{loops} while loop(s)", f"max depth {depth}"]
    if program in {"matrix_multiply_blocked", "matrix_update_blocked", "matrix_tiles-6",
                   "matrix_tiles-7", "matrix_tiles-8", "mixed"}:
        pieces.append("matrix multiplication/update")
    if program == "tensor_triangular":
        pieces.append("triangular domain")
    if program in {"dot_product", "loop_vector", "array_transform_vector",
                   "array_copy_vector_example"}:
        pieces.append("contiguous vector candidate")
    if program in {"fixed_unroll", "counted", "counted_reduction_example"}:
        pieces.append("uniform trip count")
    return "; ".join(pieces)


def classify_source(
    program: str,
    branch: str,
    suite: str,
    source: str,
    inputs: list[str],
    mechanism: str = "",
) -> dict[str, Any]:
    features = source_features(source)
    patterns = curated_patterns(program, branch, suite, mechanism)
    numeric_tokens = []
    for value in inputs:
        numeric_tokens.extend(int(x) for x in re.findall(r"-?\d+", value))
    max_scale = max((abs(x) for x in numeric_tokens), default="")
    return {
        "program": program,
        "branch": branch,
        "suite_role": "timed/proxy benchmark" if suite in {"standard", "micro"} and inputs
        else "repository example/regression",
        "n_inputs": len(inputs),
        "input_parameters": "; ".join(inputs),
        "largest_numeric_parameter": max_scale,
        "optimization_patterns": "; ".join(patterns),
        "cfg_structure": describe_cfg(features),
        "memory_patterns": describe_memory(features),
        "call_structure": describe_calls(features, source),
        "loop_structure": describe_loops(features, program),
        "while_count": features["while_count"],
        "if_count": features["if_count"],
        "max_loop_depth": features["max_loop_depth"],
        "helper_functions": len(features["user_functions"]),
        "array_declarations": features["array_declarations"],
        "struct_count": len(features["structs"]),
    }


def main() -> None:
    rows = rb.materialize_suite()
    micro_manifest = json.loads(
        (ROOT / "benchmark_calibration/benchmarks/micro/manifest.json").read_text()
    )
    mechanisms = {item["program"]: item["mechanism"] for item in micro_manifest}
    micro_branches = {item["program"]: item["branch"] for item in micro_manifest}
    grouped: dict[str, list[dict[str, Any]]] = collections.defaultdict(list)
    for row in rows:
        grouped[row["program"]].append(row)
    suite_sources = rb.WORK / "suite"
    source_hash_paths: dict[str, list[str]] = collections.defaultdict(list)
    for path in ROOT.rglob("*.spl"):
        if any(part in {".git", "target", "config"} for part in path.parts):
            continue
        source_hash_paths[
            hashlib.sha256(path.read_bytes()).hexdigest()
        ].append(str(path.relative_to(ROOT)))
    classifications = []
    for program, items in sorted(grouped.items()):
        first = items[0]
        branch = first["branch"]
        if program in micro_branches:
            branch = micro_branches[program]
        inputs = []
        for item in items:
            decoded = " ".join(
                bytes.fromhex(item["stdin"]).decode(errors="replace").split()
            )
            if decoded not in inputs:
                inputs.append(decoded)
        source = (suite_sources / f"{program}.spl").read_text()
        row = classify_source(
            program,
            branch,
            first["suite"],
            source,
            inputs,
            mechanisms.get(program, ""),
        )
        row["suite_role"] = (
            "timed proxy benchmark"
            if any(item["timed"] for item in items)
            else "repository example/regression"
        )
        classifications.append(row)

    # Inventory unmatched validation fixtures too, deduplicated by source hash.
    suite_hashes = {
        hashlib.sha256((suite_sources / f"{program}.spl").read_bytes()).hexdigest()
        for program in grouped
    }
    extra_by_hash: dict[str, list[Path]] = collections.defaultdict(list)
    for path in ROOT.rglob("*.spl"):
        if any(part in {".git", "target", "config"} for part in path.parts):
            continue
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        if digest not in suite_hashes:
            extra_by_hash[digest].append(path)
    extra_rows = []
    for digest, paths in sorted(extra_by_hash.items(), key=lambda item: str(item[1][0])):
        path = sorted(paths)[0]
        name = path.stem
        parent_text = str(path)
        if "v6_1_b01_ipo" in parent_text:
            branch = "B01"
        elif "v6_b03" in parent_text:
            branch = "B03"
        elif "b04" in parent_text or "loop-cases" in parent_text:
            branch = "B04"
        elif "v5a2" in parent_text:
            branch = "B05"
        else:
            branch = "misc"
        stdin_path = path.with_suffix(".stdin")
        inputs = [
            stdin_path.read_text().strip()
        ] if stdin_path.is_file() else []
        row = classify_source(
            name, branch, "validation", path.read_text(), inputs
        )
        row["suite_role"] = "validation/forensic fixture"
        row["paths"] = "|".join(str(item.relative_to(ROOT)) for item in sorted(paths))
        row["source_sha256"] = digest
        extra_rows.append(row)

    # Add source paths/hashes to the canonical benchmark rows.
    for row in classifications:
        program = row["program"]
        source_hash = hashlib.sha256(
            (suite_sources / f"{program}.spl").read_bytes()
        ).hexdigest()
        row["source_sha256"] = source_hash
        row["paths"] = "|".join(sorted(source_hash_paths.get(source_hash, [])))
    all_rows = [{**row} for row in classifications + extra_rows]
    fieldnames = [
        "program",
        "branch",
        "suite_role",
        "n_inputs",
        "input_parameters",
        "largest_numeric_parameter",
        "optimization_patterns",
        "cfg_structure",
        "memory_patterns",
        "call_structure",
        "loop_structure",
        "while_count",
        "if_count",
        "max_loop_depth",
        "helper_functions",
        "array_declarations",
        "struct_count",
        "source_sha256",
        "paths",
    ]
    with (DATA / "program_classification.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=fieldnames)
        writer.writeheader()
        for row in all_rows:
            writer.writerow({key: row.get(key, "") for key in fieldnames})
    summary = {
        "canonical_benchmark_programs": len(classifications),
        "canonical_by_branch": collections.Counter(
            row["branch"] for row in classifications
        ),
        "extra_validation_programs": len(extra_rows),
        "total_unique_programs": len(all_rows),
    }
    (DATA / "program_inventory_summary.json").write_text(
        json.dumps(summary, indent=2) + "\n"
    )
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
