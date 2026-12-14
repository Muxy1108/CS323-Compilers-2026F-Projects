import csv, json, os, random, sys, statistics, subprocess, hashlib, shlex, re
from pathlib import Path
from collections import defaultdict
root=Path.cwd()
framework=next(p for p in root.parents if (p/'SplLexer.g4').exists())
src=next(p/'v5_experiments' for p in [framework/'original',*root.parents] if (p/'v5_experiments/experiment.py').is_file()).resolve()
sys.path.insert(0,str(src))
os.environ['V5_WORK']=str(root)
import experiment as e
e.stack_cap()
e.RUNTIME=framework/'runtime/runtime.c'
e.STATS=[]
def digest(f):
    return hashlib.sha256(f.read_bytes()).hexdigest()
def data():
    history=json.loads((src/'evidence/suite.json').read_text())
    assert len(history)==176
    selected={r['id'] for r in e.read_csv(src/'evidence/selection-independent.csv') if r['included']=='True'}
    for row in history:
        assert digest(e.SUITE/(row['program']+'.spl'))==row['spl_sha256']
        assert digest(e.SUITE/(row['id']+'.out'))==row['stdout_sha256']
        row.update(timed=row['id'] in selected,weight=1)
    for f in sorted(Path('frozen').glob('*.stdin')):
        name=f.stem.rsplit('-',1)[0]
        w=8 if name.startswith('padded-') else 4 if name.startswith('padded_reverse-') else 3
        history.append(dict(id='f-'+f.stem,program=name,category='frozen',stdin=f.read_bytes().hex(),timed=True, weight=w))
    assert len(history)==203 and sum(r['timed'] for r in history)==103
    return history
def verify(name,build=True):
    os.sched_setaffinity(0,{0,1,3,4,5,7})
    if build: subprocess.run(['bash','vbuild',name],check=True)
    flags=Path(name,'flags')
    opts=shlex.split(flags.read_text()) if flags.exists() else []
    e.PROFILE_FLAGS[name]=('build/'+name,opts)
    folder=Path('native',name)
    rows=[r for r in data() if r['category']=='frozen' or name!='V1']
    groups=e.grouped(rows)
    e.compile_profile(name,groups,6)
    valid=e.read_csv(folder/'verification.csv')
    assert len(valid)==len(rows) and all(r['status']=='PASS' for r in valid),name
    details=[]
    for p in groups:
        ir,asm,exe=[folder/(p+s) for s in ('.spl.ll','.s','.exe')]
        result=subprocess.check_output(['size','-A',exe],text=True)
        details.append(dict(program=p,ir_instructions=len(re.findall(r'(?m)^  [^;\s]',ir.read_text())),asm_instructions=len(re.findall(r'(?m)^\s*[a-z][\w.]*\s',asm.read_text())),text_bytes=int(re.search(r'(?m)^\.text\s+(\d+)',result)[1]),exe_bytes=exe.stat().st_size,ir_sha=digest(ir),asm_sha=digest(asm),exe_sha=digest(exe)))
    e.write_csv(folder/'counts.csv',details)
    (folder/'flags').write_text(' '.join(opts))
if __name__=='__main__':
    action,*args=sys.argv[1:]
    if action in ('validate','verify'):
        for name in args: verify(name,action=='validate')
def timeit(tag,names,cache=False,categories=None,rounds=21):
    import fcntl
    lock=open('vbench.lock','w')
    fcntl.flock(lock,fcntl.LOCK_EX)
    os.sched_setaffinity(0,{2})
    rng=random.Random(3236)
    cached=defaultdict(list)
    if cache:
        for item in e.read_csv(Path('base.raw.csv')):
            cached[item['id'],item['name']].append(item)
    raw=[]
    rows=[]
    for r in data():
        if not r['timed'] or (categories and r['category'] not in categories):continue
        p=r['program']
        i=r['id']
        frozen=r['category']=='frozen'
        configs=(['V1'] if frozen else [])+names
        bins={name:Path('native',name,p+'.exe') for name in configs}
        byhash={}
        rep={name:byhash.setdefault(digest(binary),name) for name,binary in bins.items()}
        times=defaultdict(list)
        if cache and all(rep[name]==rep['V5'] for name in names):
            for name in configs:
                for sample in cached[i,rep[name]]:
                    raw.append(dict(sample,name=name,source='base'))
                    times[name].append(float(sample['cpu_us']))
        else:
            given=bytes.fromhex(r['stdin'])
            expected=Path('suite',i+'.out').read_bytes()
            unique=list(byhash.values())
            for rnd in range(-1,rounds):
                rng.shuffle(unique)
                for order,name in enumerate(unique):
                    cpu,wall=e.measure(name,bins[name],given,expected)
                    if rnd<0:continue
                    for label in configs:
                        if rep[label]!=name:continue
                        raw.append(dict(id=i,name=label,round=rnd+1,order=order,measured_as=name,cpu_us=cpu,wall_us=wall,source=tag))
                        times[label].append(cpu)
        med={n:statistics.median(a) for n,a in times.items()}
        for n,a in times.items():
            assert len(a)==rounds,(n,i,len(a))
            rows.append(dict(category=r['category'],id=i,program=p,name=n,weight=r['weight'],median_us=med[n],min_us=min(a),max_us=max(a),vsV5=med['V5']/med[n],vsV1=med['V1']/med[n] if frozen else ''))
    e.write_csv(Path(tag+'.raw.csv'),raw)
    e.write_csv(Path(tag+'.inputs.csv'),rows)
    summarize(tag,rows,names)
if __name__=='__main__' and action in ('time','gate','b03'):
    from vsum import summarize
    if action=='gate':timeit('gate-'+args[0],['V5',*args],True)
    elif action=='b03':timeit(args[0],args[1:],categories=['B03'],rounds=41)
    else:timeit(args[0],args[1:])
