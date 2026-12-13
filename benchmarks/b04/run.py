"""Run from repo root after probe.py. Keep native binaries in B04_DIR."""
import csv
import hashlib
import os
import random
import re
import resource
import statistics
import subprocess as sp
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from cases import cases
from probe import antlr, base, configs, work

here = Path(__file__).resolve().parent
suite = list(cases())
variants = sys.argv[1:] or list(configs)[:-1]
files = []
for name, code, inputs in suite:
    path = work/(name+'.spl')
    path.write_text(code)
    files.append(path)


def emit(tag):
    folder = work/tag
    folder.mkdir(exist_ok=True)
    cp = f'{work}/probe:{base}' if tag not in ('E0','E1','F') else (
        f'{folder}/target/project.jar:{work}/probe')
    if tag == 'candidate-trace':
        cp = f'{work}/candidate-probe:{work}/F/target/project.jar'
    with (folder/'events').open('w') as log:
        sp.run(['java','-XX:ActiveProcessorCount=1','-Doff='+configs.get(tag,''),
                '-cp',cp+':'+antlr,'Batch',*files],cwd=folder,stderr=log,check=True)


def native(item):
    exe, ll = item
    if exe.exists():
        return
    sp.run(['opt-19','-passes=verify','-disable-output',ll],check=True)
    sp.run(['clang-19','-Wno-override-module','-O0',ll,'runtime/runtime.c','-o',exe],check=True)
    sp.run(['clang-19','-Wno-override-module','-O0','-S',ll,'-o',str(exe)+'.s'],check=True)


def reference(case):
    name, code, inputs = case
    ref = work/(name+'.ref')
    code = code.replace('transform(a,a[1],','transform(a,&a[1],')
    sp.run(['clang-19','-O1','-fwrapv','-x','c','-','-o',ref],
           input=(Path('runtime/runtime.c').read_text()+code).encode(),check=True)
    return [sp.check_output([ref],input=(i+'\n').encode()) for i in inputs]


def cyclic_memory(ir):
    # Count static memory operations once per block lying on a CFG cycle.
    loads = stores = 0
    for function in re.findall(r'(?ms)^define .*?^}',ir):
        parts = re.split(r'(?m)^(\S+):$',function)
        bodies = dict(zip(parts[1::2],parts[2::2]))
        edges = {k:re.findall(r'label %([\w.]+)',v) for k,v in bodies.items()}
        for start,body in bodies.items():
            todo = edges[start].copy()
            seen = set()
            while todo:
                label = todo.pop()
                if label == start:
                    loads += body.count(' load ')
                    stores += body.count(' store ')
                    break
                if label not in seen:
                    seen.add(label)
                    todo.extend(edges[label])
    return loads,stores


def metrics(ll, exe):
    ir = ll.read_text()
    asm = Path(str(exe)+'.s').read_text()
    lines = [s for s in ir.splitlines() if s.startswith('  ')]
    return [len(lines), len(re.findall(r'(?m)^\S+:$', ir)),
            *[ir.count(k) for k in (' phi ',' load ',' store ','getelementptr',' br ',
                                    'phi ptr','icmp ne ptr','@llvm.stacksave')],
            sum(' x i32>' in s for s in lines),asm.count('Spill'),asm.count('Reload'),
            len(re.findall(r'(?m)^\s+(?:paddd|pmuludq|movdqa|movdqu)\b',asm)),*cyclic_memory(ir)]


def cpu():
    r = resource.getrusage(resource.RUSAGE_CHILDREN)
    return round((r.ru_utime+r.ru_stime)*1e6)


with ThreadPoolExecutor(4) as pool:
    traces = {t:v for t,v in [('E1','trace'),('F','candidate-trace')] if t in variants}
    list(pool.map(emit,variants+list(traces.values())))
    binaries = {}
    labels = {}
    events = {}
    for tag in variants:
        trace = traces.get(tag,tag)
        for entry in (work/trace/'events').read_text().split('#')[1:]:
            file, *hits = entry.splitlines()
            events[tag,file] = Counter(hits)
        for file in files:
            ll = work/tag/(file.name+'.ll')
            if tag in traces:
                assert ll.read_bytes() == (work/trace/ll.name).read_bytes()
            exe = work/hashlib.sha256(ll.read_bytes()).hexdigest()[:20]
            binaries[exe] = ll
            labels[tag,file.stem] = exe
    print(len(binaries),'unique IR modules',flush=True)
    list(pool.map(native,binaries.items()))
    expected = list(pool.map(reference,suite))

prefix = os.getenv('OUT','ablation')
with (here/(prefix+'-ir.csv')).open('w') as data:
    writer = csv.writer(data,lineterminator='\n')
    writer.writerow('config name hash instructions blocks phi load store gep br ptrphi ptrexit stacksave_mentions vector spill reload sse_subset loop_load loop_store events'.split())
    for (tag,name),exe in labels.items():
        counts = events[tag,name+'.spl']
        writer.writerow([tag,name,exe.name,*metrics(binaries[exe],exe),
                         ' '.join(f'{k}={v}' for k,v in sorted(counts.items()))])

if os.getenv('METRICS_ONLY'):
    sys.exit(0)
os.sched_setaffinity(0,{min(os.sched_getaffinity(0))})
rng = random.Random(41)
rounds = int(os.getenv('ROUNDS','9'))
with (here/(prefix+'.csv')).open('w') as data:
    writer = csv.writer(data,lineterminator='\n')
    writer.writerow('name input config median_us min max speed_vs_E1 samples_us'.split())
    for (name,code,inputs),outputs in zip(suite,expected):
        for inp,output in zip(inputs,outputs):
            order = list(dict.fromkeys(labels[t,name] for t in variants))
            times = {exe:[] for exe in order}
            invalid = set()
            for i in range(rounds+1):
                rng.shuffle(order)
                for exe in order:
                    if exe in invalid:
                        continue
                    start = cpu()
                    result = sp.check_output([exe],input=(inp+'\n').encode(),timeout=5)
                    elapsed = cpu()-start
                    if result != output:
                        affected = {t for t in variants if labels[t,name] == exe}
                        if not (affected <= {'NS','E3'} and name in ('same','distinct','overlap')
                                and inp == '1500 4096'):
                            raise AssertionError((name,inp,binaries[exe],result,output))
                        invalid.add(exe)
                        continue
                    if i:
                        times[exe].append(elapsed)
            med = {t:statistics.median(times[labels[t,name]]) for t in variants if labels[t,name] not in invalid}
            for t in variants:
                ts = times[labels[t,name]]
                if t not in med:
                    writer.writerow([name,inp,t,'WA','','','',''])
                    continue
                writer.writerow([name,inp,t,med[t],min(ts),max(ts),round(med['E1']/med[t],4),' '.join(map(str,ts))])
            data.flush()
            print(name,inp,med['E0'],med['E1'],max(med,key=lambda t:1/med[t]),min(med.values()),flush=True)
