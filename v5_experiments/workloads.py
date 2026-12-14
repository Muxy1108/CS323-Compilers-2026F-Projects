"""Unified SPL workloads and independent reference inputs."""
import csv
import importlib.util
import json
import os
from collections import defaultdict
from pathlib import Path

from prepare import REPO, HERE, digest


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, REPO / path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def widened():
    yield "B01", "recursive_effect", """
int out[4];
int recur(int n,int s){if(n<=0){return s;}return recur(n-1,s*3+n);}
int choose(int n,int c){if(n%3==0){out[1]=out[1]+1;return n+c+out[1];}
return n-c;}
int chain(int n,int c){return choose(n,c)+recur(n%11,c);}
int main0(){int n=read();int c=read();int i=0;int s=0;
while(i<n){s=s+chain(i,c)+chain(i,7);i=i+1;}write(s);write(out[1]);return 0;}
""", ["240000 -9", "590000 47", "0 7"]
    yield "B02", "dynamic_scalar", """
int main0(){int n=read();int seed=read();int i=0;int j=3;int s=seed;
while(i<n){if(i%5<2){s=s+j*seed;}else{s=s-j+seed;} i=i+1;j=j+3;}
write(s);write(j);return 0;}
""", ["4500000 97", "5300001 -2147483648", "0 4", "1 5"]
    yield "B03", "symbolic_calls", """
struct P {int x;int y;};
struct P a[512]; struct P b[512];
int g[513];
struct P pair(int x,int y){struct P p;p.x=x;p.y=y;return p;}
int mutate(int v[512],int i,int value){v[i]=value;return value;}
int worker(int x[512],int y[512],int n,int t){int i=0;int s=0;
while(i<n){int j=(i*13)%511;int k=(j+7)%511; x[j]=i+t;
if(i%2==0){x[k]=i-t;}else{x[k]=i+t*2;} y[k]=x[j]+x[k];
s=s+x[j]+y[k];mutate(x,j,s);s=s+x[j];i=i+1;}return s;}
int main0(){int n=read();int mode=read();int s=0;int i=0;
while(i<n){int j=i%511;a[j]=pair(i,i+1);b[j]=pair(a[j].x,i*3);
s=s+b[j].x+a[j].y;i=i+1;}
if(mode==0){s=s+worker(g,g,n,s);}else{s=s+worker(g,g[1],n,s);}
write(s);write(g[0]);write(g[511]);return 0;}
""", ["1300000 0", "1600001 1", "0 0", "1 1"]
    yield "B04", "tensor_triangular", """
int a[32][32][96];int b[32][32][96];
int main0(){int reps=read();int m=read();int n=read();int p=read();
int r=0;int s=0;
while(r<reps){int i=0;
while(i<m){int j=0;while(j<n && j<=i){int k=p-1;
while(k>=0){a[i][j][k]=a[i][j][k]+i+j+k+r;
b[j][i][k]=a[i][j][k]*3;
s=s+b[j][i][k]; k=k-2;}j=j+1;}i=i+1;}r=r+1;}
write(s);write(a[0][0][p-1]);return 0;}
""", ["350 23 19 91", "12500 11 7 5", "1000 3 2 95", "0 1 1 1"]
    yield "B04", "stencil_rect", """
int a[132][134];int b[132][134];int c[132][134];
int main0(){int t=read();int m=read();int n=read();int r=0;int s=0;
while(r<t){int i=1;
while(i<m){int j=1;while(j<n){
int v=a[i-1][j]+a[i][j-1]+a[i][j+1]+a[i+1][j]+r;
b[j][i]=v; c[i][j]=b[j][i]*3;
if((i+j)%3==0){a[i][j]=c[i][j]-r;}else{a[i][j]=v+s;}
s=s+c[i][j];j=j+1;}i=i+1;}r=r+1;}
write(s);write(a[m-1][n-1]);return 0;}
""", ["200 120 123", "6000 116 7", "1700 8 127", "1 2 2"]
    yield "B04", "records_stride_call", """
struct Cell {int a;int b;int c;};struct Cell cells[8192];int state[8192];
int touch(int x,int y){if(x%7>2){return x*3+y;}return x-y*2;}
int main0(){int rounds=read();int n=read();int step=read();int r=0;int s=0;
while(r<rounds){int i=n-1;while(i>=0){
int a=touch(i,r);int b=touch(s,i);
cells[i].a=cells[i].a+a;cells[i].b=b;
if(i%4==0){cells[i].c=state[i]+cells[i].a;}else{cells[i].c=b-a;}
state[i]=cells[i].c; s=s+state[i];i=i-step;}r=r+1;}
write(s);write(cells[n-1].a);return 0;}
""", ["1000 7603 3", "170000 29 4", "0 1 1"]
    yield "B04", "scope_edge", """
int main0(){int n=read();int m=read();int i=0;int s=0;
while(i<n){
 if(i%2==0){int tmp[350000];int x=i%31;tmp[x]=s+i;
   if(i==m){write(tmp[x]);return 0;}s=tmp[x];}
 else {int other[131072];int y=i%53;other[y]=s-i;s=other[y];}
 i=i+1;
}write(s);return 0;}
""", ["121 -1", "311 64", "0 -1", "1 0"]
    yield "B04", "offset_wrap", """
int a[128];
int main0(){int n=read();int starting=read();int i=starting;int j=0;int s=0;
while(j<n){int k=i-starting; a[k]=j*3;s=s+a[k];i=i+1;j=j+1;}
write(s);write(i);return 0;}
""", ["17 2147483644", "0 2147483647", "1 2147483647", "8 -2147483648"]
    yield "B05", "signed_arithmetic", """
int main0(){int n=read();int x=read();int d=read();int s=0;int i=0;
while(i<n){int u=x+(i*37);int w=(u*9+11)-(u*7-5);
s=s+(u/7)+(u%11)+(u/d)+(u%d)+(w*5+u)-(u*2);i=i+1;}
write(s);return 0;}
""", ["2400000 -2147483648 13", "3100000 2147483647 -17", "1 -2147483648 5", "0 1 3"]


def main():
    from prepare import WORK
    os.chdir(REPO)
    # v3/run.py imports the existing generic generator and provides the category map.
    old = load_module("v3_bench", "benchmarks/v3/run.py")
    existing = {name: (source, inputs) for name, source, inputs in old.cases()}
    category = {name: group for group, cases in old.CLASS.items() for name in cases.split()}
    root = WORK / "suite"
    root.mkdir(parents=True, exist_ok=True)
    cases = {}
    sources = {}

    def add(name, text, values, group, family, timed, reference=None, expected=None):
        source_key = digest(text.encode())
        program = sources.setdefault(source_key, name)
        if program == name:
            (root / (name + ".spl")).write_text(text)
        if reference is None:
            reference = text.replace("transform(a,a[1],", "transform(a,&a[1],").replace(
                "worker(g,g[1],", "worker(g,&g[1],").replace("(x^32)", "__spl_pow(x,32)").replace(
                "(x^17)", "__spl_pow(x,17)").replace(
                "s=s+chain(i,c)+chain(i,7);", "int u=chain(i,c); int v=chain(i,7); s=s+u+v;")
        for value in values:
            stdin = value if isinstance(value, bytes) else (value + "\n").encode()
            key = program, stdin.hex()
            if key not in cases:
                cases[key] = dict(program=program, category=group, aliases=[], families=[],
                                  timed=False, stdin=stdin.hex(), c=reference, expected=None)
            item = cases[key]
            if name not in item["aliases"]:
                item["aliases"].append(name)
            if family not in item["families"]:
                item["families"].append(family)
            item["timed"] |= timed
            if expected is not None:
                item["expected"] = expected.hex()
            if timed:
                item["category"] = group

    for name, (source, inputs) in existing.items():
        add(name, source, inputs, category[name], "35-program", True)

    for fixture in sorted((REPO / "examples").glob("*.spl")):
        add(fixture.stem + "_example", fixture.read_text(),
            [fixture.with_suffix(".stdin").read_bytes()], category.get(fixture.stem, "B03"),
            "examples", False, expected=fixture.with_suffix(".stdout").read_bytes())

    forensic = REPO / "forensics/b04_20261213"
    historical = defaultdict(set)
    with (forensic / "timings.csv").open() as stream:
        for row in csv.DictReader(stream):
            historical[row["name"]].add(row["input"])
    for name, values in sorted(historical.items()):
        # Source in the archived suite is retained even when it differs from examples.
        path = forensic / "artifacts/v1" / (name + ".spl")
        add(name + "_forensic", path.read_text(), sorted(values), category.get(name, "B04"),
            "32-program-forensic", False)

    cross = forensic / "crosscheck/cases"
    for row in json.loads((cross / "manifest.json").read_text()):
        name = row["name"]
        add(name + "_crosscheck", (cross / (name + ".spl")).read_text(),
            [(cross / (name + ".stdin")).read_bytes()], category.get(row["source_case"], "B04"),
            "crosscheck", False)

    for name in ("dynamic_alias", "cross_block_load", "array_alias_version"):
        f = REPO / "examples" / name
        add(name + "_35", f.with_suffix(".spl").read_text(), [f.with_suffix(".stdin").read_bytes()],
            "B03", "35-program", False, expected=f.with_suffix(".stdout").read_bytes())

    for name in ("dot_product", "sum"):
        add(name + "_boundary", existing[name][0],
            ["1 0", "1 1", "1 2", "3 3", "3 4", "100 7", "100 8",
             "100 15", "100 16", "100 17", "20 63"], "B04", "22-boundary", False)

    for group, name, text, inputs in old.extra_cases():
        for value in inputs:
            add(name, text, [value], group, "v3-representative", int(value.split()[0]) > 1)

    for group, name, text, inputs in widened():
        for value in inputs:
            add(name, text, [value], group, "v5-expanded",
                int(value.split()[0]) > 1 and name not in {"scope_edge", "offset_wrap"})

    regressions = [*(HERE / "regressions").glob("*.spl"), *(HERE / "safe-cases").glob("*.spl")]
    for source in sorted(regressions):
        add(source.stem, source.read_text(), [source.with_suffix(".stdin").read_bytes()], "B04",
            "v5-regression", False, expected=source.with_suffix(".stdout").read_bytes())

    payload = []
    for index, item in enumerate(cases.values(), 1):
        item["id"] = f"{index:03d}"
        if item["expected"] is None:
            path = root / (item["program"] + ".c")
            code = (REPO / "runtime/runtime.c").read_text() + "\n" + item["c"]
            path.write_text(code)
        del item["c"]
        payload.append(item)
    (root / "manifest.json").write_text(json.dumps(payload, indent=2) + "\n")
    print(len(sources), "programs;", len(payload), "inputs;", sum(p["timed"] for p in payload),
          "declared performance inputs")


if __name__ == "__main__":
    main()
