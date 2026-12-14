#!/usr/bin/env python3
"""Explore B04 mechanisms locally, then measure frozen families on new programs."""
import argparse
import concurrent.futures
import csv
import gzip
import json
import os
import random
import re
import statistics
import subprocess as sp
from collections import defaultdict

from experiment import PROFILE_FLAGS, measure, run, stack_cap
from prepare import ANTLR, JAVA, REPO, WORK, digest

RUNTIME = REPO / "runtime/runtime.c"
HISTORY = ("R1", "R2", "R3", "R4")
PACKAGES = ("package-conservative", "package-diagnostic", "package-performance")
ENTRIES = {
    "affine": (
        "s=s+a[i]+b[j]+a[i+2];",
        "s=s+a[i]+a[i+1]+a[i+3]; s=s-b[j];",
        "s=s+(a[i]+b[i])*(a[i+1]-b[j]);",
        "s=s+a[i+3]+b[i*2]+b[j];",
        "s=s+a[i]+b[j+1]+a[i*2]*b[j];",
        "s=s+a[i+1]-b[i]+a[i+3]+b[j*2];",
    ),
    "reverse_streams": (
        "s=s+a[i]+b[j]+a[i+1];",
        "s=s+a[i]+b[j]+a[i+3];",
        "s=s+a[i+1]+2*b[j]+a[i+2];",
        "s=s+a[i]+b[j+1]+a[i+2];",
        "s=s+a[i]+b[j]+2*a[i+3];",
        "s=s+a[i+1]+b[j]-a[i+3];",
    ),
    "padded": (
        "s=s+x[row][i]+y[col][i+1];",
        "s=s+x[row][i]*y[col][j]+x[row][i+2];",
        "s=s+x[row][i]+y[col][j]+x[col][i+1];",
        "s=s+x[col][i+3]+y[row][j]+y[col][i];",
        "s=s+x[row][i+1]*y[row][j]+x[col][i];",
        "s=s+x[row][i]+x[col][j]*y[row][i+1];",
        "s=s+x[col][i+2]+y[row][j]*x[row][i+1];",
        "s=s+x[row][i+1]+y[col][j]-x[col][i];",
        "s=y[col][i]*x[row][j]+s+x[col][i+2];",
        "s=s+x[row][i+1]+y[col][j]*x[col][i+2];",
        "s=s+y[row][i+2]+x[col][i]*x[row][j];",
        "s=s+y[col][j]+x[row][i]*y[row][i+1];",
        "s=s+x[row][i+2]+y[col][j]*x[col][i+1];",
        "s=s+y[col][i+1]+x[row][j]-y[row][i];",
        "s=s+x[col][j+1]+x[row][i]*y[col][i+2];",
        "s=s+x[row][i]+y[col][j+2]*x[col][i+1];",
        "s=s+y[col][i+2]+x[row][j]+x[col][i];",
        "s=s+y[row][i]+x[col][j]*y[col][i+3];",
    ),
    "padded_reverse": (
        "s=s+x[row][i]+y[col][j]+x[row][i+2];",
        "s=s+x[col][i]+y[row][j]+x[col][i+3];",
        "s=s+x[row][i+1]+2*y[col][j]+x[row][i+2];",
        "s=s+y[col][i]+x[row][j]+y[col][i+2];",
        "s=s+x[row][i]+y[col][j+1]+2*x[row][i+3];",
        "s=s+x[col][i+1]+y[row][j]-x[col][i+3];",
        "s=s+y[row][i]+x[col][j]+y[row][i+3];",
        "s=s+x[col][i+2]+y[row][j+1]+2*x[col][i];",
        "s=s+x[row][i+1]-y[col][j]+x[row][i+3];",
        "s=s+x[col][i]+y[row][j+1]+x[col][i+2];",
        "s=s+y[row][i+1]+2*x[col][j]-y[row][i+3];",
        "s=s+y[col][i]+x[row][j]+2*y[col][i+2];",
        "s=s+x[row][i]+y[col][j]+x[row][i+3];",
        "s=s+y[row][i+2]+x[col][j+1]+2*y[row][i];",
        "s=s+y[col][i+1]-x[row][j]+y[col][i+3];",
        "s=s+x[row][i+1]+y[col][j+2]+x[row][i+3];",
        "s=s+y[col][i]+x[row][j+1]+2*y[col][i+2];",
        "s=s+x[col][i]+y[row][j]-x[col][i+3];",
    ),
    "recurrence": (
        "a[i]=a[i-1]+b[i]+r; s=s+a[i];",
        "b[i]=a[i-1]+b[i]; a[i]=b[i]*3; s=s+a[i];",
        "a[i]=a[i-1]+b[j]; b[j]=a[i]+r; s=s+b[j];",
        "b[j]=b[j+1]+a[i]+r; a[i]=b[j]*3; s=s+a[i];",
        "a[i]=a[i-1]+b[i]*3; b[i]=a[i]+r; s=s+b[i];",
        "b[j]=a[i]+b[j+1]; a[i]=b[j]+a[i-1]; s=s+a[i];",
    ),
    "repeated_calls": (
        "s=s+dot(a,b,n)+dot(a,c,n-1);",
        "s=s+dot(b,c,n)+dot(a,b,n+1)+dot(c,a,n);",
        "s=s+dot(a,b,n)+dot(a,c,n+1)+dot(b,c,n-1);",
        "s=s+dot(c,b,n-1)+dot(a,c,n)+dot(a,b,n+2);",
        "s=s+dot(a,a,n)+dot(b,c,n+2);",
        "s=s+dot(c,a,n)+dot(b,b,n)+dot(c,b,n-1);",
    ),
    "phase_switch": (
        "if(i<split){a[i]=b[j]+s;}else{b[i]=a[j]-s;}s=s+a[i]+b[i];",
        "if(i%3==0){a[i]=b[i]+s;}else{a[i]=a[i-1]+s;}s=s+a[i];",
        "if(i<=split){s=s+a[i]*b[j];}else{s=s+b[i]*a[j];}a[i]=s+r;",
        "if(i%5<2){a[i]=a[i-1]+r;}else{a[i]=b[j]+s;}s=s+a[i];",
        "if(j<=split){b[j]=a[i]+s;}else{a[i]=b[j]+r;}s=s+a[i]+b[j];",
        "if(i%4==0){a[i]=b[j]+s;}else{a[i]=a[i-1]+r;}s=s+a[i]-b[j];",
    ),
    "scoped_rows": (
        "temp[i]=a[i]+s; s=s+temp[i]; a[i]=s+r;",
        "temp[i]=a[i]+r; if(i<=split){s=s+temp[i];}else{s=s-temp[i];} a[i]=s;",
        "temp[i]=a[i]*3+r; a[i]=temp[i]+s; s=s+a[i];",
        "temp[j]=a[i]-r; s=s+temp[j]*a[j]; a[i]=s;",
        "temp[i]=a[j]+r; a[i]=temp[i]*3+s; s=s+a[i];",
        "temp[j]=a[i]+r; if(j>split){s=s+temp[j];}else{s=s-temp[j];} a[i]=s;",
    ),
    "matrix_tiles": tuple(
        f"left[p][q]=p*r+q; right[p][q]=p+q*{scale}+r;"
        for scale in (2, 3, 4, 5, 7, 9, 11, 13, 17)),
    "mixed_kernels": tuple(
        f"s=s+x[row][i]*{scale}+x[col][j]; y[row][i]=s+y[col][j];"
        for scale in (2, 3, 4, 5, 7, 9)),
}


def straight(body, scope):
    temp = "int temp[2048];" if scope else ""
    return f"""
int a[4096]; int b[4096];
int main0(){{
 int rounds=read(); int n=read(); int d=read();
 int r=0; int s=0; int split=n/2;
 while(r<rounds){{
  {temp}
  a[r%23]=r+s; b[r%19]=r-s;
  int i=1; int j=n+d;
  while(i<n){{ {body} i=i+1; j=j-1; }}
  r=r+1;
 }}
 write(s);write(a[1]);write(b[1]);return 0;
}}
"""


def padded(body, mixed, pitch, input_rows):
    scalar = "int z=0; while(z<3){s=s+x[col][z]+r;z=z+1;}" if mixed else ""
    initialize = """
 int width=read();int u=0;
 while(u<64){int v=0;while(v<width){x[u][v]=read();y[u][v]=read();v=v+1;}u=u+1;}
""" if input_rows else ""
    row_count = 64 if input_rows else 31
    return f"""
int x[64][{pitch}]; int y[64][{pitch}];
int main0(){{
 int rounds=read(); int n=read(); int d=read(); int r=0; int s=0;
 {initialize}
 while(r<rounds){{
   int row=r%{row_count}; int col=(r+d)%{row_count};
   x[row][r%19]=r+s; y[col][r%23]=r-s;
   int i=1; int j=n+d;
   while(i<n){{ {body} i=i+1; j=j-1; }}
   {scalar}
   r=r+1;
 }}
 write(s);write(x[0][0]);write(y[0][1]);return 0;
}}
"""


def calls(body):
    return f"""
int a[4096];int b[4096];int c[4096];
int dot(int a[4096],int b[4096],int n){{
 int i=0;int s=0;while(i<n){{s=s+a[i]*b[i];i=i+1;}}return s;
}}
int main0(){{
 int rounds=read();int n=read();int d=read();int r=0;int s=0;
 while(r<rounds){{
  a[r%n]=s+r; b[r%(n+1)]=a[r%n]+d; c[r%(n+2)]=s-r;
  {body}
  r=r+1;
 }}
 write(s);return 0;
}}
"""


def matrix(body, variant):
    base = f"""
int left[64][64];int right[64][64];int out[64][64];
int main0(){{
 int rounds=read();int n=read();int d=read();int r=0;int s=0;
 int p=0;
 while(p<n){{int q=0;while(q<n){{ {body} q=q+1; }}p=p+1;}}
 while(r<rounds){{
  left[r%n][0]=r+d;
  int i=0;
  while(i<n){{int j=0;while(j<n){{
   int k=0;int sum=0;
   while(k<n){{sum=sum+left[i][k]*right[k][j];k=k+1;}}
   out[i][j]=sum;j=j+1;
  }}i=i+1;}}
  s=s+out[r%n][(r+d)%n];r=r+1;
 }}
 write(s);write(out[0][0]);write(out[n-1][n-1]);return 0;
}}
"""
    if variant == 3:
        # Rectangular iteration domain over the same padded storage.
        return base.replace("int p=0;", "int rows=n+2;int depth=n+3;int p=0;").replace(
            "int i=0;\n  while(i<n)", "int i=0;\n  while(i<rows)").replace(
            "while(k<n)", "while(k<depth)")
    if variant == 4:
        # A nonzero initial row leaves the first output row untouched.
        return base.replace("int i=0;\n  while(i<n)", "int i=1;\n  while(i<n)")
    if variant == 5:
        return """
int left[64][64];int right[64][64];int out[64][64];
int product(int a[64][64],int b[64][64],int c[64][64],int n){
 int i=0;
 while(i<n){int j=0;while(j<n){
  int k=0;int sum=0;while(k<n){sum=sum+a[i][k]*b[k][j];k=k+1;}
  c[i][j]=sum;j=j+1;
 }i=i+1;}
 return c[n-1][n-1];
}
int main0(){
 int rounds=read();int n=read();int d=read();int r=0;int s=0;
 int p=0;while(p<n){int q=0;while(q<n){
  left[p][q]=p+q;right[p][q]=p-q;q=q+1;
 }p=p+1;}
 while(r<rounds){left[r%n][0]=r+d;s=s+product(left,right,out,n);r=r+1;}
 write(s);write(out[0][0]);return 0;
}
"""
    if variant == 6:
        return base.replace("int p=0;", "int rows=n+1;int p=0;").replace(
            "int i=0;\n  while(i<n)", "int i=0;\n  while(i<rows)")
    if variant == 7:
        return base.replace("int i=0;\n  while(i<n)", "int i=2;\n  while(i<n)")
    if variant == 8:
        return base.replace("int p=0;", "int depth=n+1;int p=0;").replace(
            "while(k<n)", "while(k<depth)").replace("left[r%n][0]=r+d;",
                                                  "right[0][r%n]=r-d;")
    return base


def source(family, body, index, input_rows):
    if family in {"padded", "padded_reverse", "mixed_kernels"}:
        pitch = (131, 193, 321)[(index - 12) % 3] if index >= 12 and not input_rows else 257
        return padded(body, family == "mixed_kernels", pitch, input_rows)
    if family == "repeated_calls":
        return calls(body)
    if family == "matrix_tiles":
        return matrix(body, index)
    return straight(body, family == "scoped_rows")


def write(path, rows):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "wt", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def compile_source(folder, profile, spl):
    if profile == "C-O0":
        destination = folder / profile
        run(["clang-19", "-O0", "-fwrapv", folder / "reference.c", RUNTIME, "-o", destination])
        return destination
    ll = folder / (profile + ".ll")
    destination = folder / profile
    origin, flags = PROFILE_FLAGS.get(profile, (profile, []))
    if profile == "R4-matrix-off":
        origin, flags = "R4", ["-Dp6.matrix.optimize=false"]
    jar = WORK / origin / "target/project.jar"
    try:
        ir = run([JAVA, "-XX:ActiveProcessorCount=1", *flags, "-cp", f"{jar}:{ANTLR}", "Main",
                  "--emit-ir", spl])
        ll.write_bytes(ir)
        run(["opt-19", "-passes=verify", "-disable-output", ll])
        run(["clang-19", "-O0", ll, RUNTIME, "-o", destination])
    except sp.CalledProcessError as failure:
        (folder / (profile + ".error")).write_bytes(failure.stderr)
        return None
    return destination


def build(sweep, family, index, labels, input_rows):
    folder = sweep / f"{family}-{index}"
    folder.mkdir(parents=True, exist_ok=True)
    spl = folder / "program.spl"
    program = source(family, ENTRIES[family][index], index, input_rows)
    spl.write_text(program)
    c = folder / "reference.c"
    c.write_text("int read(void); int write(int);\n" + program)
    reference = folder / "reference"
    run(["clang-19", "-O1", "-fwrapv", c, RUNTIME, "-o", reference])
    commands = {label: compile_source(folder, label, spl) for label in labels}
    return family, index, folder, reference, commands


def verify(reference, commands, stdin):
    expected = run([reference], input=stdin)
    status = {}
    for label, command in commands.items():
        if command is None:
            status[label] = "VERIFIER_OR_BUILD"
            continue
        try:
            actual = sp.run([command], input=stdin, capture_output=True, timeout=8)
            status[label] = ("EXIT" if actual.returncode else
                             "PASS" if actual.stdout == expected else "OUTPUT")
        except sp.TimeoutExpired:
            status[label] = "TIMEOUT"
    return expected, status


def evaluate(jobs, rounds, holdout, cpu, sizes, width):
    os.sched_setaffinity(0, {cpu})
    rng = random.Random(60426)
    summary, raw, shapes = [], [], []
    for family, index, folder, reference, commands in jobs:
        groups = defaultdict(list)
        hashes = {}
        for label, command in commands.items():
            if command is None:
                continue
            identity = digest(command.read_bytes())
            hashes[label] = identity
            if label == "C-O0":
                continue
            ir = (folder / (label + ".ll")).read_text()
            shapes.append(dict(family=family, program=index, profile=label, binary=identity,
                               ptr_phi=ir.count("phi ptr"), gep=ir.count("getelementptr"),
                               vectors=len(re.findall(r"<\d+ x i32>", ir)),
                               ptrtoint=ir.count("ptrtoint")))
        for n in sizes:
            d = 5 if holdout else 3
            repeats = max(400, 4600000//(n**3)) if family=="matrix_tiles" else 2400000//n
            header = f"{repeats} {n} {d}"
            if width:
                values = random.Random(8000 + width + index * 61 + n)
                grid = " ".join(str(values.randint(-40, 40)) for _ in range(128 * width))
                header = f"{header} {width}\n{grid}"
            stdin = (header + "\n").encode()
            expected, validated = verify(reference, commands, stdin)
            groups.clear()
            for label, flag in validated.items():
                if flag == "PASS":
                    groups[hashes[label]].append(label)
                else:
                    summary.append(dict(family=family, program=index, trips=n, profile=label,
                                        status=flag, median_us="", min_us="", max_us=""))
            equivalent = list(groups.values())
            timings = defaultdict(list)
            for trial in range(rounds):
                rng.shuffle(equivalent)
                for order, group in enumerate(equivalent, 1):
                    label = group[0]
                    cpu_us, wall_us = measure(label, commands[label], stdin, expected)
                    for version in group:
                        timings[version].append(cpu_us)
                        raw.append(dict(family=family, program=index, trips=n, profile=version,
                                        round=trial+1, order=order, measured_as=label,
                                        cpu_us=cpu_us, wall_us=wall_us))
            for label, values in timings.items():
                summary.append(dict(family=family, program=index, trips=n, profile=label,
                                    status="PASS", median_us=statistics.median(values),
                                    min_us=min(values), max_us=max(values)))
        print(family, index, flush=True)
    return summary, raw, shapes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("screen", "holdout", "confirm", "qualify", "replicate",
                                         "audit", "blend"))
    parser.add_argument("--families", nargs="+", choices=sorted(ENTRIES))
    parser.add_argument("--rounds", type=int)
    parser.add_argument("--cpu", type=int, default=2)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--sizes", type=int, nargs="+")
    parser.add_argument("--tag")
    parser.add_argument("--matrix-ablation", action="store_true")
    parser.add_argument("--c-baseline", action="store_true")
    parser.add_argument("--input-width", type=int)
    parser.add_argument("--profiles", nargs="+", help="Measure selected isolated builds")
    args = parser.parse_args()
    stack_cap()
    if args.stage != "screen" and not args.families:
        parser.error("freeze the selected families from screening before verification")
    families = args.families or sorted(ENTRIES)
    indexes = {"holdout": range(3, 6), "qualify": range(6, 9),
               "replicate": range(9, 12), "audit": range(12, 15),
               "blend": range(15, 18)}.get(args.stage, range(3))
    if any(max(indexes) >= len(ENTRIES[family]) for family in families):
        parser.error("one or more selected families do not have a third set of programs")
    labels = HISTORY if args.stage == "screen" else (*HISTORY, "R0", *PACKAGES)
    if args.profiles:
        labels = tuple(args.profiles)
    if args.matrix_ablation:
        labels = (*labels, "R4-matrix-off")
    if args.c_baseline:
        labels = (*labels, "C-O0")
    if any(not re.fullmatch(r"[A-Za-z0-9_-]+", profile) for profile in labels):
        parser.error("profile names may only contain letters, digits, underscores and hyphens")
    rounds = args.rounds or (7 if args.stage == "screen" else 31)
    sizes = args.sizes or ((7, 15, 31) if args.stage == "holdout" else (5, 11, 23))
    if any(not 3 <= size <= 60 for size in sizes):
        parser.error("test sizes must be between 3 and 60")
    if args.input_width and (not 1 <= args.input_width <= 257
                             or set(families) - {"padded", "padded_reverse"}):
        parser.error("input matrices require padded families and width from 1 through 257")
    folder = WORK / ("b04-rebuild-" + (args.tag or args.stage))
    folder.mkdir(parents=True, exist_ok=True)
    manifest = dict(stage=args.stage, families=families, rounds=rounds, cpu=args.cpu,
                    indexes=list(indexes), labels=labels, sizes=list(sizes),
                    input_width=args.input_width)
    (folder / "selection.json").write_text(json.dumps(manifest, indent=2)+"\n")
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        jobs = list(pool.map(lambda pair: build(folder, *pair, labels, bool(args.input_width)),
                             ((fa, idx) for fa in families for idx in indexes)))
    later_stage = args.stage != "screen" and args.stage != "confirm"
    summary, raw, shapes = evaluate(jobs, rounds, later_stage, args.cpu, sizes, args.input_width)
    write(folder / "summary.csv", summary)
    write(folder / "timing.csv.gz", raw)
    write(folder / "structure.csv", shapes)


if __name__ == "__main__":
    main()
