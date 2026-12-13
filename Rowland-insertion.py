from collections import Counter
from math import gcd,isqrt
import sys
N=int(sys.argv[1])
a=[int(x.split()[1]) for x in open(__import__('pathlib').Path(__file__).with_name('signed2000.tsv'))]
def divisors(n):
 return sum(1+(d*d!=n) for d in range(1,isqrt(n)+1) if n%d==0)
def profiles(p=(),t=0,g=(),u=(),tie=False,limit=N+1):
 yield g,u,limit
 for h in range(g[-1] if g else 1,N-t+1):
    if h<=t and (h not in p or any(h-j in p for j in p)):continue
    ordinary=h>t
    v=h-t
    equal=ordinary and tie and u[-1]==v
    yield from profiles((h,)+tuple(j+h for j in p),t+h,g+(h,),u+(v,) if ordinary else u,ordinary or (h==g[-1] and tie), min(v,limit) if equal else limit)
seen=set()
layers=Counter();four=Counter();tab=Counter()
for g,u,limit in profiles():
 seen.add(g)
 if not g:continue
 t=sum(g)
 layers[t]+=1
 four[t]+=divisors(t) if g==(t,) else 0
 for L in range(1,min(limit,g[0],N-t+1)):
    w=gcd(L,*(v for v in u if v<=L))
    four[t+L]+=divisors(w)
    for p in range(1,w+1):
       if w%p==0:tab[(p,)*(L//p)+g]+=1
assert all(v==1 for v in tab.values())
for g in seen:
 if not g or g[0]==g[-1]:continue
 assert tab.pop(g)==1
assert not tab
assert layers==four
assert all(a[j]==layers[j] for j in range(1,N+1))
print('all profiles including empty',len(seen),'last count',layers[N],'proper lifts',sum(layers.values())-sum(map(divisors,range(1,N+1))))
