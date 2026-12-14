"""Run from lab with python3 extra/run.py verify A B or time TAG A B."""
import shlex, csv, os, random, resource, statistics, subprocess, sys
from pathlib import Path
root=Path(__file__).resolve().parent
runtime=root.parent/'build/A/runtime/runtime.c'
def invoke(*args, data=None):
    return subprocess.run(args,input=data,stdout=subprocess.PIPE,check=True,timeout=30).stdout

def verify(candidate):
    location=Path(candidate).resolve()
    name=location.name
    jar=location/'target/project.jar'
    if not jar.exists():
        jar=root.parent/'build'/name/'target/project.jar'
    assert jar.exists(),jar
    folder=root/name
    folder.mkdir(exist_ok=True)
    flags=root.parent/name/"flags"
    opts=shlex.split(flags.read_text()) if flags.exists() else []
    cp=f'{folder}:{jar}:/tmp/antlr.jar'
    java=['java','-XX:TieredStopAtLevel=1','-XX:ActiveProcessorCount=1',*opts,'-cp',cp]
    with (folder/'results.csv').open('w') as f:
        out=csv.writer(f)
        out.writerow(['case','outcome','load','store','alloca','phi','ir_lines','asm_lines','binary_bytes','calls','functions','main_calls'])
        for source in sorted((root/'cases').glob('*.spl')):
            ir=invoke(*java,'Main','--emit-ir',source)
            stdin=source.with_suffix('.stdin').read_bytes()
            ll=folder/(source.stem+'.ll')
            ll.write_bytes(ir)
            invoke('opt-19','-passes=verify','-disable-output',ll)
            exe=ll.with_suffix('.exe')
            asm=ll.with_suffix('.s')
            invoke('clang-19','-Wno-override-module','-O0','-S',ll,'-o',asm)
            invoke('clang-19','-Wno-override-module','-O0',ll,runtime,'-o',exe)
            output=invoke(exe,data=stdin)
            expected=source.with_suffix('.stdout').read_bytes()
            assert output==expected,(name,ll,output,expected)
            out.writerow([source.stem,'PASS',ir.count(b'= load '),ir.count(b'  store '),ir.count(b'= alloca '),ir.count(b'= phi '),len(ir.splitlines()),len(asm.read_bytes().splitlines()),exe.stat().st_size,ir.count(b'call i32 @spl.fn.'),ir.count(b'define '),ir.split(b'@main0() {')[-1].split(b'}')[0].count(b'call i32 @spl.fn.')])
            f.flush()
    print(name,'PASS',len((folder/'results.csv').read_text().splitlines())-1,flush=True)

def cpu():
    r=resource.getrusage(resource.RUSAGE_CHILDREN)
    return r.ru_utime+r.ru_stime

def time(tag, candidates):
    os.sched_setaffinity(0,{int(os.getenv('EXTRA_CPU','3'))})
    random.seed(610)
    with (root/(tag+'-raw.csv')).open('w') as raw,(root/(tag+'-summary.csv')).open('w') as summary:
        out=csv.writer(raw)
        out.writerow(['program','round','candidate','cpu_us'])
        agg=csv.writer(summary)
        agg.writerow(['program','candidate','median_us','min_us','max_us','vs_base','vs_previous'])
        for src in sorted((root/'cases').glob('micro_*.spl')):
            data=src.with_suffix('.stdin').read_bytes()
            expected=src.with_suffix('.stdout').read_bytes()
            samples={c:[] for c in candidates}
            for i in range(-1,21):
                for c in random.sample(candidates,len(candidates)):
                    exe=root/c/(src.stem+'.exe')
                    start=cpu()
                    actual=invoke(exe,data=data)
                    elapsed=round((cpu()-start)*1e6)
                    assert actual==expected,(exe,actual,expected)
                    out.writerow([src.stem,i,c,elapsed])
                    if i>=0:
                        samples[c].append(elapsed)
            for j,c in enumerate(candidates):
                result=samples[c]
                med=statistics.median(result)
                agg.writerow([src.stem,c,med,min(result),max(result),statistics.median(samples[candidates[0]])/med,statistics.median(samples[candidates[max(0,j-1)]])/med])
            summary.flush()
            raw.flush()
            print(src.stem,'PASS',flush=True)

if sys.argv[1]=='verify':
    for c in sys.argv[2:]:
        verify(c)
elif sys.argv[1]=='time':
    time(sys.argv[2],sys.argv[3:])
else:
    sys.exit(__doc__)
