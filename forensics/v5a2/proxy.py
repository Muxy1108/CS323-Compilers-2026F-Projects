"""Run from forensics/v5a2. Use init, verify NAME..., or time TAG B01|B05 NAME..."""
import csv, gzip
import sys, os, json, subprocess, statistics, collections, hashlib
from pathlib import Path
sys.dont_write_bytecode = True
ROOT=Path.cwd()
os.environ["V5_WORK"]=str(ROOT)
os.sched_setaffinity(0,{4,5,6,7})
sys.path.insert(0,str(ROOT.parents[1]/'v5_experiments'))
import experiment as e, workloads
e.stack_cap()
action,*args=sys.argv[1:]
if action=='init':
    import concurrent.futures
    workloads.main()
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(e.reference, e.grouped(e.cases()).items()))
history=json.loads((Path(sys.path[0])/'evidence/suite.json').read_text())
assert len(history)==len(e.cases())==176
for a,b in zip(history,e.cases()):
    for field in ['program','id','stdin','category','timed']:
        assert a[field]==b[field], (field,a,b)
    for filename,field in [(a['program']+'.spl','spl_sha256'),(a['id']+'.out','stdout_sha256')]:
        assert hashlib.sha256((e.SUITE/filename).read_bytes()).hexdigest()==a[field],filename
if action=='verify':
    for name in args:
        tree=ROOT/name
        subprocess.run(['javac','--release','17','-cp',f"{tree}/target/project.jar:{e.ANTLR}",'-d',tree/'target/lint',e.REPO/'benchmarks/b04/Batch.java'],check=True)
        e.compile_profile(name,e.grouped(e.cases()),4)
        valid=e.read_csv(ROOT/'native'/name/'verification.csv')
        assert len(valid)==176 and all(r['status']=='PASS' for r in valid), name
elif action=='time':
    tag,category,*names=args
    selected={row['id'] for row in e.read_csv(Path(sys.path[0])/'evidence/selection-independent.csv') if row['included']=='True'}
    only={a['id'] for a in history if a['category']==category and a['id'] in selected}
    assert only and len(names)>=2
    for name in names:
        valid=e.read_csv(ROOT/'native'/name/'verification.csv')
        assert only <= {r['id'] for r in valid if r['status']=='PASS'}
    e.timing(names,21,6,tag,only,0)
    data=collections.defaultdict(list)
    with gzip.open(ROOT/f'raw-{tag}.csv.gz','rt') as stream:
        raw=list(csv.DictReader(stream))
    for r in raw:
        data[r['id'],r['config']].append(float(r['cpu_us']))
    rows=[]
    for name in names:
        ratios=[]
        for a in history:
            i=a['id']
            if i not in only: continue
            samples=data[i,name]
            assert len(samples)==21
            median=statistics.median(samples)
            ratio=statistics.median(data[i,names[0]])/median
            ratios.append(ratio)
            rows.append(dict(config=name,id=i,program=a['program'],median_us=median,min_us=min(samples),
                             max_us=max(samples),reference=names[0],speedup=ratio))
        print(category,name,'vs',names[0],len(ratios),statistics.geometric_mean(ratios))
    e.write_csv(ROOT/f'per-input-{tag}.csv',rows)
elif action!='init':
    raise SystemExit(__doc__)
