import statistics, csv, sys
def summarize(tag,rows,names):
    groups=sorted(set(r['category'] for r in rows))
    with open(tag+'.summary.csv','w') as f:
        w=csv.writer(f)
        w.writerow(['name','category','n','vsV5','vsV1','worst_vsV5','worst_id','worst_program'])
        for name in names:
            print(name,end=' ')
            for category in groups:
                subset=[r for r in rows if r['category']==category and r['name']==name]
                def gm(key):
                    return statistics.geometric_mean(float(r[key]) for r in subset for _ in range(int(r['weight'])))
                worst=min(subset,key=lambda r:float(r['vsV5']))
                v1=gm('vsV1') if category=='frozen' else ''
                speed=gm('vsV5')
                print(f'{category}/V5={speed:.5f}',end=' ')
                if v1:print(f'frozen/V1={v1:.5f}',end=' ')
                w.writerow([name,category,len(subset),speed,v1,worst['vsV5'],worst['id'],worst['program']])
            print()
if __name__=='__main__':
    for tag in sys.argv[1:]:
        rows=list(csv.DictReader(open(tag+'.inputs.csv')))
        summarize(tag,rows,list(dict.fromkeys(r['name'] for r in rows if r['name']!='V1')))
