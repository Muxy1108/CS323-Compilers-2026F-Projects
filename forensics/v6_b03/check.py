from pathlib import Path
import hashlib,zipfile
for name in ('V1','V2','V5','M1','M2','M3L','M3','M4','M5'):
 d=Path(name)
 assert (Path('build')/d/'hash').read_bytes()==(d/'hash').read_bytes()
 for l in (d/'hash').read_text().splitlines():
  sha,fn=l.split()
  assert hashlib.sha256((d/fn).read_bytes()).hexdigest()==sha
 print(name,'hashes OK')
 if not name.startswith('M'):continue
 for p in Path('frozen').glob('*.spl'):
  for ext in ('.spl.ll','.s','.exe'):
   assert (Path('native/V5')/(p.stem+ext)).read_bytes()==(Path('native')/d/(p.stem+ext)).read_bytes()
 print(name,'all 9 frozen IR, assembly, executable hashes match V5')
