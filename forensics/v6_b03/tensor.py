import vbench as b
from vsum import summarize
b.summarize=summarize
rows=[r for r in b.data() if r['id'] in ['145','146']]
b.data=lambda:rows
b.timeit('tensor',['V5','M3L','M5'],rounds=101)
