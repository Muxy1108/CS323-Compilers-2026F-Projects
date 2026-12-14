#!/usr/bin/env python3
"""Measure new local B04 mechanisms across submitted archives and v5 packages."""
import csv
import gzip
import os
import random
import statistics
import subprocess
from collections import defaultdict

from experiment import RUNTIME, measure, run, stack_cap
from prepare import ANTLR, HERE, JAVA, WORK

PROFILES = ("R1", "R2", "R3", "R4", "package-conservative",
            "package-diagnostic", "package-performance")
TRIPS = (5, 11, 29, 113)
PROGRAMS = {
    "overlapping_forward": """
int data[4096]; int buffer[4096];
int step(int a[4096],int b[4096],int n,int seed){
    int i=0; int s=0;
    while(i<n){b[i]=a[i]*3+seed; s=s+b[i]; i=i+1;} return s;
}
int main0(){
    int rounds=read(); int n=read(); int d=read(); int r=0; int s=0;
    while(r<rounds){s=s+step(data,data[d],n,r);r=r+1;}
    write(s);write(data[n+d-1]);return 0;
}
""",
    "overlapping_backward": """
int data[4096];
int step(int a[4096],int b[4096],int n,int seed){
    int j=n-1; int s=0;
    while(j>=0){b[j]=a[j]*3+seed; s=s+b[j]; j=j-1;} return s;
}
int main0(){
    int rounds=read(); int n=read(); int d=read(); int r=0; int s=0;
    while(r<rounds){s=s+step(data[d],data,n,r);r=r+1;}
    write(s);write(data[0]);return 0;
}
""",
    "affine_gather": """
int a[4096];int b[4096];
int main0(){
    int rounds=read();int n=read();int d=read();int r=0;int s=0;int t=0;
    while(r<rounds){
        int i=1; b[r%29]=r+s;
        while(i<n){s=s+a[i*2+d]+b[i+1]; t=t+b[i-1]-a[i*2];i=i+1;}
        a[r%29]=s+t; r=r+1;
    }
    write(s);write(t);return 0;
}
""",
    "record_stride": """
struct Item {int x;int y;int z;};
struct Item a[4096];int b[4096];
int main0(){
    int rounds=read();int n=read();int d=read();int r=0;int s=0;
    while(r<rounds){
        int i=0;
        while(i<n){
            int j=i*d;int x=a[j].x+b[j+1]+r;
            if(i%3==0){a[j].z=a[j].y+x;}else{a[j].y=a[j].z-x;}
            b[j]=a[j].y+s; s=s+a[j].z+b[j]; a[j].x=x;
            i=i+1;
        }
        r=r+1;
    }
    write(s);write(b[(n-1)*d]);return 0;
}
""",
    "row_recurrence": """
int a[128][128];int b[128][128];
int main0(){
    int rounds=read();int n=read();int d=read();int r=0;int s=0;
    while(r<rounds){
        int row=(r%61)+1;int i=1;
        while(i<n){
            int p=i+d;
            a[row][i]=a[row][i-1]+b[row-1][p]+r;
            b[row][p]=a[row][i]*3+s;
            s=s+b[row][p]; i=i+1;
        }
        r=r+1;
    }
    write(s);write(a[1][n-1]);return 0;
}
""",
}


def write(path, rows):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "wt", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def compile_program(folder, label, spl):
    project = WORK / label / "target/project.jar"
    ir = folder / (label + ".ll")
    ir.write_bytes(run([JAVA, "-cp", f"{project}:{ANTLR}", "Main", "--emit-ir", spl]))
    run(["opt-19", "-passes=verify", "-disable-output", ir])
    binary = folder / label
    run(["clang-19", "-O0", ir, RUNTIME, "-o", binary])
    return binary


def main():
    os.sched_setaffinity(0, {int(os.environ.get("B04_CPU", "2"))})
    stack_cap()
    root = WORK / "b04-calibration"
    root.mkdir(parents=True, exist_ok=True)
    all_rows, summary = [], []
    rng = random.Random(4026)
    for name, source in PROGRAMS.items():
        folder = root / name
        folder.mkdir(exist_ok=True)
        spl = folder / "program.spl"
        spl.write_text(source)
        c = folder / "reference.c"
        c.write_text("int read(void); int write(int);\n" + source.replace(
            "data,data[d]", "data,&data[d]").replace(
            "data[d],data", "&data[d],data"))
        reference = folder / "reference"
        run(["clang-19", "-O1", "-fwrapv", c, RUNTIME, "-o", reference])
        binaries = {label: compile_program(folder, label, spl) for label in PROFILES}
        for trips in TRIPS:
            inputs = f"{max(12000, 3000000 // trips)} {trips} 3\n"
            stdin = inputs.encode()
            expected = run([reference], input=stdin)
            valid = []
            for label, binary in binaries.items():
                try:
                    output = run([binary], input=stdin)
                    status = "PASS" if output == expected else "OUTPUT"
                except (subprocess.CalledProcessError, subprocess.TimeoutExpired) as failure:
                    status = type(failure).__name__
                if status == "PASS":
                    valid.append(label)
                else:
                    summary.append(dict(program=name, trips=trips, profile=label,
                                        verification=status, median_us="", min_us="", max_us=""))
            timings = defaultdict(list)
            for trial in range(31):
                rng.shuffle(valid)
                for order, label in enumerate(valid, 1):
                    cpu, wall = measure(label, binaries[label], stdin, expected)
                    timings[label].append(cpu)
                    all_rows.append(dict(program=name, trips=trips, input=inputs.strip(),
                                         profile=label, round=trial+1, order=order,
                                         cpu_us=cpu, wall_us=wall))
            for label in valid:
                values = timings[label]
                summary.append(dict(program=name, trips=trips, profile=label, verification="PASS",
                                    median_us=statistics.median(values), min_us=min(values),
                                    max_us=max(values)))
            print(name, trips, len(valid), flush=True)
    destination = HERE / "evidence"
    write(destination / "b04-calibration.csv", summary)
    write(destination / "b04-calibration-raw.csv.gz", all_rows)


if __name__ == "__main__":
    main()
