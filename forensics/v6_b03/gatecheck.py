import csv,sys
from pathlib import Path
v=sys.argv[1]
rows={r['category']:r for r in csv.DictReader(Path('gate-'+v+'.summary.csv').open()) if r['name']==v}
for group in ('B01','B02','B05','frozen'):
    key='vsV1' if group=='frozen' else 'vsV5'
    if not float(rows[group][key])>=0.98:
        raise SystemExit(f'{v} failed {group} {key}')
if v!='M1' and not float(rows['B03']['vsV5'])>1:
    raise SystemExit(f'{v} no B03 gain')
print(v,'gate passed')
