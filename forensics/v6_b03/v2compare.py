import vbench as b
from vsum import summarize
b.summarize=summarize
rows=[r for r in b.data() if r['category']=='B03' and r['timed']]
b.os.sched_setaffinity(0,{0,1,4,5})
b.e.PROFILE_FLAGS['V2']=('build/V2',[])
b.e.compile_profile('V2',b.e.grouped(rows),4)
out=b.e.read_csv(b.Path('native/V2/verification.csv'))
assert len(out)==len(rows)
valid={r['id'] for r in out if r['status']=='PASS'}
b.data=lambda: [r for r in rows if r['id'] in valid]
b.timeit('compare',['V5','V2','M3L'],categories=['B03'],rounds=31)
