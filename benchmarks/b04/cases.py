from pathlib import Path


def cases():
    def example(name):
        return Path('examples', name+'.spl').read_text()

    for name, inputs in {
        'sample': ['1000000 7'], 'loop_fusion_perf': ['5000000'],
        'loop_blocking': ['950000'], 'loop_fusion': ['950000'],
        'loop_alias_perf': ['6000000'], 'specialization_loop': ['4000000'],
        'multiblock_inline': ['4000000'], 'loop_address': ['600000 11'],
        'nested_loop': ['220000 31 7', '800000 5 -2'],
        'dot_product': ['1300 4096', '700000 7', '300000 17'],
        'loop_vector': ['1500 4093', '500000 9'],
        'array_transform_vector': ['1500 4096','800000 5'],
        'fixed_unroll': ['800000 9'],
    }.items():
        yield name, example(name), inputs
    for name in ('matrix_multiply_blocked', 'matrix_update_blocked'):
        size = 192 if 'multiply' in name else 1024
        code = example(name).replace('[64]', f'[{size}]')
        yield name, code, [str(size), str(size-5)]
        if size == 192:
            yield 'mixed', code.replace('    return 0;', '''
    i=0; int acc=0;
    while(i<3000000){acc=acc+i*n; i=i+1;}
    write(acc); return 0;'''), ['127']
    for name, body in {
        'offset':'s=s+a[i+2]+a[i-1];',
        'stride':'s=s+a[i*3+1];',
        'raw':'a[i]=a[i-1]+i; s=s+a[i];',
        'war':'a[i]=a[i+1]+i; s=s+a[i];',
        'waw':'a[i]=i; b[i]=a[i]; a[i]=i+r; s=s+b[i];',
        'streams':'s=s+a[i]+b[i]; t=t+c[i]*a[i]; u=u+b[i]*i; v=v+d[i]+r;',
        'cube':'s=s+cube[r%4][r%8][i];',
        'reverse':'s=s+a[n-i];',
        'producer':'a[i]=i+r;',
        'update':'a[i]=a[i]+b[i]*3;',
        'sum':'s=s+a[i];',
    }.items():
        post = 'i=0; while(i<n){s=s+a[i]*3; i=i+1;}' if name == 'producer' else ''
        start = 0 if name == 'producer' else 1
        yield name, f'''
int a[12300]; int b[4096]; int c[4096]; int d[4096]; int cube[4][8][4096];
int main0(){{
 int rounds=read(); int n=read(); int i=0; int r=0;
 int s=0; int t=1; int u=2; int v=3;
 while(i<4096){{a[i]=i; b[i]=n-i; c[i]=i+1; d[i]=n+i; i=i+1;}}
 while(r<rounds){{i={start}; while(i<n){{{body} i=i+1;}} {post} r=r+1;}}
 write(s+t+u+v); write(a[n-1]); return 0;
}}''', ['1200 4093', '60000 63']
    yield 'transpose', '''
int a[1024][1024]; int b[1024][1024];
int main0(){int n=read(); int i=0;
 while(i<n){int j=0; while(j<n){a[i][j]=i+j; j=j+1;} i=i+1;}
 i=0; while(i<n){int j=0; while(j<n){b[j][i]=a[i][j]; j=j+1;} i=i+1;}
 write(b[n-1][0]);return 0;}''', ['1024','775']
    yield 'allocation', '''
struct Pair {int x; int y;};
int main0(){int r=0; int s=0; int n=read();
 while(r<n){int temp[1024]; struct Pair p; p.x=r; p.y=s;
 temp[r%1024]=p.x+p.y; s=temp[r%1024]; r=r+1;}
 write(s);return 0;}''', ['2000000']
    for name, arg in [('same','a'),('distinct','b'),('overlap','a[1]')]:
        yield name, '''
int a[4097]; int b[4097];
int transform(int x[4096], int y[4096], int n){
 int i=0; while(i<n){y[i]=x[i]*3+1; i=i+1;} return 0;}
int main0(){int rounds=read(); int n=read(); int r=0;
 while(r<rounds){transform(a,ARG,n);r=r+1;}
 write(a[n]);write(a[n-1]);write(b[n-1]);return 0;}'''.replace('ARG',arg), [
            '1500 4096','500000 7']
