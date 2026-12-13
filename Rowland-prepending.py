import sys
from collections import Counter
def transition(k,p):
 h,a,E=k
 h-=p
 if a and a!=p:h=min(h,a-p if a%p==0 else a)
 return h,p if p<h else 0,tuple(sorted({e-p for e in E if p<e<h+p}|({p} if p<h else set())))
def choices(k):
 h,a,E=k
 return E[0] if E else h-1
def canon(g,n):
 h=n+1;t=b=0;E=set()
 for x in g:
    if b and x!=b:h=min(h,x-t+(b if x%b else 0))
    if x>t:E.add(x-t)
    b=x;t+=x
 a=g[0] if g else 0
 return h,a if a<h else 0,tuple(sorted(v for v in E if v<h))
def check(n):
 a=[int(x.split()[1])for x in open('counts2688.tsv').readlines()[1:]]
 hist=Counter()
 def walk(t,P,g):
    hist[t]+=1
    if g:
       k=canon(g[1:],n-t+g[0])
       assert choices(k)>=g[0],(k,g)
       v=transition(k,g[0])
       assert v==canon(g,n-t),(v,g)
    for p in range(1,n-t+1):
       if p<=t and (p not in P or any(p-b in P for b in P if b<p)):continue
       walk(t+p,{p}|{b+p for b in P},g+(p,))
 walk(0,set(),())
 hist2=Counter()
 def pre(t,k):
    hist2[t]+=1
    for p in range(1,choices(k)+1):pre(t+p,transition(k,p))
 pre(0,(n+1,0,()))
 assert hist2==hist and all(hist[t]==a[t]for t in range(n+1))
 print('ok',n,sum(hist.values()))
if __name__=='__main__':check(int(sys.argv[1]))
