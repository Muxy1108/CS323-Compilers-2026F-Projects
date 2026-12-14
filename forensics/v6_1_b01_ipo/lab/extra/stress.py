"""Use the seven verified executables from run.py to check extra branch combinations."""
from pathlib import Path
import csv, subprocess, sys

def probes():
    for x in range(-3,5):
        for y in (-7,0,3,9):
            def choose(a,b):
                return 2*a+b if a<b else a-2*b
            a,b=choose(x,y),choose(y,x)
            yield 'returns',(x,y),(a,b,choose(a,b))
            def f(i):
                return i-3 if i>5 else i+4
            def run(i,j):
                return 2*(f(j)+f(i) if i<j else f(i)-f(j))
            yield 'diamond',(x,y),(run(x,y),run(y,x))
        def touch(a,b,t):
            if t>0:
                a[0]=b[0]+t
                return b[0]
            b[0]=a[0]-t
            return a[0]
        a,b=[2],[10]
        yield 'aliases',(x,),(touch(a,b,x),a[0],touch(a,a,x),a[0],
                             touch(a,b,-x),b[0],touch(b,b,-x),b[0])
        yield 'constants',(x,),(x+1,4,x-1,{1:8,2:6}.get(x,14),4+{1:1,2:2}.get(x,4))
        yield 'short',(x,),tuple(([99] if x==0 else [])+([7])+
                                 ([8] if 0<x<3 else [])+[int(x==0)+int(x!=4)+int(x>0)])
    for n in (0,1,2,3,4,5,10,17,31,128):
        for x in (-41,0,9):
            yield 'loop_phi',(x,n),(x+sum(i+(3 if i%2==0 else -1) for i in range(n)),n)
        yield 'recursion',(n,),(1+sum(1 if i<4 else 2 for i in range(1,n+1)),4 if n%2 else -4)

for name in sys.argv[1:]:
    root=Path(__file__).resolve().parent/name
    with (root/'stress.csv').open('w') as f:
        out=csv.writer(f)
        out.writerow(['case','input','expected','pass'])
        for i,(case,args,expected) in enumerate(probes(),1):
            data=' '.join(map(str,args))+'\n'
            want=''.join(str(v)+'\n' for v in expected)
            actual=subprocess.check_output([root/(case+'.exe')],input=data.encode(),timeout=2).decode()
            out.writerow([case,data.strip(),want.split(),actual==want])
            assert actual==want,(name,case,args,want,actual)
        print(name,i,'additional outputs passed')
