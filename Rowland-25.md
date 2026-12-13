# A proposed cutoff of $2^{25}$

This is an informal computer-assisted continuation of [the preceding draft](Rowland-26.md) on $2^{25}\le n<2^{26}$. Use its notation and assumptions. The [reproduction files](Rowland-25-verification.zip) take the completed 26 and uniform prefix directories and the original histogram directory as indicated in run.sh. Run that script in a fresh directory. These estimates depend on the earlier enumeration and arithmetic.

## A signed comparison above $H$

In [the upper calculation](Rowland-uniform-prefix.md) take $H=65536$, stopping at $2^{24}$, and retain all upper transport. Keep the low comparison through $H$ from the [27](Rowland-27.md) and [26](Rowland-26.md) calculations. Above $H$ omit direct losses on free doubles for either sign. For the plus sign only, omit strict singles from classes **2 through 5 only**. Those classes guarantee two consecutive ordinary steps. Take no additional direct credits above $H$.

Account jointly for all free doubles, and on the plus side all strict singles immediately following at least two ordinary steps. Some members may also have been charged a loss, which is harmless. As in the 27 calculation write the result from a profile of length $t$ with a mark $q$ and $h$ intervening ordinary steps as
$$
 Dt-q+\sum_{i=1}^{h+1}2^iu_i,\qquad j+ez_q+e\sum_i z_{u_i},
 \qquad D=4\cdot2^h,\quad u_i\ge1.
$$
For $h=0$ take only $q=t$. For the plus sign take $1\le h\le8$ as follows. Trace back through ordinary steps from the parent of the last ordinary step until the mark is whole, a constrained profile is encountered, or eight steps are reached. At each depth take the whole mark for all ancestors. Take proper marks only at constrained ancestors for $h<8$ and at all ancestors for $h=8$. The root contributes its whole mark only. A strict single in this group admits at least one backward step before meeting a constrained ancestor, unless the mark is already whole there, and the latter choice at depth zero gives exactly a free double. The ungrouped strict singles are still charged directly. Deleting the strict losses after just one ordinary step would miss proper marks of a constrained ancestor at depth zero.

For $q=t$ the cumulative sum of the base $j+ez_t$ over all profiles through each length is nonnegative for plus and at least $-2$ for minus. Through 2000 check old exactly. Above 2000 use the earlier prefix bounds $1.797,3.905$ through $H$ and $2.714,3.621$ thereafter. The constrained count is at most $1.453 C$ by the compact grid. The ordinary endpoint contribution has magnitude at most $17B(t)$ by pairing successive endpoints, where $B(t)=C(\lfloor(t-1)/2\rfloor)$. This is below $.12 C(t)$ by the earlier adjacent comparison or the grid check in the accompanying files.

For even $Y$ fix all increments except $u_1$. The number of positive $u_1$ with final length in $(H,Y]$ is nonincreasing in $t$, since the two endpoints have the same parity. Summing by parts gives a nonnegative plus contribution from the base. For minus only $h=0$ occurs, so the possible deficit is at most $2(Y/2)$. For odd $Y$ apply this argument at $Y-1$ and charge at most $m+2$ per last base, where $m$ is the gap count. For each increment the alternating sum on its interval costs at most one with that coordinate removed. At $h=0$ these costs together are at most $540C(\lfloor Y/3\rfloor)$ by the moment bounds 490 and 17.

At $h\ge1$ put $r=h+1$, $Z=(Y-(D-1)t)_+$. For a proper mark charge $1+(-j)_+$ for the base. The number of tuples is bounded by the volume
$$
 Z^r/(r!2^{r(r+1)/2})
$$
using a unit box to the left of each tuple. Omitting coordinate $i$ reduces the power by one and multiplies the coefficient by $r2^i$. Use zero charge for $Z=0$. In x2s.py use the original histogram through 2000, the transferred low table through $H$ and the high virtual parents thereafter. At each lower length let $c$ count parents, $M$ sum $m+1$, and $A$ sum $m(1+(-j)_+)$ on eligible proper-mark parents. Upper bounds use the transported negative weight and omit only known ordinary classes when constrained parents are required. The numerator over the same denominator is at most
$$
 A Z^r+r((D-2)(c+M)+4M)Z^{r-1}.
$$
Here $4M$ covers the odd last base with the first coordinate omitted. All these terms are increasing in caps and decreasing in the input length, as required for the two separate upper channels. The polynomial expansion in x2poly.py evaluates the sum by sorted breakpoints.

Use these absolute errors at the right endpoint divided by $C$ at the left endpoint in the earlier affine averaging recurrence. For plus start with the individual low ratios as in the 26 calculation. For minus start at $5.280$. The minimum lower bounds are $3.053$ and $4.562$, giving $9.159$ and $13.686$ at the main arguments.

## A periodic cancellation

Let $g$ range over translates and negatives of $(1,-1,-1,1,0)$. For a fixed $g$ the deficit from the absolute mark charge is $X(P)=\sum_{b\in P}(1-g(b))\ge0$. At each length through 666 compute the least total deficit over this family by the exact mark table. Bound the total of $mX$ below by allocating this deficit to the smallest gap counts first with capacity $2(m+1)$ per profile. All bounds hold uniformly in the translate and sign.

For a child at $4t+2u-q$ the old deficit persists and the two new marks add at least $\max(0,2w-4)$ in aggregate over an interval of $w$ increments. Indeed $g$ has interval sums of magnitude at most two on steps one and two. From 667 through $Y\le2000$ count increments for $q=t$ by
$$
 w=\lfloor(Y-3t)/2\rfloor_+-\lfloor(666-3t)/2\rfloor_+.
$$
For proper marks take the minimum analogous difference at $4t-q$ with $q=0,1$. Increasing $q$ by two cannot decrease the count. Apply these lengths to the two deficit sums and to the counts with weights one and $m$ respectively. This is the correction to the absolute constrained charge in the period-five calculation.

Continue the four cumulative lower bounds from 666 using ordinary births only, retaining the old statistics, with no new gain required. Use the exact recurrence through $H$ and the minimum ratio to $C$ on $[H/2,H]$ thereafter. For the new constrained charges in $(2000,Y]$ use even $Y$ and $q=t$ or the lower bound at $q=0$ respectively. Each old cumulative bound $L$ contributes
$$
 \sum_{j=1000}^{Y/2-1} L(\lfloor 2j/d\rfloor),\qquad d=3,4.
$$
For the two new marks use twice this sum with counts and upper endpoint $\max(2000,Y-4)$. Past $H$ include only complete blocks, with each argument through $\lfloor Y/d\rfloor-1$ occurring at least $\lfloor d/2\rfloor$ times. Sum $C$ by its binary recurrence. In the high comparison subtract the credit at the left endpoint divided by $C$ at the right. The maximum in m5hi.py is below 68.

## Shells

Use the previous $c_d$ with $l=25$ and cap $d$ at 224 in the short calculation. The minimum logarithmic argument is above 17.19, $K'$ exceeds .9 and a shift by 100 costs less than 1.01 by $U$. For the two length weights use the guards 45 and 1600 starting at $2^{20}$, covering even the argument at divisor 27. For the shells also use direct upper ratios. On each of 128 equal intervals in $n$ bound the denominator below by a supporting line to $C$ at the midpoint argument $n/8-1$. Bound $C(n/d+100)$ above by the chord through rounded-up arguments at the two ends. This also works for $(n+20)C(n/d+100)$ by convexity of the product. A linear fractional upper comparison takes its maximum at an endpoint. This is ratio.py. For first-derivative allowances at the large budgets through $(n+7)/7+2$ use 20 by $U$.

In vest.cpp track the sum of relative lengths of **proper** marks. Start with $1+(m+1)/2^d$ after $d$ ordinary steps. A run of multiplicity $v$ gives at most $v-1+k(V+1)/(k+v)$ with $k=1$ for free and two for strict. Restore the whole mark for the shell charge. Labels from 15 distinguish ordinary endings after general single runs, retaining the weaker $2/3$ length bound. At constrained births above 2000 of the form $s=4r+2u-q$ remove the intermediate mark $2r+u$ and, for $q=r$ with ordinary parent at $r$, also the whole mark. The transport to further children still uses every proper mark. Keep the old comparison for modulus five.

At the next ordinary length $v>2s$ the intermediate sign alternates with $u$ on an interval and costs at most $490F(v)$, where
$$
 F(v)=B(\lfloor(v-2)/3\rfloor)=C(\lfloor(v-5)/6\rfloor)
$$
for $v\ge5$, zero otherwise. For the removed whole mark fix $u$ and alternate over ordinary $r$. Its cost is at most $17\sum_{u\ge1}C(\lfloor(v-7-4u)/12\rfloor)$ with negative arguments zero. Each nonnegative argument $k$ occurs at most three times and $C(k)=B(2k+1)$ with $2k+1\le\lfloor(v-5)/6\rfloor$. This gives $51F(v)$. The restriction $s>2000$ and shell restrictions only shorten the intervals. We have $\sum_{2p<v}F(p)\le3F(v)$ by grouping $\lfloor(p-2)/3\rfloor$ and using $2\lfloor(p-2)/3\rfloor<\lfloor(v-2)/3\rfloor$. Thus after $h\ge1$ ordinary steps use $541\cdot3^{h-1}F$ times the earlier width $1.07 Y/(8\cdot2^h)$ at $Y=\lfloor(n+7)/(8-2^{-h})\rfloor$. Take the better of this combined estimate and the previous one at each depth. The totals are below 2.405 and 1.850.

## The remaining kernels

Use period.py with the translates of $(1,0,-1)$ and $(1,-1,1,-1,-1,1,-1,1)$. Both have interval sums of magnitude at most two. The 26 calculation without the additional credit gives cumulative absolute bounds $87C$ for the signed sums, taking absolute value after summation. The first six Pascal doublings in jsum.py give the following ancestor bounds in units of $C$. After three doublings use 218000 for the third raw moment and 30000 for the absolute signed second moment. After five use 6100 for the second raw moment. After six use 300 for the first.

* At $(7,14)$ the ancestor after tracing six ordinary steps has length below $2000\cdot2^5$. Use 6100 in place of 9800 in the surviving term, saving more than .192.
* At $(3,6)$ use the exact period-three kernel on $12s\le n-10$ for the survivors at depth six. Its value is twice a signed translate of the first pattern on the surviving mark, since multiplication by two reverses residues modulo three. The bound $87C$ propagates through the six ordinary steps. Beyond that interval the ancestor is below $2000\cdot2^6$, so use $300 c_d(1-(d/12-.00001)^{22})$ before the factor two, with $d=12-2/64$. The comparison follows as in the 28 calculation with upper derivative 22. This saves more than .402.
* At $(2,8)$ with odd $n$, replace the half-unit residual in the surviving term on $12s\le n-10$ by the second pattern times one half. Its translate may depend on $s$. At each fixed $s$ the first backward step gives a cumulative sum, so the uniform bound applies at that $s$ before summing. The saving exceeds .103.
* At $(8,16)$ for marks $b,c,d$ surviving $k<8$ steps to a constrained ancestor, let $a=N-32s+4b+2c+d-24$. On matching residues $a\equiv j\pmod8$ with $j\in\{0,1,12,13\}$ the kernel is the corresponding sign times $(1+\lfloor(a-j)/16\rfloor)_+$. Otherwise it vanishes. Replace that magnitude by $(N-32s)_+/16$. The error is at most $3+(4b+2c+d)/16$ and is needed only for $s\le N/(32-7/2^k)$. Opposite parities of $b$ exchange the signs of the principal term, or both give zero. Its absolute sum is bounded using $|J|(m+1)^2$ at the ancestor, lifted $k+1$ times with the last lift for the integration. For the error use the third raw moment and column eight of extra.cpp, the full relative length sum times $(m+1)^2$, both lifted $k$ times. At the upper budget $Y$ the weighted term uses $YC(Y)\le10C(2Y)$ by the upper derivative comparison. The ancestor length is at most $2^{-k}s$. After eight steps use the earlier pairing estimate with the above three-doubling bounds. Use the same free-mark charges as in the 26 calculation. The total is below .943. The other multiples of eight in the same short calculation cost below .334.

For preceding weights at least 16 use the 28 calculation, taking the smaller bound from the 26 split at half the length when the lower weight $h$ is at most 128 and there are at most eight old variables. With $f$ free choices in the preceding profile the old frequencies are at least $(2x-r)2^{f-i}$ for choice $i$, since at most total frequency $r$ was assigned to new marks. At divisors of 12 use the smaller multiplier $x+1$. Every other old mark has coefficient at least one. Use the same slope $(2x-r)h$ in the integrated case. Include the empty profile separately. Over all 64 intervals mixed25.py gives less than .110.

The 26 newest-weight calculation at exponent 25 gives less than .050 per negative degree. At smaller targets from $2^{22}$ use 10 by tail22.py and the earlier bounds. Thus $130c_{16}$ and the earlier polynomial allowance for the short empty cases fit within .004.

## Totals

The short costs before the three savings and outside the two separate weight-eight calculations are below 2.977 and 4.588. Use .083 for preceding weights nine to fifteen, .898 and .001 for singles including long runs, .102 for the polynomial terms and a further 2.633 for even indices. The combined upper bounds are 9.110 and 13.457 against 9.159 and 13.686. This would leave $2020\le n<2^{25}$ open. The original theorem and these calculations remain uncertified in Lean.
