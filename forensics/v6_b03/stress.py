from pathlib import Path
from subprocess import run,check_output
import ctypes
def simulate(n,seed):
    g=[0]*16
    h=[0]*16
    wrap=lambda a: ctypes.c_int32(a).value
    def call(x,y):
        s=seed
        for i in range(n):
            j=i%16
            k=(i+seed)%16
            x[j]=wrap(s+1)
            if i%3==0:y[k]=wrap(s+2)
            else:y[j]=i
            s=wrap(x[j]+y[k]+s)
            g[1]=i
            h[0]=wrap(s+3*(i%2))
            g[1]=wrap(s*3)
            x[j]=i+1
            y[0 if s%2 else k]=s
            s=wrap(s+y[0]+x[j]+g[1]+h[0])
        return str(s)+'\n'
    return (call(g,g)+call(g,h)+call(h,g)).encode()
for v in 'V5 M1 M2 M3L M3 M4 M5'.split():
    p=Path('extra',v,'stress')
    ll=p.with_suffix('.ll')
    ll.write_bytes(check_output(['java','-cp',f'build/{v}/target/project.jar:/tmp/antlr.jar','Main','--emit-ir','extra/stress.spl']))
    run(['opt-19','-passes=verify','-disable-output',ll],check=True)
    run(['clang-19','-O0','-Wno-override-module',ll,'build/V5/runtime/runtime.c','-o',p],check=True)
    for n in (0,1,2,3,7,16,17,31,32,255):
        for seed in (0,1,2,3,5,7,11,13,15,1023):
            assert check_output([p],input=f'{n} {seed}\n'.encode())==simulate(n,seed),(v,n,seed)
    print(v,'100 PASS')
