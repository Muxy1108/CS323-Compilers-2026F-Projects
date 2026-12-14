"""Usage: python3 -B vdiff.py final V5 M1 M2 M3L M3 M4 M5"""
import sys, csv, statistics, difflib
from pathlib import Path
from collections import defaultdict
tag,*names=sys.argv[1:]
def read(p):
    with open(p) as f: return list(csv.DictReader(f))
def tables(name):
    return {row['program']:row for row in read(Path('native',name,'counts.csv'))}
def write(path, rows, columns):
    with open(path,'w') as f:
        writer=csv.DictWriter(f,fieldnames=columns)
        writer.writeheader()
        writer.writerows(rows)
scope=Path(tag+'.diff')
scope.mkdir(exist_ok=True)
times=defaultdict(dict)
for row in read(tag+'.inputs.csv'):
    times[row['program']][row['name'],row['id']]=row
metrics=['ir_instructions','asm_instructions','text_bytes','exe_bytes','loads','stores','geps','loop_loads','loop_stores','spill','reload','ptr_phi']
def combined(name):
    d=tables(name)
    for r in read(Path('native',name,'structure.csv')):
        d[r['program']].update(r)
    return d
profile={n:combined(n) for n in names}
totals=[]
for n,items in profile.items():
    for family in ['all','B01','B02','B03','B04','B05','frozen']:
        selected=[v for p,v in items.items() if family=='all' or any(t['category']==family for t in times[p].values())]
        if selected:totals.append(dict(candidate=n,family=family,programs=len(selected),**{k:sum(int(v[k]) for v in selected) for k in metrics}))
write(scope/'totals.csv',totals,['candidate','family','programs',*metrics])
for a,b in zip(names,names[1:]):
    delta=[]
    for p,old in profile[a].items():
        new=profile[b][p]
        if all(old[t]==new[t] for t in ('ir_sha','asm_sha','exe_sha')):continue
        change={k:int(new[k])-int(old[k]) for k in metrics}
        for ext in ('spl.ll','s'):
            files=[Path('native',n,p+'.'+ext) for n in (a,b)]
            lines=[f.read_text().splitlines(True) for f in files]
            if lines[0]!=lines[1]:
                out=scope/(a+'-'+b+'-'+p+'.'+ext+'.diff')
                out.write_text(''.join(difflib.unified_diff(*lines,*map(str,files))))
        observations=[]
        for (n,i),t in times[p].items():
            if n==b and (a,i) in times[p]:
                speed=float(times[p][a,i]['median_us'])/float(t['median_us'])
                observations.append((t['category'],i,speed))
        delta.append(dict(program=p,category=observations[0][0] if observations else 'untimed',binary_changed=int(old['exe_sha']!=new['exe_sha']),gm=statistics.geometric_mean(r[2] for r in observations) if observations else '',inputs=' '.join(f'{i}={s:.5f}' for _,i,s in observations),**change))
    write(scope/(a+'-'+b+'.csv'),delta,['program','category','binary_changed','gm','inputs',*metrics])
    print(a,b,'changed',len(delta),'binaries',sum(x['binary_changed'] for x in delta))
