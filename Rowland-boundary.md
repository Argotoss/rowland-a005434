# A direct estimate for the three boundary terms

Exploratory calculation on $2^{19}\le n<2^{20}$. It improves one component of the method of [20](Rowland-20.md), without claiming the interval or a certified error estimate. Continue the [signed suffix comparison](Rowland-22.md) and [pairing](Rowland-paired.md). Put $X=\lfloor(n-1)/8\rfloor$. Each of three shells has $s>X$, $8s-b\le n+7-4i$, $i=0,1,2$. On a mark $b$ the sign is $(-1)^b$ up to the overall sign.

## Data

Reconstruct upper cumulative counts and first moments $Z_0,Z_1$ through 82000. Use the actual table through 2000, then add all ordinary children directly from earlier cumulative moments and the cumulative constrained masses from the dense grid. All convolution kernels used against increments of these upper sums must be nonincreasing. The empty profile is included.

At constrained length $t>0$ the profile has $m$ gaps, $M=m+1$ marks, alternating sum $J$, relative mass $V=\sum b/t$. Bound the relative mass of marks of either adverse sign, and that mass times $M$. Use the full whole mark. At most $l=\min(m-1,\lfloor(m+|J|+1)/2\rfloor)$ nonzero proper marks can be adverse. They have total relative mass at most $l(2m-l-1)/(2m)$ by taking the largest ranks on the gap chord. Use $|J|=M$ when the sign is unknown. Through 666 use also the known total proper relative mass. Allocate that mass to the largest gap counts first with capacity $(m-1)/2$ on each profile, obtaining upper bounds also after multiplication by $M$. Take the minimum at each length. At lengths above 2000 use the existing full relative sums in columns 38 and 39. In an integral involving the actual $t$ factor, use a nonincreasing upper envelope above 2000. For $t(Y-zt)_+^p$ this means replacing $t$ in both places by $\max(t,Y/((p+1)z))$, with the step at $p=0$ treated directly.

## Constrained endings

For terminals other than the weight-two births use the [residual grid](Rowland-80.md). Only lengths above 2000 matter at the terminal. With $r=\max(0,8-(n+7)/s)$ the number of marks capable of contributing is zero for $r>1$ and at most $1+m(1-r)$ otherwise, by the chord. For the grid upper sums use $[r\le1]+M(1-r)_+$ to keep each coefficient decreasing. Alternatively one may use $r$ on the count when charging $(1-r)M$, provided the grid allocation dominates jointly at each earlier source. The former, safer alternative suffices.

At $s=4R+2u-q$ use the earlier paired estimate for the whole. For the intermediate mark $2R+u$ alternation over $u$ on an interval costs one, with $R\le (n+7)/22$. Indeed $8s-2R-u\ge22R+15u$.

For an old mark $b$ created at an ordinary length $2t+v$ with $k$ further ordinary steps to $R$, put $d=4-2^{-i}$ if $q$ is an endpoint at depth $i\le k$ from $R$, or $d=4-2^{-k-1}$ if $q$ precedes $b$. The latter case uses the full first moment at $t$, each former case the count. Hold all increments except $v$ fixed. The admissible interval in $v$ costs at most one by alternation. Necessarily
$$
 (d-2^{-k}/8)R+2u\le Y=(n+7)/8 .
$$
Set $v=0$ to upper bound the remaining count by the simplex volume
$$
 \frac{(Y-D2^{k+1}t)_+^{k+1}}{2(k+1)!D^k2^{k(k-1)/2}},\qquad D=d-2^{-k}/8.
$$

Otherwise trace $b$ to a constrained ancestor of length $t$ followed by $k$ ordinary steps. For each fixed assignment at most $(b+23)/16$ possibilities for $u$ remain. For $q$ later than this ancestor at depth $i<k$, take $d=4-2^{-i}$, $w=0$. Otherwise take $d=4$ and $w=1$ for $q=t$, or twelve equal upper rectangles on $[0,1]$ for the proper choices of $q/t$ with multiplier $M$. The volume for the $k$ steps is at most
$$
 (Y-(2^kd-w-1/8)t)_+^k/(k!d^k2^{k(k-1)/2}).
$$
Use the indicator for power zero. For the linear part use $t$ times the adverse relative sums. The constant term uses the full counts of marks. The empty ancestor has only $b=0$. Allow $(k+1)23/16$ times the ordinary chain simplex at $Y/3$ for $0\le k\le16$. The factor $k+1$ allows every choice of $q$.

## After trailing ordinary steps

At the whole ordinary endpoint sum by alternation in its increment, costing $Z_0(\lfloor(n+7)/14\rfloor)$. Charge all inherited marks at the first two slots above $X$ separately. For any further ordinary mark before the last endpoint, fix its immediate successor length $v$. Alternating in the marked length costs at most $Z_0(\lfloor(v-3)/4\rfloor)$, zero at $v<3$. Propagate a fixed-terminal bound $f$ by $f'(s)=\sum_{2v<s} f(v)$. After $k$ such propagation steps use the endpoint $U=\lfloor(n+7)/(8-2^{-k-1})\rfloor$. Since $b\le U/2^{k+1}$, the remaining slots cost at most $U/(8\cdot2^{k+1})$ times the propagated maximum. A trial erroneously applied the cumulative lift to a fixed-terminal bound and was discarded.

For the signed width $E(y)/y$ at the last constrained ancestor, keep the low estimate, residual relative weight and paired whole term. At weight two use $2/3+8/y$ times $Z_1(\lfloor y/3\rfloor)$ for the intermediate mark. At a freely created old mark use the first simplex formula with $D=d$, $Y=y$, and extra factor $1/(2^kd)$ since $b/y\le 1/(2^kd)$. At a mark traced to a constrained ancestor use the second simplex formula without the subtraction of $1/8$ in the length coefficient, integrating also $u$ to give power $k+1$ and factor $1/(2(k+1))$. Use the factor $t/y$ on the adverse relative sums instead of the full terminal width. This bounds every cutoff in the width definition. At slots $j\ge3$ the number of thresholds hit by $b$ is at most $b/8$.

## Diagnostics

The signed width term after all lifts costs .708 or .725 per shell. The earlier estimate was .870 or .887. Whole and inherited ordinary alternation together cost .046. At a weight-two terminal the old terms cost .035 and .039, and the intermediate term .0011. Numbers are from exploratory floating-point programs. In the first diagnostic of the weighted integral the envelope used a minimum instead of a maximum and gave a wildly inflated answer. Corrected before recording these numbers. The larger interval remains open.

For the relative mass quota, the adverse sign may vary with the threshold. On each profile at every threshold the number of adverse proper marks above that threshold is bounded by the number among the largest $l$ nonzero proper ranks. Use that single dominating set before summing over thresholds. The alternative using all proper marks still applies. Independent static review checked this step and the new simplex formulas, but did not check the numerical computations.

The residual chord cost in resbound2.py is .334 per shell using the decreasing coefficients, including the whole term. Charging the first two ordinary slots explicitly by twice the upper first moment through half the parent cutoff costs .087. This replaces .059 from a preliminary survey that retained larger-length constants. The empty ancestor correction is below .000070. Use .066 or .077 for the paired whole. Indicative totals after multiplying by three are then 3.949 or 4.033, inclusive of small rounding slack. The terms are estimates, not an extension of the verification interval.

The scripts depend on the previously generated low, residual, and paired inputs and the same working directory layout as in 20. Create center/tmjd with pilotcap.py using active21/weights.py. Only that file from the script is needed. The later runs used the environment set by center/lock32, with the older paths in env22 available. The first number labelled terminal in ends.py belongs to a discarded alternative for ordinary marks. Use ord3.py instead. Several diagnostic programs import earlier exploratory code and produce unrelated output. The archive is a research snapshot, not a standalone checker.
