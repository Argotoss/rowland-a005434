# Two identities for signed contributions

Let $U(x)$ count all profiles through length $x$, including the empty one. Let $S(x)$ sum their signed mark counts, $J(P)=\sum_{b\in P}(-1)^b$, including both 0 and the length. Set
$$
 E_d(A)=\sum_{t,P,b\in P}(-1)^b[dt-b\le A]-S(\lfloor A/d\rfloor)
$$
for $d\ge2$, and use zero for negative arguments. In the weight-two contribution take $A=n+7-4i$ with $0\le i\le2$. Each shell now has its own anchor, so account separately for the shift from $\lfloor(n-1)/8\rfloor$ if using the earlier main term.

Write $X=\lfloor A/d\rfloor$, $Y=\lfloor A/(d-1)\rfloor$. On profiles ending in an ordinary step, the exact shell contribution is
$$
 \sum_{u\ge1}E_{2d}(A-du)
 -[Y\text{ odd}]U(\lfloor(Y-1)/2\rfloor)
 +[X\text{ odd}]U(\lfloor(X-1)/2\rfloor).
$$
For an inherited mark substitute $s=2t+u$. The whole mark contributes on $X<s\le Y$, and counts at $2j+1,2j+2$ agree. This proves the formula.

At a constrained step after an ordinary one put $s=4t+2u-q$, with $q$ any mark in the parent and $u\ge1$. The whole mark contributes
$$
 \tfrac12\sum_{j=X+1}^Y\big(S(\lfloor(j-2)/4\rfloor)+E_4(j-2)+(-1)^jV_4(j-2)\big),
$$
where $V_4(A)$ counts marks with $4t-q\le A$ without signs. Indeed the parity filter on $q$ is $q\equiv j\pmod2$. The alternating $V_4$ contribution is bounded in absolute value by its final term since it is nondecreasing. All coefficients of $E_4$ are nonnegative.

For $g=(1,-1,0,0,-1,1,0,0)$ indexed periodically, put $X(P,a)=\sum_{c,d\in P}g(a+2c+d)$ and $Y(P,a)=\sum_{c,d\in P}g(a-2c+d)$. Adjoin $s=2t+u$ and $2s-q$ to $P$ to form $H_q$. Over a block of eight consecutive $u$ the mean of $\sum_{q\in P}J(H_q)X(H_q,a)$ is
$$
 (|P|+1)J(P)X(P,a)+Y(P,a)+\sum_{q\in P}g(a-q).
$$
Indeed expand into three labels of frequencies $4,2,1$. Let each label use an old mark, the intermediate or the whole with slopes $0,1,2$. Every slope sum not divisible by eight averages to zero by the opposite signs four positions apart. Besides the all-old choice the only surviving patterns are $(2,0,0),(1,2,0),(1,1,2)$. Their respective contributions after summation over $q$ are $JX,Y$ and the single sum above. Boundary blocks and the remaining constrained endings need additional estimates.

The independent check in identities.py generates 8,266 profiles through 38 by the no-split period test, compares every count with the existing table, and verifies the ordinary formula for $d=4,8,16,32$ at every threshold with complete data. It verifies the whole-mark formula at each of the 38 endpoints and the period-eight average at 4,880 choices of profile and translate. These checks are finite.
