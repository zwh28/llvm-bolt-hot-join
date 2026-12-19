"""Run inside the v2.0 image, with the completed real suite mounted at /results."""
import csv, hashlib, subprocess, tempfile, sys
from pathlib import Path as P
d=P(sys.argv[1]) if len(sys.argv)>1 else P('/results/real')
with (d/'build.csv').open() as f:
    h={(x['target'],x['group']):x['text_sha256'] for x in csv.DictReader(f)}
with tempfile.TemporaryDirectory() as tmp, (d/'controls.csv').open('w',newline='') as out:
    w=P(tmp)
    writer=csv.writer(out)
    writer.writerow(['target','group','accepted','same_as_B','same_as_D','text_sha256'])
    for name,g in h:
        if g!='B':continue
        for variant,extra in [('D',[]),('N',['--exttsp-refine-no-ties']),('T',['--exttsp-refine-target-only'])]:
            log=subprocess.check_output(['new/bin/llvm-bolt','input/'+name,'--data='+str(d/(name+'.fdata')),'--reorder-blocks=ext-tsp','--no-threads','--enable-exttsp-refinement','--print-exttsp-refinement',*extra,'-o',w/'out'],text=True)
            hits=sum(line.startswith('BOLT-REFINE: accepted') for line in log.splitlines())
            subprocess.run(['objcopy','-O','binary','--only-section=.text',w/'out',w/'text'],check=True)
            sha=hashlib.sha256((w/'text').read_bytes()).hexdigest()
            if variant=='D':assert sha==h[name,'D']
            writer.writerow([name,variant,hits,int(sha==h[name,'B']),int(sha==h[name,'D']),sha])
            print(name,variant,hits,sha==h[name,'B'],sha==h[name,'D'])
