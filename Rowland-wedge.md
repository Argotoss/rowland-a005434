# Estimates below the previous cutoff

Exploratory calculations on $2^{20}\le n<2^{21}$, continuing [the previous interval](Rowland-21.md). The target on this interval is still open. All estimates use the same normalized units with denominator $C(\lfloor(n-1)/8\rfloor)$. The accompanying archive depends on the earlier calculation files.

## Stopping an assignment bound early

At any node in the assignment sum, an unassigned mark can be upper bounded by $M=m+1$ choices at no length cost. For a profile of length $t$, splitting a mark of coefficient $w$ into choices above and below half costs $Q$ choices above and $M$ choices below, with the latter increasing the coefficient of $t$ by $w/2$. Here $Q$ counts the marks strictly above half. Process the largest remaining coefficient first. Take the smaller of the unsplit bound and the sum of the two recursively split bounds at every node. The same holds for sums integrated over a previous positive increment. This comparison is on the entire sum for that branch, including all lengths.

At newest weight $x\in\{2,3,4,6\}$ and preceding weight $h\ge16$, the kernel has negative coefficients no smaller than $-1$. Indeed the numerator cancels $1-z^x$ leaving $(1-z)\sum_{j=0}^{12/x-1}z^{jx}$. The translates by multiples of $y\ge(x+1)h$ are disjoint. The earlier bound $12/x$ can therefore be dropped in this range. In the first of 64 cells this change alone improves the upper estimate from 1.323 to 1.272. Taking the adaptive minimum gives below .074. One reason for this large change is that the low part of the mixed-moment table uses $M$ also for $Q$. At $(x,h)=(8,32)$ with no recent labels, the unsplit integral gives .0151 instead of .835. Omitting all splits outside the small cases at seven and eight also fails badly, with a bound over 500.

## Conditioning by parity

For a fixed adverse position modulo an even weight, order the labels by increasing power of two dividing their frequencies. The two possible adverse positions differ in parity. After all odd frequencies have been assigned, at most one position remains. For a frequency with exact two-part $v\ge2$ and $2v\mid x$, fix all other labels with the same two-part first. Then the parity of that label is forced, since the later labels vanish modulo $2v$. The pilot uses only unique such frequencies. In a pair calculation the modulus must divide the other weight as well. If a later summation uses interval cancellation, keep that as a separate estimate before taking a minimum.

Split each label at half. For a particular pattern with $r$ high and $j$ low labels, $z$ of the low parities forced, a bound is
$$
 Q^r M^{j-z}((M+|J|)/2)^z
 \le 2^{-z}Q^r(M^j+(2^z-1)M^{j-1}|J|).
$$
For the sum weighted by the relative length of one low label, leave it unrestricted and force at least $(z-1)_+$ of the others. The first term then uses $VM^{j-1}Q^r$ and the correction can use $V\le M/2$. Here $J$ is the signed count of all marks, $V$ the sum of their relative lengths. The upper grid for mixed powers with $|J|$ stores their products with the existing multiplicity cap and high-mark cap.

For the low data with $t>0$, $Q$ is at most two unless the least period $p<t/4$. In that case $Q=1+\lfloor(t-1)/(2p)\rfloor$, since all periods below half are multiples of the least one, by the period difference rule. For the excess of $Q^r$ over $2^r$ charge every profile of length $p+(t\bmod p)$ after increasing its gap count by $\lfloor t/p\rfloor-1$. This overcounts by allowing every shortened profile. Charge $|J|$ by $M$ only on this excess. The resulting single-weight estimate for 9 through 32 changes from 3.804 to 2.083. The two special medium terms change from 1.411 and .204 to .627 and .110. These are parts of the error estimate.

## Long runs

Write $v_i$ for multiplicities and $g_i$ for successive distinct gaps in construction order. Then $g_i\ge 1+\sum_{j<i}v_j$, by $g_{i+1}\ge v_i g_i+1$. Thus
$$
 t\ge m+\sum_{j<i}v_i v_j,\qquad m-\max v_i\le 2(t-m)/m .
$$
For the largest run, its new marks alternate if the gap is odd. If the gap is even all its new marks have one sign. In a suffix ending at the whole mark, the signed sum as the cut moves across that run is affine in the number included. Its absolute maximum occurs at an end, bounded by the number of outside marks or by $|J|$ plus that number. Thus the maximum absolute signed suffix is at most $|J|+1+\lfloor 2(t-m)/m\rfloor$ and also at most $(M+|J|)/2$. The numerical gain from using this in the rank bound was limited. Handling run lengths 8 through 31 directly also gave very little improvement. Profiles with over 128 gaps accounted for over 95 percent of the fourth raw moment bound near length 64000.

## Low shell refinement

Through 666 use the fixed-mark counts directly. For a constrained endpoint $s$ from 667 through 2000, retain the exact whole and the contributions at $t$ and $(s+q)/2$ for the births $s=4t+2u-q$, with $q$ any mark in the parent and $u>0$. The ordinary part of the fixed-mark counts at $t$ is restored by prefix sums, so the counts at each of these two known positions are available.

The unknown proper positions can first be charged by $(m_s-1)s/2$ per profile by the ordered gap chord. On the above births the remaining proper positions have sum at most $(m-1)t/2$, for $m$ gaps at the parent, while $m_s=m+2$. In the pair of endpoints $s-1,s$ with $s$ even, a given $t,q$ contributes once exactly when $4t+2-q\le s$. Deduct at least $((m+1)(s-1)-(m-1)t)/2$ there. For $q=t$ use the first moment directly. For proper $q$ allocate the largest $q$ first to the smallest $m$, with capacity $m$ at each profile. This minimizes the deduction at every paired endpoint since inclusion is by descending $q$ and the coefficient of $m$ is positive. Do not deduct for a last unpaired endpoint. Every unknown mark of length $b$ contributes at most $b/8$ slots from the third slot on. Keep the exact running maxima of signed sums on the known portion. The pilot improves the three-shell bound from 4.934 to 4.601.

## Direct integration

For $k$ ordinary steps from $t$, the new length is $s=2^kt+\sum_{i=0}^{k-1}2^iu_i$ with $u_i\ge1$. At $h=4x$, if $0\le w\le at$ then convexity bounds the difference $(N-hs+w)_+-(N-hs)_+$ by $w/(at)$ times the difference at $at$. For the latter the sum over increments is bounded by the integral over the full positive orthant, since the difference decreases in each coordinate. It is
$$
 \frac{(N-(2^kh-a)t)_+^{k+1}-(N-2^kht)_+^{k+1}}
 {h^k(k+1)!2^{k(k-1)/2}}.
$$
This avoids the earlier loss from inflating $t$ to $s/2^k$. For $k>0$ the expression is convex in $N$, and dividing by $t$ gives a nonincreasing function of $t$, by integration in $a$. Thus on a bin $[l,r]$ charge the value at $l$ times $r/l$ and take a decreasing majorant before using cumulative upper counts. At $k=0$ use the smaller of $ar$ and $(N-(h-a)l)_+$ at the right endpoint in $N$. The mask test uses the sum of the high coefficients plus half the low coefficients for $a$. The ratio $w/(at)$ can be bounded with the weighted-mark estimate above.

In the 64-cell mixed calculation the largest upward rounded value was 0.073187727 or less, at the first cell. With $k=0,\ldots,7$ the direct integration pilot gave displacement bounds 1.365, .181 and .518 at eight, seven and five respectively. The pilot treats the positive-part displacement only. In particular at five do not discard the old depths beyond seven. The direct discrete shell lift with 32 consecutive target indices per comparison reduces the inherited part per shell from .938 to .709, or the three-shell estimate to 3.915. These are exploratory floating-point estimates, without a combined certificate at exponent 20.
