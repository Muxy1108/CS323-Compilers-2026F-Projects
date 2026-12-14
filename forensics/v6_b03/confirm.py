import vbench as b
from vsum import summarize
b.summarize=summarize
rows=[r for r in b.data() if r['id'] in ['018','145','005','048','134','135']]
b.data=lambda:rows
b.timeit('slow',['V5','M3L','M5'],rounds=61)
