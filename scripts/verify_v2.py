"""From the project or release root run python scripts/verify_v2.py."""
import csv, math, random
from pathlib import Path
from statistics import median
root=Path(__file__).resolve().parents[1]/'results'/'v2'
def rows(d,n):
    with (d/(n+'.csv')).open(encoding='utf-8') as f:
        return list(csv.DictReader(f))
def verify(d,rounds,apps):
    extra=d.parent.name=="extra"
    data=rows(d,'raw')
    raw={(r['case'],int(r['round']),r['group']):r for r in data}
    assert len(raw)==len(data)==(16 if extra else 64 if apps else 32)*(rounds+3)
    sums=rows(d,'summary')
    assert len(sums)==(4 if extra else 14 if apps else 8)
    if apps:
        abl=rows(d,'ablation')
        assert len(abl)==(0 if extra else 10)
        manifest={r['case']:r['output_sha256'] for r in rows(d,'inputs') if r['seed']!='42'}
        assert len(manifest)==len(sums)
    for s in sums:
        k=s['case']
        groups='ABCDPFNT' if k in ('check','links') else 'ABCD'
        for i in range(-3,rounds):
            block=[raw[k,i,g] for g in groups]
            assert sorted(int(x['order']) for x in block)==list(range(len(groups)))
            assert len({x['output'] for x in block})==1
            if apps:assert block[0]['output']==manifest[k]
        ms={g:[float(raw[k,i,g]['ms']) for i in range(rounds)] for g in groups}
        for g in 'ABCD':assert float(s[g])==median(ms[g])
        assert math.isclose(float(s['speedup']),float(s['B'])/float(s['D']))
        for g in groups[3:]:
            rec=s if g=='D' else next(x for x in abl if x['case']==k and x['group']==g)
            ratios=[x/y for x,y in zip(ms[g],ms['B'])]
            rng=random.Random(123)
            boot=sorted(median(rng.choices(ratios,k=rounds)) for _ in range(5000))
            expected=[100*(1-median(ms[g])/median(ms['B'])),100*(1-boot[4874]),100*(1-boot[124])]
            for field,val in zip(('gain_pct','ci_lo','ci_hi'),expected):
                assert math.isclose(val,float(rec[field]))
            if len(groups)>4:
                a=next(x for x in abl if x['case']==k and x['group']==g)
                assert float(a['ms'])==median(ms[g]) and all(a[x]==rec[x] for x in ['gain_pct','ci_lo','ci_hi'])
    h={(x['target'],x['group']):x['text_sha256'] for x in rows(d,'build')}
    for x in rows(d,'coverage'):
        n=x['target']
        assert h[n,'B']==h[n,'C']
        assert (h[n,'B']!=h[n,'D'])==bool(int(x['accepted']))
    if apps and not extra:
        assert h['check','F']==h['check','N'] and h['check','D']==h['check','T']
        assert len({h['check',k] for k in 'BDFP'})==4
        hits={x['group']:set(x['functions'].split()) for x in rows(d,'decisions') if x['target']=='check'}
        assert hits['P']=={'parse_string/1'} and hits['F']=={'cJSON_Delete'}
        assert hits['D']==hits['F']|hits['P']
    print('PASS',d.relative_to(root),len(data),'measurements, outputs, order, medians, intervals and controls')
    return h
if __name__=='__main__':
    a,b=root/'first/real',root/'repeat/real'
    ha,hb=verify(a,41,True),verify(b,31,True)
    for k in ha:
        if k[1]=='A' or k[0]=='check':assert ha[k]==hb[k]
    inputs=lambda d,train:{x['case']:x['input_sha256'] for x in rows(d,'inputs') if (x['seed']=='42')==train}
    assert inputs(a,True)==inputs(b,True)
    assert all(inputs(a,False)[k]!=v for k,v in inputs(b,False).items())
    print('PASS identical training inputs, distinct test inputs')
    verify(root/'repeat',31,False)

    verify(root/'extra/real',61,True)
    ctl=rows(a,'controls')
    assert len(ctl)==27
    for x in ctl:
        k=x['target']
        for g in 'BD':
            assert int(x['same_as_'+g])==int(x['text_sha256']==ha[k,g])
        if x['group']=='D': assert x['text_sha256']==ha[k,'D']
    print('PASS 27 layout controls')
