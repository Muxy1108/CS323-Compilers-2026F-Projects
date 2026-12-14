import csv,sys
from pathlib import Path
v,prev=sys.argv[1:]
def scores(tag):
    rows=csv.DictReader(Path(tag+'.summary.csv').open())
    return {(r['name'],r['category']):r for r in rows}
def gain(rows,name):return float(rows[name,'B01']['vsA'])
primary=scores('gate-'+v)
repeat=scores('recheck-'+v)
checks={'B02':float(primary[v,'B02']['vsA']),'B03':float(primary[v,'B03']['vsA']),'B05':float(primary[v,'B05']['vsA']),'frozen':float(primary[v,'frozen']['vsV1'])}
for key,ratio in checks.items():
    if ratio<0.98:raise SystemExit(f'{v}: {key} gate FAILED ({ratio:.5f})')
for tag,rows in [('gate',primary),('repeat',repeat)]:
    print(f'{tag} B01 {v}/{prev} = {gain(rows,v)/gain(rows,prev):.5f}x')
if min(gain(primary,v),gain(repeat,v))<=1:
    raise SystemExit(f'{v}: B01 gain vs A not reproducible')
if min(gain(primary,v)/gain(primary,prev),gain(repeat,v)/gain(repeat,prev))<=1:
    raise SystemExit(f'{v}: no reproducible incremental benefit over {prev}')
print(f'{v}: aggregate gates passed; inspect individual inputs')
