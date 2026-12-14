import subprocess as sp
from pathlib import Path
from tempfile import TemporaryDirectory
switches=['m1','m2','local','cross','effects','sroa']
sources=[s.absolute() for s in Path('suite').glob('*.spl')]
for n,v in enumerate(['V5','M1','M2','M3L','M3','M4','M5']):
    with TemporaryDirectory() as d:
        cp=str(Path('build/M5/target/project.jar').resolve())+':/tmp/antlr.jar:'+str(Path('build/M5/target/lint').resolve())
        args=['-Dv6.'+flag+'=false' for flag in switches[n:]]
        sp.run(['java','-XX:TieredStopAtLevel=1',*args,'-cp',cp,'Batch',*sources],cwd=d,check=True)
        for p in sources:
            name=p.name+'.ll'
            assert Path(d,name).read_bytes()==Path('native',v,name).read_bytes(),(v,p)
        print(v,len(sources),'byte-identical',*args)
