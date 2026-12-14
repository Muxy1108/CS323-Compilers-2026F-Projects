from pathlib import Path
import hashlib,zipfile
p=Path('build/M3L/submission.zip')
with zipfile.ZipFile(p) as z:
    files=set(z.namelist())
    assert files=={s.split()[1] for s in open('M3L/hash')}
    assert all(z.read(f)==Path('M3L',f).read_bytes() for f in files)
    print(hashlib.sha256(p.read_bytes()).hexdigest(),len(files))
