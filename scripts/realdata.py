import json,random,gzip
from pathlib import Path
def dataset(case,seed):
    rnd=random.Random(seed)
    if case=='cmark':
        return dataset('bzip',seed)
    if case=='entities':
        parts=['&amp;','&quot;','&gt;','&lt;','&copy;','&nbsp;','&#8212;','&euro;']
        return ''.join('Order %d | %s | %s\n\n'%(i,rnd.choice(['NYC','Tokyo','Berlin']), ' '.join(rnd.choices(parts,k=18))) for i in range(11000)).encode()
    if case=='xmlwf':
        n=4500 if seed==42 else 58000
        return ('<products>'+''.join('<item id="%d" type="%s"><price>%d</price><name>%s &amp; Co</name></item>'%(i,rnd.choice(['book','bag','lamp']),rnd.randrange(9999),rnd.choice(['Brown','Smith','Lin'])) for i in range(n))+'</products>').encode()
    if case=='lua':
        return ('''math.randomseed(%s)
local items={}
for i=1,%s do items[i]=string.format("order-%%06d",math.random(999999)) end
table.sort(items)
local h=0
for i,s in ipairs(items) do h=(h*31+tonumber(s:match("%%d+")))%%1000000007 end
print(#items,h)
'''%(seed,12000 if seed==42 else 46000)).encode()
    if case=='stored':
        return gzip.compress(('\n'.join(chunks(seed))*3).encode(),compresslevel=0,mtime=0)
    if case=='check':
        if seed==42:
            return json.dumps([{"id":i,"body":"release notes for the development team "+str(i)} for i in range(30000)]).encode()
        return dataset('textjson',seed)
    if case=='links':
        return json.dumps([{'id':i,'body':'https://datacenter.example.org/api/v1/items?key='+''.join(rnd.choices('0123456789abcdef',k=rnd.randint(256,768)))} for i in range(19000)]).encode()
    if case=='bzip':
        return ''.join('## %s release %d\n\n- **%s** [%d](https://example.org/page/%d) updated \x60config.ini\x60 _again_.\n- Fix: check <user@example.org>, &amp; more.\n\n'%(rnd.choice(['Ubuntu','Windows','Mac','Linux']),i,rnd.choice(['Review','Build','Run','Test']),rnd.randrange(100000),i) for i in range(2800 if seed==42 else 4400)).encode()
    if case in ('gzip','json','zheap'):
        return json.dumps([dict(id=i,url='https://example.org/foo?i=%d'%i,value=rnd.random(),tag=['one','two',None,True,False,-3],name='abc '*(i%8)) for i in range(6000 if seed==42 else 15500)]).encode()
    if case=='sqlcli':
        if seed==42:
            return ''.join('select printf("%%d",%d), upper("hello"),substr("string",1,2);\n'%i for i in range(4000)).encode()
        return ''.join("select printf('%%d',%d),upper('hello'),substr('string',1,2);\n"%rnd.randrange(100000) for i in range(4000 if seed==42 else 6000)).encode()
    if case=='textsql':
        return ("BEGIN;\nCREATE TABLE t(n integer,s text);\n"+''.join("INSERT INTO t VALUES (%d,'%s');\n"%(i,x.replace("'","''")) for i,x in enumerate(chunks(seed)))+"COMMIT;\nSELECT sum(length(s)),sum(n) FROM t;\n").encode()
    if case=='textjson':
        return json.dumps([{'id':i,'body':x} for i,x in enumerate(chunks(seed))]).encode()
    if case=='unzip':
        return gzip.compress(('\n'.join(chunks(seed))*2).encode(),compresslevel=3,mtime=0)
def chunks(seed):
    rng=random.Random(seed)
    src=Path('input/corpus.txt').read_text(encoding='utf-8',errors='replace')
    pos=0
    while pos<len(src):
        n=rng.randint(512,4096)
        yield src[pos:pos+n]
        pos+=n
