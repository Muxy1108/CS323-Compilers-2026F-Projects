import json
import os
import subprocess as sp
from pathlib import Path

ROOT = Path("/tmp/b04-ir-asm-forensics-20261213")
CASES = ROOT / "artifacts" / "cases"
BIN = ROOT / "artifacts" / "bin"
TRACE_JARS = ROOT / "artifacts" / "instrumented-jars"
RUNTIME = Path("/home/muxy/code/CS323-Compilers-2026F-Projects/runtime/runtime.c")
ANTLR = Path("/tmp/antlr.jar")
JAVA = "java"
OPT = "opt-19"
CLANG = "clang-19"

manifest = json.loads((CASES / "manifest.json").read_text())
logs = ROOT / "logs"
commands = []

def run(command, **kwargs):
    commands.append(" ".join(map(str, command)))
    return sp.run(command, check=True, **kwargs)

for case in manifest:
    name = case["name"]
    source = Path(case["source"])
    input_text = (CASES / f"{name}.stdin").read_text()
    expected = None
    ref_source = source.read_text()
    if name.startswith("overlap_"):
        ref_source = ref_source.replace("transform(a,a[1],", "transform(a,&a[1],")
    ref = ROOT / "artifacts" / "reference" / name
    ref.parent.mkdir(parents=True, exist_ok=True)
    run([CLANG, "-O1", "-fwrapv", "-x", "c", "-", "-o", ref],
        input=(RUNTIME.read_text() + ref_source).encode(),
        stdout=sp.PIPE, stderr=sp.PIPE)
    expected = run([ref], input=input_text.encode(), stdout=sp.PIPE).stdout
    (ref.parent / f"{name}.stdout").write_bytes(expected)

    for version in ("v1", "v2", "v3"):
        final_dir = ROOT / "artifacts" / "ir" / "final" / name
        asm_dir = ROOT / "artifacts" / "asm" / name
        exe_dir = ROOT / "artifacts" / "executables" / name
        trace_dir = ROOT / "artifacts" / "trace" / name / version
        for directory in (final_dir, asm_dir, exe_dir, trace_dir):
            directory.mkdir(parents=True, exist_ok=True)

        production = BIN / f"{version}.jar"
        instrumented = TRACE_JARS / f"{version}-trace.jar"
        classpath = f"{production}:{ANTLR}"
        emitted = run([JAVA, "-XX:ActiveProcessorCount=1", "-cp", classpath,
                       "Main", "--emit-ir", str(source)],
                      stdout=sp.PIPE, stderr=sp.PIPE).stdout
        final_ll = final_dir / f"{version}.ll"
        final_ll.write_bytes(emitted)
        run([OPT, "-passes=verify", "-disable-output", str(final_ll)],
            stdout=sp.PIPE, stderr=sp.PIPE)

        trace_classpath = f"{instrumented}:{ANTLR}"
        traced = run([JAVA, "-XX:ActiveProcessorCount=1",
                      f"-Dp6.trace.dir={trace_dir}",
                      f"-Dp6.trace.name={name}-{version}",
                      "-cp", trace_classpath, "Main", "--emit-ir", str(source)],
                     stdout=sp.PIPE, stderr=sp.PIPE).stdout
        if traced != emitted:
            (trace_dir / "FINAL-MISMATCH.ll").write_bytes(traced)
            raise RuntimeError(f"trace changed final IR: {name} {version}")

        asm = asm_dir / f"{version}.s"
        run([CLANG, "-Wno-override-module", "-O0", "-S", str(final_ll), "-o", str(asm)],
            stdout=sp.PIPE, stderr=sp.PIPE)
        exe = exe_dir / version
        run([CLANG, "-Wno-override-module", "-O0", str(final_ll), str(RUNTIME), "-o", str(exe)],
            stdout=sp.PIPE, stderr=sp.PIPE)
        actual = run([exe], input=input_text.encode(), stdout=sp.PIPE).stdout
        if actual != expected:
            raise RuntimeError(f"output mismatch: {name} {version}: {actual!r} != {expected!r}")

(ROOT / "artifacts" / "compile-commands.txt").write_text("\n".join(commands) + "\n")
print(f"compiled {len(manifest)} cases x 3 versions")
