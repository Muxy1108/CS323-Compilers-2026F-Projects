import hashlib,subprocess as sp
from pathlib import Path
for path in sorted(Path('f').glob('*.spl')):
 p=path.stem
 for v in ['R','A','B','A2','E','S','T','IPO']:
  ll=Path(v,p+'.ll').read_text()
  asm=Path(v,p+'.s').read_text()
  hot=ll.split('slow.entry:')[0]
  print(p,v,hot.count('phi ptr'),ll.count('phi ptr'),hot.count('getelementptr'),hot.count('= load'),asm.count('Spill'),asm.count('Reload'),len(asm.splitlines()))
  if v in ['E','S','T','IPO']:
   for ext in ['.ll','.s','.exe']:
    assert Path(v,p+ext).read_bytes()==Path('A2',p+ext).read_bytes(),(v,p,ext)
 for v,w in [('R','A'),('A','A2'),('R','A2')]:
  for ext in ['.ll','.s']:
   with open('diff/'+p+ext+v+w,'wb') as out:
    sp.run(['diff','-u',v+'/'+p+ext,w+'/'+p+ext],stdout=out)
