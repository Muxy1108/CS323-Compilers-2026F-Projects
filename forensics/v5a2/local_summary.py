import statistics as s,csv
print('|分组|输入数|T/v1|T/A|T/v4|v4/v1|')
print('|---|---:|---:|---:|---:|---:|')
for b in ('B01','B02','B03','B04','B05','冻结 B04'):
 if b.startswith('冻'):
  d={v:[] for v in ['R','A','V4','T']}
  for l in open('localFrozen.txt').readlines()[:27]:
   p,*ts=l.split()
   for v,t in zip(d,ts):d[v]+=[int(t.split('[')[0])]*(8 if p.startswith('padded-') else 4 if p.startswith('padded') else 3)
  n=27
 else:
  d={v:[] for v in ['R','A','V4','T']}
  for r in csv.DictReader(open('per-input-local'+b+'.csv')):d[r['config']].append(float(r['median_us']))
  n=len(d['T'])
 print('|',b,'|',n,'|',*[f'{s.geometric_mean(x/y for x,y in zip(d[base],d[v])):.4f}× |' for base,v in [('R','T'),('A','T'),('V4','T'),('R','V4')]])
