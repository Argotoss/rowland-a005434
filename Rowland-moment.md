# A cumulative moment for run extensions

Proposed bridge to control signed errors over an unbounded interval. The finite starting bound is still required. Use the notation $B,C$ of the finite-kernel draft. All logs below are to base two. At length budget $X$ put
$$
 L=\log_2 X,\quad Z(L)=L-\log_2 L,\quad
 A(L)=.58 Z(\max(43,L)),\quad
 M=m+64,\quad q=\log_2 M+2.5-A(L).
$$
Use $A(43)$ at $X=0$. Count recent runs with multiplicity at most seven, capped at six, with $d=6$ at the root and a reset to zero for a multiplicity of eight or more. Put
$$
 (e_0,\ldots,e_6)=(1.2,1.15,.75,.40,.19,.075,0),\quad
 P_X(m,d)=M^2 2^{q_+^2+e_d q_+},\quad
 R(X)=C(X)^{-1}\sum_{|P|\le X} P_X(m(P),d(P)).
$$
The sum includes the empty profile. These weights are evaluated at the common budget, including for all shorter lengths.

For $X\ge2^{47}$ we aim to prove
$$
 R(X)\le1.032\max_{x\le X/2}R(x)+.11\max_{x\le 2X/3}R(x).
$$
The benefit is geometric control across scales with an exponent below $\log_2(3/2)$. In the interior of a dyadic block the second maximum can include the current block. The price per doubling is therefore at most $1.032/(1-.11)$.

## Elementary estimates

For $1.49\le g\le 2$, put $y=\lfloor X/g\rfloor$. The fractional estimate in the finite-kernel draft gives
$$
 C(y)/C(X)\le e^{1/2}g^{-Z(L)+2+\log_2 g+.001}\le14g^{-Z(L)}.
$$
Here $Z(\log_2 y)\ge Z(L)-\log_2 g-.001$. The leading factor 14 can be reduced to 5.3 for $g\le14/9$. For integers $0\le u\le L$,
$$
 C(\lfloor X/2^u\rfloor)/C(X)\le 2^{-u Z(L)+u(u-1)/2+0.1u}.
$$
Indeed at the $i$th step with $y=\lfloor X/2^{i+1}\rfloor\ge1$, the ratio is at most $(L-i+2)/(2y+2)\le(L+2)2^i/X$.

## Single gaps

For ordinary free single children sum over the target length $n\le X$ at each step. The parent budget $y=\lfloor(n-1)/2\rfloor$ is at most $X/2$. Consequently $q$ decreases, $e_d$ does not increase, and the moment factor is at most $(65/64)^2$. Use $\sum_{n=1}^X C(\lfloor(n-1)/2\rfloor)=C(X)-1$. The missing unit covers the empty profile since $R(0)=4096$.

For a strict single with complementary suffix $b$, $b<t/2$, with $t$ the parent length. For $d=0$ we have $b/t\le1/9$. Indeed the latest run consists of at least eight copies of a gap $p$ on a tail of length $s$. A strict choice has to delete this entire run and at least the first gap $h$ of that tail. If the run began freely, $s<p$. Otherwise $s<h+p$ by Fine–Wilf, so $b<p$ and $t\ge9p$. For $d\ge1$ there are at most $7(d-1)$ choices with $b/t$ exceeding $\beta_d=\min(1/2,(2/3)^d)$. Indeed a choice deleting at least the last $d$ runs leaves at most this fraction by strict growth. Other choices end inside runs 2 through $d$ since the first run must be deleted, also when the profile has fewer than $d$ runs. Set $\beta_0=1/9$. For the regular choices the length factor is $g_d=2-\beta_d$, so at budget $\lfloor X/g_d\rfloor$ the drop in $q$ on extension is at least
$$
 D_d=.56\log_2 g_d-\log_2(65/64).
$$
For each $d$, $2D_d+e_d-e_{\min(6,d+1)}\ge1$. Thus the ratio of the exponential parts of the moments times $2^q$ is bounded by $1.2$. Indeed for $q\le D_d$ its logarithm is at most $q-q_+^2\le1/4$. For larger arguments the log is nonincreasing by the displayed slope test. The checks of $2D_d+e_d-e_{\min(6,d+1)}$ give lower bounds $1.032,1.010,1.019,1.026,1.022,1.040,1.002$, respectively. 

For the regular slots the suffix length at the first qualifying cut is at most $\beta_d t$. If there are $r$ consecutive cuts from there through the last gap, convexity of the suffix lengths bounds the fraction at zero-based index $i$ by $\beta_d(1-i/(r-1))$ when $r>1$. Including any forbidden intermediate cuts only increases the count. Thus in order of decreasing suffix fraction we may charge one extra atom at $\beta_d$ and $m/64$ slots at each $\beta_d(1-j/64)$ for $0\le j<64$. Indeed the upper count through any fraction $z$ of the list is at most $1+mz$, and the discrete left endpoints increase that bound. Apply this to the indicator of meeting the length budget.

Use $m\le2^{q+.58Z(L)-2.5}$ with $q$ taken at the parent budget corresponding to the individual fraction. Define
$$
 f(g,Z)=e^{1/2}g^{-Z+2+\log_2 g+.001},\qquad g_{dj}=2-\beta_d(1-j/64).
$$
The regular slots excluding the extra atoms cost at most the maximum of $R$ through $2X/3$ times
$$
 (65/64)^2\,1.2\cdot2^{-2.5}\sum_{d=0}^6 \frac1{64}\sum_{j=0}^{63} f(g_{dj},Z(L)) 2^{.58 Z(L)}.
$$
Since $g_{dj}>2^{.58}$, evaluate at $Z(47)$. The seven terms including the prefactor are below $.000059,.07934,.02281,.00116,.000222,.000092,.000054$. For the exceptional strict choices and extra atoms use a combined quota of 36 per profile with $g=1.5$. The exponential part of the moment does not increase, so the coefficient is at most $36(65/64)^2 f(1.5,Z(47))<.00001$.

## Other short runs

For strict $2\le v\le7$ take budget $y=\lfloor X/2\rfloor$. At $v=2$ the drop in $q$ is at least $.56-\log_2(66/64)>.51$. For larger $v$ take instead $y=\lfloor X/(1+v/2)\rfloor$, giving a drop at least $.56\log_2(2.5)-\log_2(71/64)>.58$. The state exponent never increases. Thus $m$ times the exponential moment ratio is at most $1.2\cdot2^{.58Z(L)-2.5}$ by the same calculation. The total strict coefficient is at most
$$
 6(71/64)^2\cdot1.2\cdot 2^{.58Z(L)-2.5} (L+2)/X<.00001.
$$
For free runs with the same range of $v$, count possible gaps at length $t$ by $(X-(v+1)t)_+/v$. Summing this product with the parent moment uses at most
$$
 \frac{1}{v}\sum_{n=1}^X C(\lfloor(n-1)/(v+1)\rfloor)\max_{x\le X/3}R(x).
$$
For $Y=\lceil2X/(v+1)\rceil+2$, each term $C(i)$ appears at most $v+1$ times and $2i<Y$. The sum divided by $v$ is at most $(v+1) C(Y)/v$, by $C(2k)=1+2\sum_{i<k} C(i)$. Here $Y\le .67 X$. The moment grows by at most $(71/64)^2$, hence these terms cost less than $.00001$ times the maximum through $X/3$ by the fractional estimate.

## Long runs

For $2^h\le v<2^{h+1}$ with $h\ge3$ let $u=h-1$ and $y=\lfloor X/2^u\rfloor$. Necessarily $t\le y$. There are at most $X$ pairs of multiplicity and gap per parent in a block, since the gap is positive and at most $X/2^h$. This counts both types together. The exponent after extension is $e_0=1.2$.

When $2^h\le M$ we have $M'\le3M$. The drop in $q$ is at least $.56\min(u,L-43)-\log_2(M'/M)$. For $h=3,4$ use $M'/M\le1+2^{h+1}/64$ and otherwise $M'/M\le3$. The drop exceeds $.6$. Thus $(q'_+)^2+1.2q'_+\le q_+^2$ and the ratio of the two moments is at most 9. Use the doubling bound twice and monotonicity of $C$: summing the fewer than $L$ blocks costs at most $9LX\,2^{-2Z(L)+1.2}<.00001$ times the maximum of $R$ through $X/4$.

When $2^h>M$, we have $h\ge7$. Let $p=\min(h+1.585,L+.01)$, so $M'\le2^p$ by $m+v\le X$. Each parent contributes at least $2^{12}$ to its own moment. With $w=(p+2.5-.58 Z(L))_+$ the log coefficient per block is at most
$$
 2p+w^2+1.2w+L-12-uZ(L)+u(u-1)/2+.1u.
$$
This is convex on each of the intervals in $7\le h\le L$ cut by $h=L-1.575$. At the three endpoints it is at most $-L/2$. For checking, replace $Z(L)$ by $.881L$, valid since $L\ge47$. The resulting quadratics or linear expression after adding $L/2$ have negative values and derivatives at 47 and nonpositive second derivatives throughout. The sum of the coefficients is thus less than $.00001$.

Combining these estimates gives the stated recurrence for $R$.

## Signed drift beyond the finite interval

Put $H_*=2^{47}$ and $F_k=\max_{x\le2^kH_*}R(x)$. The inequality just proved gives $F_k\le1.16^k F_0$. Suppose for either sign in the cumulative note that $S(x)=\sum_{t\le x} J(t)\ge\eta C(x)$ on $H_*/2\le x\le H_*$. For $X>H_*$ write $k=\lceil L-47\rceil$. With $h=J-TJ$ we have
$$
 \sum_{H_*<t\le X} h(t)\ge -C(X)F_k\,2.85\cdot10^{-8}\,2^{-.56(L-47)}.
$$
Here are the individual charges divided by $C(X)F_k$. They may include nonordinary children below the starting point since we charge the absolute values of their whole statistics.

* Ordinary rows contribute at most one per parent by alternation, hence at most $f(2,Z)/4096$. For strict singles use the 64-piece chord with $\beta=1/2$ for all states, without exceptions. The charge per child is at most $m+2$, with $m(m+2)\le M^2$ and $240(m+2)\le M^2$. The total is at most
$$
 \frac{f(1.5,Z)}{240}+\frac1{64}\sum_{j=0}^{63} f(1.5+j/128,Z).
$$
The average at $L=47$ is less than $2.101\cdot10^{-8}$. Here $f(1.5,Z(47))<2.368\cdot10^{-7}$.
* Strict runs with $2\le v\le7$ cost at most $6 f(2,Z)$, using $m(m+v+1)\le M^2$. For the corresponding free runs use the earlier sum with $Y=\lceil2X/(v+1)\rceil+2$ and $(m+v+1)/M^2\le1/64$. Use $g=1.49999$ at $v=2$ and $g=1.99999$ for $3\le v\le7$. The cost is at most $(1.5/64)(f(1.49999,Z)+5 f(1.99999,Z))$. The functions at these two arguments start below $2.37\cdot10^{-7}$ and $4.42\cdot10^{-12}$. All the displayed $f$ terms decrease at least as fast as $2^{-.56(L-47)}$, by differentiating $Z$.
* For long runs the block $u=h-1\ge2$ (using $h$ here as a multiplicity index) costs at most
$$
 X\left(1/64+2^{u+2}/4096\right)2^{-u Z+u(u-1)/2+.1u}
$$
by $m+v+1\le M+2^{u+2}$. The log is convex in $u$ on $[2,L-1]$. At $u=2$ the bound is at most $.046 L^2 2^{-L}$. At $u=L-1$ use $Z\ge.881L$ and the coefficient in parentheses at most $2^{L+1}$ to get an even smaller bound. Thus the sum costs at most $.046 L^3 2^{-L}$, starting below $3.5\cdot10^{-11}$ with faster decay.

Summing the charges gives the stated constant. The prefix recursion is
$$
 S(X)=S(H_*)+\sum_{H_*<t\le X} S(\lfloor(t-1)/2\rfloor)+\sum_{H_*<t\le X}h(t).
$$
The same identity with $C$ in place of $S$ has zero final sum. Hence at block $k$ one only loses the current error from the previous minimum, since every argument in the middle sum lies in the preceding range, possibly including earlier blocks. Consequently for every $X\ge H_*/2$,
$$
 S(X)/C(X)\ge\eta-\frac{2.85\cdot10^{-8}\cdot1.16}{1-1.16\cdot 2^{-.56}} F_0\ge\eta-1.56\cdot10^{-7}F_0 .
$$
For example $F_0\le650000$ and $\eta\ge.12$ would suffice. These are hypotheses on a finite calculation. Positivity of this signed prefix would still leave the pointwise terms in the original problem to control.

