"""Verify the isolated candidate built under B04_DIR/F."""
import subprocess as sp
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from cases import cases
from probe import antlr, work

folder = work/'check'
folder.mkdir(exist_ok=True)
cp = f'{work}/F/target/project.jar:{antlr}:{work}/probe'
tests = {}
for src in sorted(Path('examples').glob('*.spl')):
    tests[src.resolve()] = [(src.with_suffix('.stdin').read_bytes(),src.with_suffix('.stdout').read_bytes())]
print('fixtures',len(tests))
affine = Path('examples/affine_bounds.spl').resolve()
if affine in tests:
    for hi in (2147483642, 2147483643, 2147483644, 2147483645, 2147483646, 2147483647):
        for lo in (-2147483648, -2147483647, -2147483646, -2147483645, -2147483644):
            for wrap in (-2147483648, -2147483647, -2147483646, -2147483645):
                ascending = 99 if hi > 2147483646 else sum(
                    21 + 2 * (i - 2147483643) for i in range(2147483643, hi, 2))
                descending = 88 if lo < -2147483646 else sum(
                    19 + 2 * (i + 2147483648) for i in range(-2147483645, lo - 1, -2))
                wrapping = sum(23 + 2 * (i + 2147483648) for i in range(-2147483648, wrap))
                tests[affine].append((f'{hi} {lo} {wrap}'.encode(),
                                      f'{ascending}\n{descending}\n{wrapping}\n'.encode()))
offset = Path('examples/vector_offset.spl').resolve()
for start in range(5):
    for n in (0,1,2,7,8,9,15,16,17,31,32,33,64):
        s = sum(range(start,n))*3
        tests[offset].append((f'{start} {n}'.encode(),f'{s}\n{3 if start<=1<n else 0}\n{33 if start<=16<n else 0}\n'.encode()))


def add(name, code, data):
    path = folder/(name+'.spl')
    path.write_text(code)
    tests[path] = data


add('scope','''int main0(){int n=read(); int x;
 if(n){int a[4000000]; a[0]=17; x=a[0];}
 if(n){write(x);} write(42);return 0;}''',[(b'0',b'42\n')])
add('wrap','''int main0(){int x=read(); int n=read(); int s=0; int i=0;
 while(i<n){s=s+x; i=i+1;}write(s);return 0;}''',
    [(b'2147483647 3',b'2147483645\n'),(b'-2147483648 2',b'0\n')])
add('order','''int tick(int i){write(i);return i;}
int main0(){int i=0;int s=0;int n=read();
 while(i<n){s=s+tick(i)*tick(i+10);i=i+1;}write(s);return 0;}''',
    [(b'3',b'0\n10\n1\n11\n2\n12\n35\n')])
for name,code,_ in cases():
    if name not in ('same','distinct','overlap','dot_product','loop_vector','raw','war','waw','allocation'):
        continue
    ref = work/(name+'.ref')
    data = []
    for n in (0,1,2,3,7,8,9,15,16,17,23,24,25,64,257,4093):
        if not n and name not in ('loop_vector','dot_product','allocation'):
            continue
        inp = (str(n) if name == 'allocation' else f'5 {n}').encode()
        data.append((inp,sp.check_output([ref],input=inp)))
    add(name,code,data)
    if name == 'overlap':
        for distance in (1, 7, 8, 9):
            for reverse in (False, True):
                args = f'a[{distance}],a' if reverse else f'a,a[{distance}]'
                variant = code.replace('a[4097]', 'a[4112]').replace('a,a[1]', args)
                variant = variant.replace('write(a[n]);', 'write(a[0]);write(a[n]);')
                samples = []
                for n in (1, 7, 8, 9, 15, 16, 17, 31, 64, 4096):
                    a = [0]*4112
                    for _ in range(5):
                        for i in range(n):
                            src, dst = (i+distance, i) if reverse else (i, i+distance)
                            a[dst] = (3*a[src]+1+2**31) % 2**32 - 2**31
                    samples.append((f'5 {n}'.encode(),f'{a[0]}\n{a[n]}\n{a[n-1]}\n0\n'.encode()))
                add(f'shift_{distance}_{reverse}',variant,samples)

def emit(files,flags):
    sp.run(['java',*flags,'-cp',cp,'Batch',*files],cwd=folder,check=True,stderr=sp.PIPE)


def verify(src):
    ll = folder/(src.name+'.ll')
    exe = folder/src.stem
    sp.run(['opt-19','-passes=verify','-disable-output',ll],check=True)
    sp.run(['clang-19','-Wno-override-module','-O0',ll,'runtime/runtime.c','-o',exe],check=True)
    for inp,expected in tests[src]:
        out = sp.check_output([exe],input=inp,timeout=10)
        assert out == expected,(src,inp,out,expected)
    return len(tests[src])


emit(tests,[])
with ThreadPoolExecutor(4) as pool:
    print('native passes',sum(pool.map(verify,tests)))
ir = (folder/'vector_offset.spl.ll').read_text()
assert 'load <8 x i32>' in ir and 'store <8 x i32>' in ir and 'align 16' not in ir
alias = [s for s in tests if s.stem in ('same','distinct','overlap')]
emit(alias,['-Dp6.vector.store=false'])
print('scalar alias passes',sum(map(verify,alias)))
