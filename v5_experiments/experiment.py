#!/usr/bin/env python3
"""Verify experimental compilers and record reproducible Clang -O0 CPU timings."""
import argparse
import collections
import concurrent.futures
import csv
import gzip
import json
import os
import random
import re
import resource
import subprocess as sp
import time

from prepare import ANTLR, JAVA, REPO, WORK, digest

RUNTIME = REPO / "runtime/runtime.c"
SUITE = WORK / "suite"
STACK = 128 * 1024 * 1024
PROFILE_FLAGS = {
    "D3": ("D34", ["-Dp6.v5.vector-reduction=true"]),
    "D4": ("D34", ["-Dp6.v5.vector-store=true"]),
    "D10off": ("D34", ["-Dp6.v5.vector-store=true", "-Dp6.v5.store-policy=false"]),
    "Ecount": ("E", ["-Dp6.v5.power-budget=false"]),
    "Epower": ("E", ["-Dp6.v5.counted-reduction=false"]),
    "ABCED4": ("ABCED4src", ["-Dp6.v5.vector-store=true"]),
    "ABCED14": ("ABCED14src", ["-Dp6.v5.vector-store=true"]),
    "ABCED149": ("ABCED149src", ["-Dp6.v5.vector-store=true"]),
    "ABCED149off": ("ABCED149src", ["-Dp6.v5.vector-store=true",
                                   "-Dp6.v5.store-policy=false"]),
}
STATS = ["-Dp6.v5.stats=true", "-Dspl.v5.stats=true"]


def run(args, **kwargs):
    return sp.run(args, check=True, capture_output=True, timeout=90, **kwargs).stdout


def stack_cap():
    _, hard = resource.getrlimit(resource.RLIMIT_STACK)
    if hard != resource.RLIM_INFINITY and STACK > hard:
        raise RuntimeError(f"stack hard limit is {hard}, expected >= {STACK}")
    resource.setrlimit(resource.RLIMIT_STACK, (STACK, hard))


def cases():
    return json.loads((SUITE / "manifest.json").read_text())


def reference(group):
    program, rows = group
    unresolved = [row for row in rows if row["expected"] is None]
    if unresolved:
        binary = SUITE / f"{program}.ref"
        run(["clang-19", "-O1", "-fwrapv", SUITE / f"{program}.c", "-o", binary])
        for row in unresolved:
            data = run([binary], input=bytes.fromhex(row["stdin"]))
            (SUITE / f'{row["id"]}.out').write_bytes(data)
    for row in rows:
        if row["expected"] is not None:
            (SUITE / f'{row["id"]}.out').write_bytes(bytes.fromhex(row["expected"]))


def grouped(data):
    groups = collections.defaultdict(list)
    for row in data:
        groups[row["program"]].append(row)
    return groups


def native(label, folder, program, rows):
    ir = folder / f"{program}.spl.ll"
    asm = folder / f"{program}.s"
    binary = folder / f"{program}.exe"
    try:
        run(["opt-19", "-passes=verify", "-disable-output", ir])
        run(["clang-19", "-O0", "-S", ir, "-o", asm])
        run(["clang-19", "-O0", ir, RUNTIME, "-o", binary])
    except sp.CalledProcessError as ex:
        err = ex.stderr.decode(errors="replace")
        (folder / f"{program}.failure").write_text(err)
        return [{"config": label, "id": row["id"], "status": "LLVM", "detail": err[:300]}
                for row in rows]
    result = []
    for row in rows:
        expected = (SUITE / f'{row["id"]}.out').read_bytes()
        try:
            actual = run([binary], input=bytes.fromhex(row["stdin"]))
            status, detail = ("PASS", "") if expected == actual else (
                "OUTPUT", f"expected {expected!r}, got {actual!r}"[:300])
        except sp.CalledProcessError as ex:
            status, detail = "NATIVE", str(ex.returncode)
        except sp.TimeoutExpired:
            status, detail = "TIMEOUT", "90 seconds"
        result.append({"config": label, "id": row["id"], "status": status, "detail": detail})
    return result


def structure(folder, program):
    ir = (folder / f"{program}.spl.ll").read_text()
    asm = (folder / f"{program}.s").read_text()
    memory = collections.Counter()
    cyclic = collections.Counter()
    for function in re.findall(r"(?ms)^define .*?^}", ir):
        parts = re.split(r"(?m)^([\w.]+):.*$", function)
        bodies = dict(zip(parts[1::2], parts[2::2]))
        edges = {label: re.findall(r"label %([\w.]+)", body)
                 for label, body in bodies.items()}
        for label, body in bodies.items():
            features = collections.Counter({inst: body.count(f" {inst} ")
                                            for inst in ("load", "store", "getelementptr", "call")})
            memory.update(features)
            todo = edges[label].copy()
            seen = set()
            while todo:
                successor = todo.pop()
                if successor == label:
                    cyclic.update(features)
                    break
                if successor not in seen:
                    todo.extend(edges.get(successor, []))
                    seen.add(successor)
    return {
        "program": program,
        "ir": digest(ir.encode()),
        "asm": digest(asm.encode()),
        "binary": digest((folder / f"{program}.exe").read_bytes()),
        "blocks": len(re.findall(r"(?m)^[\w.]+:", ir)),
        "ptr_phi": ir.count(" phi ptr "),
        "ptr_compare": len(re.findall(r"icmp \w+ ptr", ir)),
        "ptrtoint": ir.count(" ptrtoint "),
        "vector_ir": len(re.findall(r"<\d+ x i32>", ir)),
        "stacksave": ir.count("call ptr @llvm.stacksave"),
        "stackrestore": ir.count("call void @llvm.stackrestore"),
        "loads": memory["load"], "stores": memory["store"], "geps": memory["getelementptr"],
        "loop_loads": cyclic["load"], "loop_stores": cyclic["store"],
        "loop_geps": cyclic["getelementptr"], "loop_calls": cyclic["call"],
        "asm_calls": len(re.findall(r"(?m)^\s+call", asm)),
        "asm_lines": len(re.findall(r"(?m)^\t[a-z]", asm)),
        "spill": asm.count("Spill"), "reload": asm.count("Reload"),
    }


def write_csv(path, rows):
    if not rows:
        return
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "wt", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def compile_profile(label, groups, jobs):
    profile, flags = PROFILE_FLAGS.get(label, (label, []))
    tree = WORK / profile
    project = tree / "target/project.jar"
    if not project.is_file() or not (tree / "target/lint/Batch.class").is_file():
        raise FileNotFoundError(f"Build and lint {tree} before suite verification")
    folder = WORK / "native" / label
    folder.mkdir(exist_ok=True, parents=True)
    command = [JAVA, "-XX:ActiveProcessorCount=1", *flags, *STATS, "-cp",
               f"{project}:{ANTLR}:{tree / 'target/lint'}", "Batch"]
    source = [SUITE / f"{program}.spl" for program in groups]
    for path in source:
        (folder / (path.name + ".ll")).unlink(missing_ok=True)
    result = sp.run([*command, *source], cwd=folder, capture_output=True, timeout=120)
    (folder / "emit.log").write_bytes(result.stderr)
    if result.returncode != 0:
        for path in source:
            if not (folder / (path.name + ".ll")).exists():
                attempt = sp.run([*command, path], cwd=folder, capture_output=True, timeout=90)
                with (folder / "emit.log").open("ab") as stream:
                    stream.write(attempt.stderr)
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        work = [pool.submit(native, label, folder, program, rows)
                for program, rows in groups.items()]
        result = [row for future in work for row in future.result()]
    write_csv(folder / "verification.csv", result)
    write_csv(folder / "structure.csv", [structure(folder, program) for program in groups
                                        if (folder / f"{program}.s").exists()
                                        and (folder / f"{program}.exe").exists()])
    print(label, dict(collections.Counter(row["status"] for row in result)), flush=True)


def measure(label, path, stdin, expected, batch=1):
    cpu_start = resource.getrusage(resource.RUSAGE_CHILDREN)
    wall_start = time.perf_counter_ns()
    for _ in range(batch):
        actual = run([path], input=stdin)
        if actual != expected:
            raise RuntimeError(f"timed output mismatch: {label}, {path}")
    wall = (time.perf_counter_ns() - wall_start) / 1000 / batch
    cpu_end = resource.getrusage(resource.RUSAGE_CHILDREN)
    us = ((cpu_end.ru_utime - cpu_start.ru_utime) +
          (cpu_end.ru_stime - cpu_start.ru_stime)) * 1e6 / batch
    return round(us, 1), round(wall, 1)


def read_csv(path):
    with path.open(newline="") as stream:
        return list(csv.DictReader(stream))


def timing(labels, rounds, cpu, tag, only, min_us):
    os.sched_setaffinity(0, {cpu})
    builds = {}
    for label in labels:
        folder = WORK / "native" / label
        valid = {item["id"] for item in read_csv(folder / "verification.csv")
                 if item["status"] == "PASS"}
        structures = {row["program"]: row for row in read_csv(folder / "structure.csv")}
        builds[label] = (folder, valid, structures)
    randomizer = random.Random(3236)
    data = [row for row in cases() if row["timed"] and (not only or row["id"] in only)]
    results, selection = [], []
    for case in data:
        program, identifier = case["program"], case["id"]
        stdin = bytes.fromhex(case["stdin"])
        expected = (SUITE / f"{identifier}.out").read_bytes()
        command_groups = collections.defaultdict(list)
        for label, (folder, valid, structures) in builds.items():
            if identifier in valid:
                command_groups[structures[program]["binary"]].append(
                    (label, folder / f"{program}.exe"))
        if not command_groups:
            continue
        groups = list(command_groups.values())
        randomizer.shuffle(groups)
        pilot = [measure(entries[0][0], entries[0][1], stdin, expected)[0]
                 for entries in groups]
        maximum = max(pilot)
        include = maximum >= min_us
        selection.append({"id": identifier, "max_pilot_us": maximum,
                          "unique_binaries": len(groups), "included": include})
        if not include:
            continue
        for round_index in range(rounds):
            randomizer.shuffle(groups)
            for order, entries in enumerate(groups, 1):
                label, binary = entries[0]
                cpu_us, wall_us = measure(label, binary, stdin, expected)
                for profile, _ in entries:
                    results.append({"id": identifier, "config": profile, "round": round_index + 1,
                                    "order": order, "measured_as": label,
                                    "cpu_us": cpu_us, "wall_us": wall_us})
        print(tag, identifier, program, len(groups), flush=True)
    write_csv(WORK / f"raw-{tag}.csv.gz", results)
    write_csv(WORK / f"selection-{tag}.csv", selection)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("action", choices=("refs", "verify", "time"))
    cli.add_argument("profiles", nargs="*")
    cli.add_argument("--jobs", type=int, default=4)
    cli.add_argument("--rounds", type=int, default=21)
    cli.add_argument("--cpu", type=int, default=2)
    cli.add_argument("--tag", default="main")
    cli.add_argument("--only", default="")
    cli.add_argument("--min-us", type=float, default=1500)
    args = cli.parse_args()
    stack_cap()
    if args.action == "time":
        timing(args.profiles, args.rounds, args.cpu, args.tag, set(args.only.split(",")) - {""},
               args.min_us)
    else:
        groups = grouped(cases())
        if args.action == "verify":
            for label in args.profiles:
                compile_profile(label, groups, args.jobs)
        else:
            with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
                list(pool.map(reference, groups.items()))


if __name__ == "__main__":
    main()
