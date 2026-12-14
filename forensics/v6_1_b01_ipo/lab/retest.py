"""python3 -B retest.py slow A B C -- 006 007 123 134 135"""
import sys
import vbench as bench
from vsum import summarize
tag,*args=sys.argv[1:]
at=args.index('--')
names=args[:at]
selected=set(args[at+1:])
assert names[0]=='A' and len(names)>=2 and selected
rows=[r for r in bench.data() if r['id'] in selected and r['timed']]
assert {r['id'] for r in rows}==selected
bench.data=lambda:rows
bench.summarize=summarize
bench.timeit(tag,names,rounds=61)
