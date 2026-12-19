#!/usr/bin/env python3
"""Run from the lab directory. All workloads share the same command interface."""
import csv,hashlib,os,random,statistics,subprocess,sys,tempfile,time
from pathlib import Path
from collections import Counter
med=statistics.median
out=Path(sys.argv[1]).resolve()
out.mkdir(parents=True,exist_ok=True)
rounds=int(os.getenv("ROUNDS","31"))
cpu=sorted(os.sched_getaffinity(0))[len(os.sched_getaffinity(0))//2]
os.sched_setaffinity(0,{cpu})
tmp=tempfile.TemporaryDirectory()
w=Path(tmp.name)
base=Path('base/bin/llvm-bolt').resolve()
new=Path('new/bin/llvm-bolt').resolve()
def run(args):
    return subprocess.check_output(list(map(str,args)))
def table(name,cols):
    f=open(out/(name+'.csv'),'w',newline='',buffering=1)
    writer=csv.writer(f)
    writer.writerow(cols.split())
    return writer.writerow
def textsha(path):
    run(['objcopy','-O','binary','--only-section=.text',path,w/'text'])
    data=(w/'text').read_bytes()
    return len(data),hashlib.sha256(data).hexdigest()
def interval(ratios):
    rng=random.Random(123)
    samples=sorted(med(rng.choices(ratios,k=len(ratios))) for i in range(5000))
    return 100*(1-samples[4874]),100*(1-samples[124])
def bolt(tool,args,name):
    with open(out/(name+'.log'),'w') as f:
        t=time.perf_counter_ns()
        subprocess.run([tool,*args],check=True,stdout=f,stderr=subprocess.STDOUT)
        return (time.perf_counter_ns()-t)/1e6
raw=table('raw','case round order group ms output')
summary=table('summary','case A B C D gain_pct ci_lo ci_hi speedup')
meta=table('build','target group text_bytes text_sha256 bolt_ms')
coverage=table('coverage','target visited candidates accepted unsupported low-count no-join no-gain')
print('CPU',cpu,'rounds',rounds,flush=True)
(out/'run.txt').write_text(f'cpu={cpu} rounds={rounds}\n'+run([base,'--version']).decode())
from realdata import dataset
import json,bz2,gzip
def digest(b):return hashlib.sha256(b).hexdigest()
seed=int(os.getenv('SEED','80521'))
cases=[('check',[],['check','links']),('bzip',['-c'],['bzip']),('gzip',['-c'],['gzip','unzip','stored']),('zheap',['-c'],['zheap']),('sqlcli',[':memory:'],['sqlcli','textsql']),('json',[],['json'])]
cases+=[('cmark',[],['cmark','entities']),('xmlwf',['-d',str(w)],['xmlwf']),('lua',['-'],['lua'])]
if os.getenv('SUITE')=='ablation': cases=cases[:1]
if os.getenv('SUITE')=='new': cases=cases[-3:]
ablate=table('ablation','case group ms gain_pct ci_lo ci_hi')
decisions=table('decisions','target group functions')
flags={'P':'--exttsp-refine-only=parse_string/1','F':'--exttsp-refine-only=cJSON_Delete',
       'N':'--exttsp-refine-no-ties','T':'--exttsp-refine-target-only'}
def invoke(path,opts,data):
    with open(w/'stdin','wb') as f:f.write(data)
    return measure(path,opts)[1]
def measure(path,opts):
    xml=bool(len(opts)==2 and opts[1]==str(w) and opts[0]=='-d')
    if xml:(w/'STDIN').unlink(missing_ok=True)
    with open(w/'stdin','rb') as f,open(w/'stdout','wb') as o:
        start=time.perf_counter_ns()
        subprocess.run([path,*opts],stdin=f,stdout=o,check=True)
        ms=(time.perf_counter_ns()-start)/1e6
    if xml:
        assert not (w/'stdout').read_bytes()
        return ms,(w/'STDIN').read_bytes()
    return ms,(w/'stdout').read_bytes()
def verify(case,b,r):
    if case=='xmlwf':assert r.startswith(b'<products>') and r.count(b'<item ')==58000
    if case=='lua':assert int(r.split()[0])==46000
    if case=='cmark':assert r.count(b'<h2>')==4400
    if case=='entities':assert r.count(b'<p>')==11000
    if case=='bzip':assert bz2.decompress(r)==b
    if case in ('gzip','zheap'):assert gzip.decompress(r)==b
    if case in ('unzip','stored'):assert gzip.decompress(b)==r
    if case=='json':assert json.loads(r,parse_float=lambda x:round(float(x),9))==json.loads(b,parse_float=lambda x:round(float(x),9))
    if case in ('links','check'):
        items=json.loads(b); h=total=0
        for item in items:
            n=len(item['body'].encode());total+=n
            h=(h*131+item['id']+n)%(1<<64)
        assert list(map(int,r.split()))==[len(items),total,h]
manifest=table('inputs','case seed bytes input_sha256 output_sha256')
(out/'settings.txt').write_text(f'cpu={cpu} seed={seed} rounds={rounds}\n')
for name,opts,tests in cases:
    src=Path('input',name).resolve()
    prof=w/(name+'.fdata')
    bolt(base,[src,'--instrument','--instrumentation-file='+str(prof),'-o',w/'train'],name+'-train')
    train=dataset(name,42)
    result=invoke(src,opts,train)
    assert invoke(w/'train',opts,train)==result
    manifest([name,42,len(train),digest(train),digest(result)])
    (out/prof.name).write_bytes(prof.read_bytes())
    bins={'A':src}
    info={}
    groups='ABCDPFNT' if name=='check' else 'ABCD'
    chosen={}
    for g in groups:
        t=0
        if g!='A':
            bins[g]=w/(name+g)
            args=[src,'--data='+str(prof),'--reorder-blocks=ext-tsp','--no-threads','-o',bins[g]]
            if g in 'DPFNT':args+=['--enable-exttsp-refinement']
            if g in flags:args.append(flags[g])
            t=bolt(base if g=='B' else new,args,name+g)
            if g in 'DPFNT':
                key=name+('' if g=='D' else g)+'-audit'
                bolt(new,[*args,'--print-exttsp-refinement','-o',w/'audit'],key)
                chosen[g]=[l.split()[-1].split('(*')[0] for l in (out/(key+'.log')).read_text().splitlines() if l.startswith('BOLT-REFINE: accepted')]
                decisions([name,g,' '.join(chosen[g])])
                assert textsha(w/'audit')==textsha(bins[g])
        info[g]=textsha(bins[g])
        meta([name,g,*info[g],t])
    assert info['B']==info['C']
    if name=='check':
        print('Ablation hits:',chosen,flush=True)
        assert set(chosen['D'])=={'parse_string/1','cJSON_Delete'}
        assert chosen['P']==['parse_string/1'] and chosen['F']==['cJSON_Delete']
        assert len({info[k] for k in 'BFPD'})==4
        assert info['F']==info['N']
    rows=[l.split() for l in (out/(name+'-audit.log')).read_text().splitlines() if l.startswith('BOLT-REFINE:')]
    counts=Counter(row[1] for row in rows)
    coverage([name,len(rows),sum(int(r[2].split('=')[1]) for r in rows),*[counts[i] for i in ['accepted','unsupported','low-count','no-join','no-gain']]])
    hits=[l[-1].split('/')[0] for l in rows if l[1]=='accepted']
    print(name,hits,flush=True)
    assert bool(hits)==(info['D']!=info['B'])
    for sym in hits:
        for g in ('BDPFNT' if name=='check' else 'BD'):
            (out/(name+'-'+sym+g+'.asm')).write_bytes(run(['objdump','-d','--disassemble='+sym,bins[g]]))
    for case in tests:
        options=['-d','-c'] if case in ('unzip','stored') else opts
        data=dataset(case,seed)
        ref=invoke(src,options,data)
        verify(case,data,ref)
        manifest([case,seed,len(data),digest(data),digest(ref)])
        sha=digest(ref)
        times={g:[] for g in bins}
        rng=random.Random(seed)
        for i in range(-3,rounds):
            order=list(bins);rng.shuffle(order)
            for j,g in enumerate(order):
                ms,value=measure(bins[g],options)
                if value!=ref:raise RuntimeError((case,i,g))
                raw([case,i,j,g,ms,sha])
                if i>=0:times[g].append(ms)
        a,b,c,d=[med(times[g]) for g in list(bins)[:4]]
        lo,hi=interval([v/u for u,v in zip(times['B'],times['D'])])
        row=[case,a,b,c,d,100*(1-d/b),lo,hi,b/d]
        summary(row)
        if name=='check':
            for g in 'DPFNT':
                ci=interval([v/u for u,v in zip(times['B'],times[g])])
                ablate([case,g,med(times[g]),100*(1-med(times[g])/b),*ci])
        print(case,*[round(x,3) for x in row[1:]],flush=True)
print('PASS: application outputs, profiles and code checks',flush=True)
