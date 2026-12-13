# Additional positive contributions to the plus prefix

This note strengthens the computer-assisted [uniform prefix estimate](Rowland-uniform-prefix.md) on $65536\le x\le2^{47}$. It uses the same assumptions and original plus-sign data. The proposed lower bound here is $S_+(x)\ge1.571 C(x)$. The argument does not address the other terms of the margin by itself.

Use $T=2000,H=65536,z_t=(-1)^t$ and $j(P)=\sum_{b\in P}z_b$. Retain all profiles at lengths through $T$, and only ordinary continuations once past $T$. Within this family select the ones whose last member through $T$ has $m\le36$ gaps and $j>0$, omitting the empty seed. Keep this selection fixed, even if $j$ later becomes negative. The integer program credits.py counts these families using the existing histogram. It records counts and sums of $j,m,mj$ for the selection. For a new ordinary endpoint $t$ one adds one to $m$ and $z_t$ to $j$. Denote the selected count and signed sum at $t$ by $n_t,p_t$ and the all-retained count by $a'_t$.

## Additional credits below H

The earlier proof charges negative parts by upper estimates, then recovers some positive contributions. All new comparisons below hold cumulatively from $T+1$ to every endpoint through $H$.

**Repeated free gaps.** For a retained parent at $t>T$ append $2\le v\le8$ copies of a free gap $g>t$. Put $B=v$ for even $g$, $B=v\bmod2$ otherwise, and $\Delta=vz_t$ or $-(v\bmod2)z_t$, respectively. The earlier direct loss majorizes $(B-j)_+$ at that birth on each light row. On broad rows it majorizes $(-j)_++v$, which suffices as well. This follows by the same prefix comparison used for the loss in near4.cpp, since the nonseed charge at each parity is precisely this increasing function of $-j$ or its majorant. The earlier free-run credits in rises are for seed parents only. The true child value plus the charge is at least $\max(j,B)+\Delta\ge0$. Bound the maximum below by $j$ on selected parents and by $B$ on the other retained ones. Thus at length $t+vg$ recover
$$
 p_t+B(a'_t-n_t)+\Delta a'_t .
$$
The program sums two progressions for each $t,v$, with strides $2v$.

**Earlier strict contributions.** For $2\le r\le8$, take a selected profile at length $q>T/(2^{r+1}-1)$, followed by $r$ ordinary steps with increments $u_i\ge1$ to $t$, followed by the strict cut leaving $q$. The cut is allowed because the latest gap is free and the prefix passes at least two gaps. Its length $2t-q$ exceeds $T$. Each marked child occurs only once, since the overlap identifies $q$ and the number of intervening steps. For this last strict edge the previous credits from near4.cpp and refund3.hpp arrive no earlier than $2t$. If aggregated over children, they are bounded by their summed true positive parts delayed to that time. In particular the extra credits issued after a delayed strict crossing use a later parent bound, never an earlier one. At thresholds between $2t-q$ and $2t-1$ we may additionally credit the actual child value $j(P_q)+z_q+\sum_i z_{u_i}$, which is at most its positive part. For all larger thresholds the net additional credit is zero. This argument also works if a child had no delayed credit.

In generating functions, put $w=2^{r+1}$ and $b=w-2$. Sum the advance and reversal at degrees $(w-1)q+b$ and $wq+b$ with signs plus and minus. The initial weights are $p_q+z_q n_q$ in one array and $n_q$ in a second. Apply $\prod_{i=1}^r (1-Z^{2^i})^{-1}$ to both for the free increments. Then add to the first array the second multiplied by $\sum_{i=1}^r(1-2/(1+Z^{2^i}))$, since each increment starts at one with a negative sign. This is the advance stream in credits.py.

Propagate the combined corrections $f$ by $G(t)=G(t-1)+G(\lfloor(t-1)/2\rfloor)+f(t)$ from zero through $T$. The prefix argument permits signed corrections since the combined direct comparison is valid at each threshold. On $H/2\le t\le H$ the improvement is at least $.7455 C(t)$, so take $2.542 C(t)$ on this starting interval.

## Recoveries above H

Write $P,M,U,A$ for the prefix sums of $p_t$, selected $mj$, $n_t$ and $a'_t$. The exact calculation in poshi.py gives $A\ge10.86 C$ and $P\ge17.9 C$ from 1000 through $H$, as well as $U\le6C$, $M\ge275 C$ from $H/2$ through $H$. Continue the same families. The bounds for $A,U$ persist by ordinary propagation. For $P$ the direct error through $x>H$ is an alternating sum of the nondecreasing selected counts, of magnitude at most $6 B(x)$. This uses $n_t=U(\lfloor(t-1)/2\rfloor)$ above $H$. To retain 17.9 use also $P\ge18 C$ on $[H/2,H]$, as checked by the program. For $M$ the inherited $P$ is positive and the alternating term is bounded by the selected sum of new gap counts at $x$, at most $1500 B(x)$ by the earlier raw moment bound. The sum of the normalized losses over doubling intervals for this latter term is at most $1500\sum_{k\ge16}(k+3)2^{-k}<1$, and the analogous sum with 6 is below .1. Hence $M\ge274 C$ through $2^{47}$ above $H$.

In the high table the free double loss majorizes $\Phi(j)+2$ per birth. The residual is at least $j_++2+\Delta$. For each profile through length $k$, take ordinary children at $2k+1$ and $2k+2$ with the same parent and use the same gap $g>2k+2$ in both free doubles. The child lengths straddle no even boundary. The two $\Delta$ cancel, and the two positive parts together are at least twice the positive part before these ordinary steps. Thus for $k\ge1000$ the residual over pairs for each $g$ is at least $4A(k)+2P(k)\ge79 C(k)$. Through $Y$ the credit above $H$ is at least $79(R(Y)-R(H))$, where
$$
 R(Y)=\sum_{k\ge1000} C(k)(\lfloor Y/2\rfloor-3-3k)_+.
$$
With $w=\lfloor Y/2\rfloor-3=3t+r$, use $8\sum_{k\le t}(t-k)C(k)=C(4t+4)-4(t+1)-C(2t+2)$ by twice summing the binary recurrence. Multiply this sum by three, add $r(C(2t+2)-1)/2$, and subtract $w(C(2000)-1)/2$ for a lower bound. Round each $C$ in the indicated direction on the existing grid, and take $R(H)$ exactly.

The strict single losses above $H$ majorize actual negative parts. For selected parents of length $t>t_0=\lfloor 2H/3\rfloor$, every strict single child exceeds $H$. As the last gap is ordinary there are $m-1$ such children and the sum of their signed values is $mj-z_t-z_{\rm previous}\ge mj-2$. Delay positive credits to $2t$. Thus for $x=\lfloor Y/2\rfloor>t_0$ the additional credit is at least
$$
 \max(0,262C(x)-M(t_0)+2U(t_0)).
$$

In the integer averaging calculation subtract the lower credits at the left endpoint divided by $C$ at the right endpoint from the upper normalized loss in each cell. The maximum revised damage is below .971 according to poshi.py. This proves the claimed improvement subject to the earlier hypotheses.
