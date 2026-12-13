# A signed estimate for the remaining constrained profiles

This is a new lower comparison for the plus sum $J(P)=\sum_{b\in P}(-1)^b$ on constrained births with newest weight $x\ge3$ at lengths $2000<s\le Y\le8000$. Include the empty and whole marks. Use $m$ gaps, $M=m+1$ marks and $t$ for the starting length. This comparison replaces the old net loss for those births, so its gains cannot be added to earlier credits on the same profiles.

## Two more conditional moments

At every mark $q$ of a constrained profile through 666 compute $mJ$ and $J^2$ by the [two-increment calculation](Rowland-26.md). The sign is constant along each pair of doubled strides. Add whole marks and ordinary children. On an ordinary child with new sign $e$ the moments become $mJ+J+e(m+1)$ and $J^2+2eJ+1$. The unconditional $m^iJ$ are obtained by summing $(-1)^q m^i$ over the [known marked moments](Rowland-marked-moments.md). The sum of $J^2$ without a mark likewise follows from the signed sum of the marked $J$. Summing each of $J,mJ,J^2$ over all marks must recover the corresponding unconditional statistic multiplied inside by $M$. The checks passed at each length, including Cauchy–Schwarz for both marked mixed moments. Totals with a marked position, in order, are 280737584514, 2553395587388 and 13001848219896.

## Directed estimates on the two smallest weights

Use all parents through 666 and the ordinary ones at 667 through 1334. At $x=3$ each mark $q$ contributes a progression $6t+3u-2q$ with signed sum $J+(-1)^q+2(-1)^u$. Sum exactly.

At $x=4$ the palindrome has the form $qbq$ including equal letters. The length is $8t+4u-2q-b$, and the signed sum is
$$
 J+(-1)^q+(-1)^b+(1+[b=q])(-1)^u.
$$
Handle $b=t$ exactly. For proper $b$ put $g=8t-2q$. For each choice of $b$ at least $K=\lfloor (Y-\max(g,2000))_+/4\rfloor$ arrivals occur, where the subscript plus means positive part before taking the floor. The sum of the constant terms across all $b<t$ is $mJ+m(-1)^q+J-(-1)^t$. Apply this on the first $K$ arrivals. For all extra arrivals charge $(d-J)_+$ with $d=1-(-1)^q$. At fixed $t,q$ the sum of $m(d-J)_+$ is at most
$$
 \frac12\left(\sum m(d-J)+\sqrt{\sum m^2\sum(d-J)^2}\right).
$$
All sums are over the same marked profiles. Bound the total number of extra arrivals over proper $b$ using the chord on $[0,t]$ with twelve right endpoints. Each arrival progression starts no earlier than $\max(2001,g-b+4)$, and each chord position pays for that progression less $K$. Every alternating part costs at most one for the entire actual progression, charged from the same earliest arrival, with one additional unit at $b=q<t$.

## Other terms

For each canonical palindrome with $f$ letters, write $h$ for the number of new marks of odd slope in $u$ and $e$ for the remaining new marks. The latter are even slopes, so their signs are those of the central letters of the corresponding odd-length palindromic prefixes. The odd slopes cost at most $h$ over all increments per assignment. Every assignment has at least $\lfloor(Y-\max(2xt,2000))_+/x\rfloor$ arrivals. On that many arrivals the constant terms over all injections sum to $(M+e)J(m)_{f-1}$, with falling factorial notation. Charge extra arrivals by $(-J)_++e$. On the omitted parents at three and four charge this bound on all arrivals.

Only after forming these nonnegative charges allow collisions. For each of the three largest discounts, use the lower frequencies from the [mixed estimate](Rowland-wave.md), using $x-1$ when $f=1$. At ordinary depth $D$ capped at five use the $D+1$ newest marks at upper locations $t/2^i$, then the earlier $m-D$ on the chord to $t/2^D$. The earliest arrival estimate is rounded up to an integer, at least 2001. The bound for the extra number is nonnegative also for assignments admitted by relaxing distinctness. Use the histogram by $t,m,D$, with the upper bound from the proper negative sign total plus the endpoint correction at $m>36$.

For $x\ge64$ instead use the [normalized count](Rowland-wave.md), exact through 512 and then with binned weights clamped from below to 513. Use $M^f$ assignments and at most $\lfloor(Y-(x+1)t)_+/x\rfloor$ increments, charging the old negative part plus the number of new marks. At $Y=2000$ this upper allowance on the full prefix is below $.048C(Y)$ even before enforcing the lower endpoint. An initial integral estimate gave $.236C(Y)$. The empty-parent pure runs always have nonnegative $J$.

## Comparison

The first pilot using only canonical frequencies and upper locations did not improve the estimate. The two new moments and the integer number of increments change that conclusion. Include an adverse $17C(\lfloor(Y-1)/2\rfloor)$ on odd $Y$ for the ordinary endpoint. Compare to the negative of the previous aggregate loss plus previous credits. Take the positive part of the improvement, then apply ordinary inheritance exactly once. Keep the weight-two contribution untouched. The gain at 65536 exceeds $.069 C$ in the calculation. An additional $10^{-5} C$ is deducted from the floating-point estimate before taking a floor. This allowance is a numerical guard and has no proof of rounding enclosure yet.

The [snapshot](Rowland-joint-sign.zip) uses the prior tables. Run the new marked build and restore.py, generate the negative histogram by reed/negseed.py, then run birth.py, floor.py, join.py, guard.py and checkhigh.py in that order. The latter two use the environment of jet/lock, the other Python calculations use navy/env. The direct computation had two independent static reviews. It improves a component estimate only.
