"""Finite consistency tests for the three-gap expansion of A005434.
Python 3.9+. No external input. The brute-force checks are not a proof.
The free/forced gap rule and signed correction follow
https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f
"""
from collections import Counter
from itertools import accumulate,product
from functools import lru_cache

def brute(n):
    if n==0:
        return {()}
    out=set()
    for w in product((0,1), repeat=n-1):
        w=(0,)+w
        z=[0]+[k for k in range(1,n+1) if w[k:]==w[:-k]]
        out.add(tuple(v-u for u,v in zip(z,z[1:])))
    return out

@lru_cache(None)
def profiles(n):
    if n==0:
        return ((),)
    out=[]
    for p in range(1,n+1):
        for g in profiles(n-p):
            if 2*p>n or p==g[0] or (p%g[0] and p in accumulate(g)):
                out.append((p,)+g)
    return tuple(out)

def critical(g):
    # The outermost gap is constrained. The next three are free.
    if len(g)<4 or 2*g[0]>sum(g):
        return False
    if not all(g[i]>sum(g[i+1:]) for i in [1,2,3]):
        return False
    return g[0]>=sum(g[1:4])

def count_critical(N):
    coeff=[0]*(N+1)
    for t in range((N-14)//15+1):
        for g in profiles(t):
            for b in accumulate(g[::-1],initial=0):
                k=14+16*t-b
                if k<=N:
                    coeff[k]+=1
    for m in (2,4,8):
        for j in range(m,N+1):
            coeff[j]+=coeff[j-m]
    return coeff

def check_signed(n):
    for g in profiles(n):
        actual=Counter()
        for p in accumulate(g):
            if p==g[0] or p%g[0]:
                actual[p, (n+p)//p]+=1
        signed=Counter()
        signed[g[0],n//g[0]+1]+=1
        for p in list(accumulate(g))[1:]:
            signed[p,2]+=1
        for j in range(2,n//g[0]+1):
            signed[j*g[0],2]-=1
        assert {k:v for k,v in signed.items() if v}==dict(actual)

if __name__=='__main__':
    for n in range(17):
        assert set(profiles(n))==brute(n)
    for n in range(1,51):
        check_signed(n)
    C=count_critical(90)
    for n in range(1,91):
        assert C[n]==sum(critical(g) for g in profiles(n)),n
    print("Gap lists match all binary words through length 16.")
    print("Signed transition identities agree through length 50.")
    print("Exceptional class agrees at every length through 90.")
    print("Number of exceptional profiles at 90:", C[90])
