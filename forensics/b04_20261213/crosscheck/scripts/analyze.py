import csv
import hashlib
import json
import re
import subprocess as sp
from collections import Counter
from pathlib import Path

ROOT = Path("/tmp/b04-ir-asm-forensics-20261213")
IR = ROOT / "artifacts" / "ir" / "final"
ASM = ROOT / "artifacts" / "asm"
TRACE = ROOT / "artifacts" / "trace"
ANALYSIS = ROOT / "artifacts" / "analysis"
manifest = json.loads((ROOT / "artifacts" / "cases" / "manifest.json").read_text())
versions = ("v1", "v2", "v3")

for directory in (
    ANALYSIS / "loops",
    ANALYSIS / "scev",
    ANALYSIS / "ir-diffs",
    ANALYSIS / "asm-diffs",
):
    directory.mkdir(parents=True, exist_ok=True)

def digest(data):
    return hashlib.sha256(data).hexdigest()[:20]

def functions(ir):
    matches = list(re.finditer(r"(?ms)^define .*?\n(.*?)^}", ir))
    result = {}
    for index, match in enumerate(matches):
        header = ir[match.start():ir.find("\n", match.start())]
        name_match = re.search(r"@([A-Za-z0-9_.$-]+)\(", header)
        result[name_match.group(1) if name_match else f"fn{index}"] = match.group(1)
    return result

def cfg_stats(body):
    blocks = {}
    current = None
    for line in body.splitlines():
        if re.match(r"^[A-Za-z0-9_.$-]+:$", line.strip()):
            current = line.strip()[:-1]
            blocks[current] = []
        elif current is not None and line.strip():
            blocks[current].append(line.strip())
    edges = {}
    for label, instructions in blocks.items():
        branch = next((line for line in reversed(instructions)
                       if line.startswith("br ")), "")
        edges[label] = re.findall(r"label %([A-Za-z0-9_.$-]+)", branch)

    index = 0
    indexes = {}
    low = {}
    stack = []
    on_stack = set()
    components = []

    def strongconnect(node):
        nonlocal index
        indexes[node] = low[node] = index
        index += 1
        stack.append(node)
        on_stack.add(node)
        for successor in edges.get(node, []):
            if successor not in edges:
                continue
            if successor not in indexes:
                strongconnect(successor)
                low[node] = min(low[node], low[successor])
            elif successor in on_stack:
                low[node] = min(low[node], indexes[successor])
        if low[node] == indexes[node]:
            component = []
            while True:
                member = stack.pop()
                on_stack.remove(member)
                component.append(member)
                if member == node:
                    break
            components.append(component)

    for block in blocks:
        if block not in indexes:
            strongconnect(block)
    cyclic = set()
    for component in components:
        if len(component) > 1:
            cyclic.update(component)
        else:
            node = component[0]
            if node in edges.get(node, []):
                cyclic.add(node)

    def count(lines, token):
        return sum(token in line for line in lines)

    all_lines = [line for lines in blocks.values() for line in lines]
    cyclic_lines = [line for label in cyclic for line in blocks[label]]
    return {
        "blocks": len(blocks),
        "cyclic_blocks": len(cyclic),
        "instructions": len(all_lines),
        "loop_instructions": len(cyclic_lines),
        "phi": count(all_lines, " = phi "),
        "loop_phi": count(cyclic_lines, " = phi "),
        "load": count(all_lines, " = load "),
        "loop_load": count(cyclic_lines, " = load "),
        "store": sum(line.startswith("store ") for line in all_lines),
        "loop_store": sum(line.startswith("store ") for line in cyclic_lines),
        "gep": count(all_lines, "getelementptr"),
        "loop_gep": count(cyclic_lines, "getelementptr"),
        "mul": count(all_lines, " = mul "),
        "loop_mul": count(cyclic_lines, " = mul "),
        "add": count(all_lines, " = add "),
        "loop_add": count(cyclic_lines, " = add "),
        "br": count(all_lines, "br "),
        "icmp": count(all_lines, " = icmp "),
        "call": count(all_lines, " = call "),
        "ptr_phi": count(all_lines, " phi ptr "),
        "ptr_exit": count(all_lines, "icmp ne ptr"),
        "vector_lines": sum(" x i32>" in line for line in all_lines),
        "vector_load": sum(" = load <" in line for line in all_lines),
        "vector_store": sum(line.startswith("store <") for line in all_lines),
        "shuffle": count(all_lines, "shufflevector"),
        "insertelement": count(all_lines, "insertelement"),
        "extractelement": count(all_lines, "extractelement"),
        "alloca": count(all_lines, " = alloca "),
        "stacksave": count(all_lines, "llvm.stacksave"),
    }

def local_ir_stats(ir):
    total = Counter()
    per_function = {}
    for name, body in functions(ir).items():
        stats = cfg_stats(body)
        per_function[name] = stats
        total.update(stats)
    return dict(total), per_function

def asm_stats(text):
    lines = text.splitlines()
    instructions = [line.strip() for line in lines
                    if re.match(r"^\s+[a-z][a-z0-9.]*\s", line)]
    mnemonics = [re.split(r"\s+", line, maxsplit=1)[0] for line in instructions]
    counts = Counter(mnemonics)
    simd = sum("%xmm" in line or "%ymm" in line for line in instructions)
    return {
        "asm_instructions": len(instructions),
        "spill_mentions": text.count("Spill"),
        "reload_mentions": text.count("Reload"),
        "simd_instructions": simd,
        "mul": sum(value for key, value in counts.items() if key.startswith("imul")),
        "div": sum(value for key, value in counts.items() if key.startswith("idiv")),
        "mov": sum(value for key, value in counts.items() if key.startswith("mov")),
        "lea": counts.get("leaq", 0) + counts.get("leal", 0),
        "add": sum(value for key, value in counts.items() if key.startswith("add")),
        "sub": sum(value for key, value in counts.items() if key.startswith("sub")),
        "cmp": sum(value for key, value in counts.items() if key.startswith("cmp")),
        "jumps": sum(value for key, value in counts.items() if key.startswith("j")),
        "calls": counts.get("callq", 0) + counts.get("call", 0),
        "push": counts.get("pushq", 0),
        "pop": counts.get("popq", 0),
        "stack_sub": sum(int(value) for line in instructions
                         for value in re.findall(r"subq\s+\$([0-9]+),\s*%rsp", line)),
    }

rows = []
trace_rows = []
for case in manifest:
    name = case["name"]
    for version in versions:
        ir_path = IR / name / f"{version}.ll"
        asm_path = ASM / name / f"{version}.s"
        ir_bytes = ir_path.read_bytes()
        asm_text = asm_path.read_text()
        loop_run = sp.run(["opt-19", "-passes=print<loops>", "-disable-output", str(ir_path)],
                          check=True, capture_output=True, text=True)
        scev_run = sp.run(["opt-19", "-passes=print<scalar-evolution>", "-disable-output", str(ir_path)],
                          check=True, capture_output=True, text=True)
        loops = loop_run.stdout + loop_run.stderr
        scev = scev_run.stdout + scev_run.stderr
        loop_path = ANALYSIS / "loops" / name / f"{version}.txt"
        scev_path = ANALYSIS / "scev" / name / f"{version}.txt"
        loop_path.parent.mkdir(parents=True, exist_ok=True)
        scev_path.parent.mkdir(parents=True, exist_ok=True)
        loop_path.write_text(loops)
        scev_path.write_text(scev)
        total, per_fn = local_ir_stats(ir_bytes.decode())
        asm = asm_stats(asm_text)
        rows.append({
            "name": name,
            "stdin": case["stdin"],
            "version": version,
            "ir_sha": digest(ir_bytes),
            "asm_sha": digest(asm_path.read_bytes()),
            "functions": len(per_fn),
            "loops": loops.count("Loop at depth"),
            "computable_loop_counts": scev.count("backedge-taken count is"),
            **total,
            **asm,
        })
        for trace_path in sorted((TRACE / name / version).glob("*.ll")):
            text = trace_path.read_text()
            stats = cfg_stats(functions(text).get("main0", text))
            trace_rows.append({
                "name": name,
                "version": version,
                "sequence": trace_path.name,
                "instructions": stats["instructions"],
                "blocks": stats["blocks"],
                "phi": stats["phi"],
                "load": stats["load"],
                "store": stats["store"],
                "gep": stats["gep"],
                "mul": stats["mul"],
                "br": stats["br"],
                "ptr_phi": stats["ptr_phi"],
                "ptr_exit": stats["ptr_exit"],
                "vector_lines": stats["vector_lines"],
            })

def write_csv(path, records):
    with path.open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=records[0].keys(), lineterminator="\n")
        writer.writeheader()
        writer.writerows(records)

write_csv(ANALYSIS / "metrics.csv", rows)
write_csv(ANALYSIS / "trace-metrics.csv", trace_rows)

for case in manifest:
    name = case["name"]
    for left, right in (("v1", "v2"), ("v1", "v3"), ("v2", "v3")):
        for kind, folder, extension in (
            ("ir", IR, "ll"),
            ("asm", ASM, "s"),
        ):
            a = folder / name / f"{left}.{extension}"
            b = folder / name / f"{right}.{extension}"
            diff = sp.run(["diff", "-u", str(a), str(b)], capture_output=True, text=True)
            (ANALYSIS / f"{kind}-diffs" / f"{name}-{left}-{right}.diff").write_text(diff.stdout)

print(f"wrote {len(rows)} metric rows and {len(trace_rows)} trace rows")
