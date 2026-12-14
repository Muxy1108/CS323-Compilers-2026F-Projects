#!/usr/bin/env python3
"""Create a local submission and prove it reproduces measured IR."""
import argparse
import json
import resource
import shutil
import subprocess as sp
import tempfile
from pathlib import Path

from experiment import SUITE, cases
from prepare import ANTLR, HERE, JAVA, WORK, build, create, digest


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("role", choices=("performance", "conservative", "diagnostic"))
    cli.add_argument("measured")
    cli.add_argument("modules", nargs="+")
    args = cli.parse_args()
    tree = create(f"package-{args.role}", "R1", args.modules)
    build(tree)
    sp.run(["make", "handin"], check=True, cwd=tree)
    source_zip = tree / "submission.zip"
    target = HERE / "candidates" / f"v5-{args.role}.zip"
    target.parent.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="package-check-", dir=WORK) as name:
        stage = Path(name)
        for file in ("Makefile", "SplLexer.g4", "oj-compile.sh"):
            shutil.copy(tree / file, stage / file)
        for directory in ("runtime", "scripts"):
            shutil.copytree(tree / directory, stage / directory)
        main = "src/main/java/Main.java"
        (stage / main).parent.mkdir(parents=True)
        shutil.copy(tree / main, stage / main)
        with (target.parent / f"{args.role}-oj-compile.log").open("wb") as log:
            sp.run(["bash", "oj-compile.sh", source_zip, ANTLR], cwd=stage, check=True,
                   stdout=log, stderr=sp.STDOUT)
        lint = tree / "target/lint"
        # Put only Batch.class on the helper classpath. All compiler classes come from
        # the jar produced by the stock OJ entry point.
        helper = stage / "helper"
        helper.mkdir()
        shutil.copy(lint / "Batch.class", helper)
        sources = sorted({row["program"] for row in cases()})
        command = [JAVA, "-XX:ActiveProcessorCount=1", "-cp",
                   f"{stage / 'project.jar'}:{ANTLR}:{helper}", "Batch",
                   *(SUITE / (program + ".spl") for program in sources)]
        sp.run(command, cwd=stage, check=True, capture_output=True, timeout=90)
        measured = WORK / "native" / args.measured
        for program in sources:
            output = program + ".spl.ll"
            if (measured / output).read_bytes() != (stage / output).read_bytes():
                raise RuntimeError(f"packaged IR differs for {args.role}/{program}")
        tail = stage / "tail_recursion_example.spl.ll"
        executable = stage / "tail"
        sp.run(["clang-19", "-O0", tail, stage / "runtime/runtime.c", "-o", executable],
               check=True, capture_output=True)
        example = next(row for row in cases() if row["program"] == "tail_recursion_example")
        actual = sp.check_output([executable], input=bytes.fromhex(example["stdin"]), timeout=20)
        if actual != (SUITE / f'{example["id"]}.out').read_bytes():
            raise RuntimeError("tail-recursion package smoke output differs")
    shutil.copy(source_zip, target)
    manifest = json.loads((tree / "experiment.json").read_text())
    manifest.update({"measured_as": args.measured, "sha256": digest(target.read_bytes()),
                     "oj_emitted_ir_identical_programs": len(sources),
                     "tail_recursion_smoke_stack_bytes": resource.getrlimit(resource.RLIMIT_STACK)[0]})
    target.with_suffix(".json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(target, manifest["sha256"])


if __name__ == "__main__":
    main()
