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
for name,train_n,n,modes in [('join',4,1200,['biased','uniform','reversed','hotpath','batched']),('tiny',4,4200,['tiny']),('sqlite',8,48,['sqlite']),('zstd',4,50,['zstd'])]:
    src=Path('input',name).resolve()
    prof=w/(name+'.fdata')
    bolt(base,[src,'--instrument','--instrumentation-file='+str(prof),'-o',w/'train'],name+'-train')
    assert run([src,42,train_n,0])==run([w/'train',42,train_n,0])
    (out/prof.name).write_bytes(prof.read_bytes())
    bins={'A':src}
    info={}
    for g in 'ABCD':
        t=0
        if g!='A':
            bins[g]=w/(name+g)
            args=[src,'--data='+str(prof),'--reorder-blocks=ext-tsp','--no-threads','-o',bins[g]]
            if g=='D':args+=['--enable-exttsp-refinement']
            t=bolt(base if g=='B' else new,args,name+g)
            if g=='D':
                bolt(new,[*args,'--print-exttsp-refinement','-o',w/'audit'],name+'-audit')
                assert textsha(w/'audit')==textsha(bins[g])
        info[g]=textsha(bins[g])
        meta([name,g,*info[g],t])
        if name in ['join','tiny']:
            (out/(name+g+'.asm')).write_bytes(run(['objdump','-d','--disassemble=dispatch',bins[g]]))
    assert info['B']==info['C']
    rows=[l.split() for l in (out/(name+'-audit.log')).read_text().splitlines() if l.startswith('BOLT-REFINE:')]
    counts=Counter(row[1] for row in rows)
    coverage([name,len(rows),sum(int(r[2].split('=')[1]) for r in rows),*[counts[i] for i in ['accepted','unsupported','low-count','no-join','no-gain']]])
    if not counts['accepted']:assert info['B']==info['D']
    if name=='join':assert counts['accepted']>0
    if name=='tiny':assert not counts['accepted']
    for mode,case in enumerate(modes):
        times={g:[] for g in bins}
        rng=random.Random(935)
        for r in range(-3,rounds):
            order=list(bins)
            rng.shuffle(order)
            ref=None
            for i,g in enumerate(order):
                start=time.perf_counter_ns()
                ret=run([bins[g],2026+r,n,mode]).strip()
                ms=(time.perf_counter_ns()-start)/1e6
                if ref is None:ref=ret
                if ret!=ref:raise RuntimeError((case,r,g,ret,ref))
                raw([case,r,i,g,ms,ret.decode()])
                if r>=0:times[g].append(ms)
        a,b,c,d=[med(times[g]) for g in bins]
        lo,hi=interval([v/u for u,v in zip(times['B'],times['D'])])
        row=[case,a,b,c,d,100*(1-d/b),lo,hi,b/d]
        summary(row)
        print(case,*[round(x,3) for x in row[1:]],flush=True)
print('PASS: outputs and default .text checks',flush=True)
