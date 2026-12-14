import subprocess as sp
from pathlib import Path
for v in ['A2','IPO']:
 for name in ['sync','conditional']:
  path=Path(v)/name
  ll=path.with_suffix('.ll.test')
  ll.write_bytes(sp.check_output(['java','-cp',v+'/target/project.jar:/tmp/antlr.jar','Main','--emit-ir','extra/'+name+'.spl']))
  sp.run(['opt-19','-passes=verify','-disable-output',ll],check=True)
  sp.run(['clang-19','-O0','-x','ir',ll,'-x','c','../../runtime/runtime.c','-o',path],check=True)
  for n in range(-2,17):
   if name=='sync':
    expected=sum((i+1)+(15-i)+(2*i-1) for i in range(1,n))
   else:
    expected=j=0
    for i in range(n,0,-1):
     expected+=i+j
     j+=int(i%2==0)
   assert sp.check_output([path],input=str(n).encode())==f'{expected}\n'.encode()
   print(v,name,n,expected)
