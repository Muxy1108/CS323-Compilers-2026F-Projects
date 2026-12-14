import os,resource,subprocess,random,statistics as s
from pathlib import Path
resource.setrlimit(resource.RLIMIT_STACK,(128<<20,resource.getrlimit(resource.RLIMIT_STACK)[1]))
os.sched_setaffinity(0,{6})
random.seed(11)
def cpu():
 r=resource.getrusage(-1)
 return r.ru_utime+r.ru_stime
for p,f in [('leaf','extra/leaf'),('tail','../../examples/tail_recursion')]:
 d={v:[] for v in ('E','S','T','IPO') if Path(v,p).exists()}
 for i in range(21):
  for v in random.sample(list(d),len(d)):
   t=cpu()
   assert subprocess.check_output([v+'/'+p],input=Path(f+'.stdin').read_bytes())==Path(f+'.stdout').read_bytes()
   d[v].append(round((cpu()-t)*1e6))
 for v,a in d.items():print(p,v,s.median(a),s.median(d['E'])/s.median(a),a)
