"""Count CFG and static memory operations and certify A's exact IR and assembly."""
from pathlib import Path
import csv,hashlib,re,sys
tag,*vs=sys.argv[1:]
assert vs[0]=='A'
def read(path):
    with Path(path).open() as f:return list(csv.DictReader(f))
def write(path, rows):
    with open(path,'w') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
times=read(tag+'.inputs.csv')
def cfg(ir):
    selected=[l.strip() for l in ir.splitlines() if re.match(r'^(define |[^ ]+:$|  (?:br |ret |unreachable))',l)]
    return hashlib.sha256('\n'.join(selected).encode()).hexdigest()
rows=[]
for v in vs:
    for r in read(f'native/{v}/structure.csv'):
        p=r['program']
        base=Path('native','A')
        folder=Path('native',v)
        actual=(folder/(p+'.spl.ll')).read_bytes()
        orig=(base/(p+'.spl.ll')).read_bytes()
        category=next((t['category'] for t in times if t['program']==p),'untimed')
        rows.append(dict(candidate=v,program=p,category=category,
            same_ir=int(actual==orig),same_cfg=int(cfg(actual.decode())==cfg(orig.decode())),
            same_asm=int((folder/(p+'.s')).read_bytes()==(base/(p+'.s')).read_bytes()),
            same_exe=int((folder/(p+'.exe')).read_bytes()==(base/(p+'.exe')).read_bytes()),
            **{k:r[k] for k in ['blocks','ptr_phi','ptr_compare','geps','loop_geps','loads','stores','loop_loads','loop_stores','loop_calls','spill','reload']}))
write(tag+'.preserve.csv',rows)
for v in vs:
    for group in ['B01','B02','B03','B04','B05','frozen']:
        selected=[r for r in rows if r['candidate']==v and r['category']==group]
        print(v,group,len(selected),'programs unchanged IR/CFG/ASM/EXE',*(sum(r['same_'+k] for r in selected) for k in ['ir','cfg','asm','exe']))
        if group=='frozen':assert len(selected)==9
