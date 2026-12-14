import os,subprocess,random,resource,statistics as s,sys
from pathlib import Path
os.sched_setaffinity(0,{2})
random.seed(42)
vs=sys.argv[2:]
def cpu():
 r=resource.getrusage( -1)
 return r.ru_utime+r.ru_stime
data={}
rows=[]
with open(sys.argv[1]+'.raw','w') as out:
 for f in sorted(Path('f').glob('*.stdin')):
  if f.stem not in ("matrix_tiles-7-4","padded-15-22","padded_reverse-16-22","padded_reverse-15-22"):continue
  p=f.stem.rsplit('-',1)[0]
  for i in range(-1,61):
   for v in random.sample(vs,len(vs)):
    t=cpu()
    a=subprocess.check_output([v+'/'+p+'.exe'],input=f.read_bytes())
    t=round((cpu()-t)*1e6)
    assert a==f.with_suffix('.stdout').read_bytes()
    print(f.stem,i,v,t,file=out,flush=True)
    if i>=0:data.setdefault((f,v),[]).append(t)
  m=[s.median(data[f,v]) for v in vs]
  rows.append((p,m))
  print(f.stem,*[f'{x}[{min(data[f,v])},{max(data[f,v])}]' for x,v in zip(m,vs)],flush=True)
for k in sorted(set(p for p,m in rows))+['equal','weighted']:
 for i,v in enumerate(vs):
  print(k,v,*[round(s.geometric_mean(m[b]/m[i] for p,m in rows if p==k or k in ('equal','weighted') for _ in range((8 if p.startswith('padded-') else 4 if p.startswith('padded') else 3) if k=='weighted' else 1)),4) for b in (0,1)],min((round(m[0]/m[i],4),p) for p,m in rows if p==k or k in ('equal','weighted')))
