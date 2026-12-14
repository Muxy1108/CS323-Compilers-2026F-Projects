#!/usr/bin/env python3
"""Construct isolated experiments from the archived submissions and source patches."""
import argparse
import hashlib
import io
import json
import os
import shutil
import subprocess as sp
import tarfile
import tempfile
from pathlib import Path
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
BASE = "96b7dbc"
IDENTITIES = {
    "R0": ("ad5b25f", "submission_v0.zip"),
    "R1": ("ad5b25f", "submission_v1.zip"),
    "R2": ("1f1b747", "submission_V2.zip"),
    "R3": ("ad6feed", "submission_v3.zip"),
    "R4": ("96b7dbc", "submission_v4.zip"),
}
FRAMEWORK = ("Makefile", "SplLexer.g4", "runtime", "scripts", "oj-compile.sh",
             "src/main/java/Main.java", "testcases")
WORK = Path(os.environ.get("V5_WORK", "/tmp/v5-incremental")).resolve()
ANTLR = Path(os.environ.get("ANTLR_JAR", "/tmp/antlr.jar")).resolve()
JAVA = os.environ.get("JAVA", "java")
JAVAC = os.environ.get("JAVAC", "javac")


def git(*args):
    return sp.check_output(["git", "-C", REPO, *args])


def digest(data):
    return hashlib.sha256(data).hexdigest()


def get_members(archive):
    with ZipFile(io.BytesIO(archive)) as z:
        return {name: digest(z.read(name)) for name in sorted(z.namelist())
                if not name.endswith("/")}


def provenance():
    results = {}
    for label, (commit, name) in IDENTITIES.items():
        blob = f"{commit}:{name}"
        archive = git("show", blob)
        members = get_members(archive)
        comparison = {}
        for ref in (commit, "HEAD"):
            files = git("ls-tree", "-r", "--name-only", ref, "--", "Splc.g4",
                        "src/main/java/impl").decode().splitlines()
            tree = {file: digest(git("show", f"{ref}:{file}")) for file in files
                    if file == "Splc.g4" or file.endswith(".java")}
            comparison[ref] = sorted(key for key in members.keys() | tree.keys()
                                     if members.get(key) != tree.get(key))
        results[label] = {
            "commit": git("rev-parse", commit).decode().strip(), "archive": name,
            "git_blob": git("rev-parse", blob).decode().strip(),
            "archive_sha256": digest(archive),
            "working_archive_matches": (REPO / name.lower()).read_bytes() == archive,
            "members": members, "different_from_source_tree": comparison,
        }
    results["environment"] = {
        "framework_commit": git("rev-parse", BASE).decode().strip(),
        "framework_tree": git("ls-tree", "-r", BASE, "--", *FRAMEWORK).decode().splitlines(),
        "antlr_sha256": digest(ANTLR.read_bytes()),
        "clang": sp.check_output(["clang-19", "--version"], text=True).strip(),
        "opt": sp.check_output(["opt-19", "--version"], text=True).strip(),
        "java": sp.check_output([JAVA, "-version"], stderr=sp.STDOUT, text=True).strip(),
        "javac": sp.check_output([JAVAC, "-version"], stderr=sp.STDOUT, text=True).strip(),
        "cpu": next(line for line in Path("/proc/cpuinfo").read_text().splitlines()
                    if line.startswith("model name")),
        "cpu_affinity": sorted(os.sched_getaffinity(0)),
        "native_commands": {
            "link": "clang-19 -O0 program.ll runtime/runtime.c -o program",
            "assembly": "clang-19 -O0 -S program.ll -o program.s",
            "verify": "opt-19 -passes=verify -disable-output program.ll",
        },
    }
    return results


def create(label, origin, modules):
    destination = WORK / label
    if destination.exists():
        manifest = json.loads((destination / "experiment.json").read_text())
        if (manifest["origin"], manifest["modules"]) != (origin, modules):
            raise ValueError(f"existing experiment differs: {destination}")
        current = {name: digest((HERE / "patches" / f"{name}.patch").read_bytes())
                   for name in modules}
        if manifest["patch_sha256"] != current:
            raise ValueError(f"patches changed; choose a fresh destination: {destination}")
        return destination

    WORK.mkdir(exist_ok=True, parents=True)
    commit, archive = IDENTITIES[origin]
    with tempfile.TemporaryDirectory(prefix=".prepare-", dir=WORK) as name:
        temp = Path(name)
        tree = temp / "tree"
        tree.mkdir()
        with tarfile.open(fileobj=io.BytesIO(git("archive", BASE, *FRAMEWORK))) as tf:
            tf.extractall(tree, filter="data")
        shutil.copytree(REPO / "examples", tree / "examples")
        package = tree / "origin.zip"
        package.write_bytes(git("show", f"{commit}:{archive}"))
        sp.run(["python3", tree / "scripts/install_submission.py", package, tree], check=True)
        patches = {}
        for module in modules:
            patch = HERE / "patches" / f"{module}.patch"
            patches[module] = digest(patch.read_bytes())
            sp.run(["git", "apply", "--whitespace=nowarn", patch], check=True, cwd=tree)
        sources = [tree / "Splc.g4", *sorted((tree / "src/main/java/impl").rglob("*.java"))]
        options = tree / "src/main/java/impl/OptimizationOptions.java"
        manifest = {
            "origin": origin, "modules": modules, "patch_sha256": patches,
            "origin_sha256": digest(package.read_bytes()),
            "source_sha256": {str(path.relative_to(tree)): digest(path.read_bytes())
                              for path in sources},
            "options_source": options.read_text() if options.exists() else None,
        }
        (tree / "experiment.json").write_text(json.dumps(manifest, indent=2) + "\n")
        tree.rename(destination)
    return destination


def build(tree):
    log = tree / "build.log"
    with log.open("wb") as stream:
        sp.run(["make", "test", f"ANTLR_JAR={ANTLR}", f"JAVA={JAVA}", f"JAVAC={JAVAC}",
                f"PYTHON=python3 {HERE / 'test_python.py'}"],
               check=True, cwd=tree, stdout=stream, stderr=sp.STDOUT)
        sources = sorted((*tree.glob("src/main/java/**/*.java"),
                          *tree.glob("target/generated/**/*.java")))
        sp.run([JAVAC, "--release", "17", "-Xlint:all", "-Werror", "-encoding", "UTF-8",
                "-cp", ANTLR, "-d", tree / "target/lint", *sources,
                REPO / "benchmarks/b04/Batch.java"],
               check=True, cwd=tree, stdout=stream, stderr=sp.STDOUT)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("label")
    parser.add_argument("modules", nargs="*")
    parser.add_argument("--origin", choices=IDENTITIES, default="R1")
    parser.add_argument("--prepare-only", action="store_true")
    args = parser.parse_args()
    if args.label == "provenance":
        print(json.dumps(provenance(), indent=2))
        return
    tree = create(args.label, args.origin, args.modules)
    if not args.prepare_only:
        build(tree)
    print(tree)


if __name__ == "__main__":
    main()
