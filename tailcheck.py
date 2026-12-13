from math import comb
from functools import lru_cache
# Logarithmic bounds are rounded outward in units of 1/128 bit.
W=128
def up(a,b):
    return -((-a)//b)
@lru_cache(None)
def loghi(n):
    return (n**W-1).bit_length()
def loglo(n):
    return loghi(n)-1
def shape(r,f):
    c=r+1-f
    bounds=[]
    for i in range(c+1):
        a=c-i
        s=a*10000//5849
        k=loghi(f+s+3*2**(i+1))
        cost=k*a+up((130*s+650*(i+1)+107*(s+f))*W,100)
        bounds.append(cost+loghi(comb(s+f,s)*(s+1)))
    return max(bounds)+loghi(c+1)
def marks(y,f):
    e=max(0,f-2)
    d=max(43,y)
    q=up(58*(W*d-loglo(d)),100)-W*5//2
    return e*q+e*e*(W//4) if f>=2 else -6*W
def check(l,r,f,base):
    y=l+1-r
    e=max(0,f-2)
    m=marks(y,f)
    if y<43:
        m=min(m,e*loghi(2**y+64),f*loghi(2**y+1)-12*W)
    u=r-3
    c=-u*(W*(l-3)-loghi(l-3))+W*u*(u-1)//2+up(W*u,10)
    p=up((19110+215*max(0,y-47))*W,1000)
    return c+p+m+base
def main():
    vals=[]
    for r in range(7,160):
        for f in range(1,r+1):
            b=shape(r,f)
            k=max(check(l,r,f,b) for l in range(max(64,r),max(64,r+42)+1))
            vals.append((k,r,f))
    # Sum upper bounds in units of 2^-64
    total=sum(1<<max(0,64+up(k,W)) for k,_,_ in vals)
    print('largest log units, r, f',max(vals))
    print('sum in units of 2^-64',total)
    assert total < (1<<44)-1
if __name__=='__main__':main()
