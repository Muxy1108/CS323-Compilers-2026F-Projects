from pathlib import Path
import statistics as s
def table(name,vs):
 d={}
 for l in Path(name+'.raw').read_text().splitlines():
  p,i,v,t=l.split()
  if int(i)>=0:d.setdefault(p,{}).setdefault(v,[]).append(int(t))
 assert len(d)==27
 print('\n### '+name+'\n\n单位为 µs，列出中位数，范围见同名 txt。\n')
 print('|输入|'+'|'.join(vs)+'|')
 print('|---'*(1+len(vs))+'|')
 m={p:{v:s.median(r[v]) for v in vs} for p,r in d.items()}
 for p,r in m.items():print('|'+p+'|'+'|'.join(str(r[v]) for v in vs)+'|')
 print('\n各程序相对 R1 / A 的几何平均。\n')
 print('|程序|'+'|'.join(vs[1:])+'|')
 print('|---'*len(vs)+'|')
 for k in sorted(set(p.rsplit('-',1)[0] for p in m))+['等权','冻结权重']:
  def ratio(v,b):
   return s.geometric_mean(r[b]/r[v] for p,r in m.items() if k in ('等权','冻结权重') or p.rsplit('-',1)[0]==k for _ in range((8 if p.startswith('padded-') else 4 if p.startswith('padded') else 3) if k=='冻结权重' else 1))
  print('|'+k+'|'+'|'.join('%.4f / %.4f'%(ratio(v,'R'),ratio(v,'A')) for v in vs[1:])+'|')
 for v in vs[1:]:
  t,p=min((r['R']/r[v],p) for p,r in m.items())
  print(f'\n{v} 最慢为 {p}，相对 R1 为 {t:.4f}×。')
import sys
for part in sys.argv[1:]:
 name,vs=part.split(':')
 table(name,vs.split(','))
