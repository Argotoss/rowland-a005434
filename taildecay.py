from tailcheck import *
for r0,rate,cap in [(7,77,26),(8,115,27)]:
 vals=[]
 for r in range(r0,160):
    for f in range(1,r+1):
        a=shape(r,f)
        vals.append(max(check(l,r,f,a)+up(rate*(l+1)*128,100)for l in range(max(100,r),max(100,r+42)+1)))
 total=sum(1<<max(0,up(k,W))for k in vals)
 print(r0,total,2**cap)
 assert total+1<2**cap
