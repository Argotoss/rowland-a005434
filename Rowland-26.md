# A proposed cutoff of $2^{26}$

This is an informal computer-assisted continuation of [the preceding draft](Rowland-27.md) on $2^{26}\le n<2^{27}$ under the earlier assumptions. Keep the notation there. The [verification files](Rowland-26-verification.zip) use the completed preceding calculation and the [uniform prefix calculation](Rowland-uniform-prefix.md).

## Exact signed marks through 666

The program marked.cpp uses the same [fixed-border enumeration](Rowland-projection.md) as marks.cpp. Through length 666 record both a count and the sum of $J(P)=\sum_{b\in P}(-1)^b$ for each proper mark on each constrained ending. For the last two free increments split each excess over one by parity, moving the length and marked position by both slopes at once. The existing four signed sums before the final endpoint acquire the sign of that endpoint. Take the two progressions with double strides, on which the signs are fixed. In a pure run with $m$ gaps of size $p$, the statistic is $m+1$ for even $p$ and $(m+1)\bmod 2$ otherwise. Use signed overflow traps.

For the third case in the preceding signed argument use this exact data through 666 on the plus side. At each constrained $b$ with proper mark $q$, enter the count and the sum of $J+(-1)^q$ directly at $Db-q$ before convolving the increments. The program checks the sums against the earlier count, proper signed sum and gap-weighted signed sum for every length. Subtract the former estimate on these same inputs to obtain the correction, including the comparison at $T$. This evaluates the entire proper-mark part of case three at $T$, since $3b+2\le2000$ implies $b\le666$.

The lower estimate from allpl.py on $H/2$ through $H$ now exceeds $3.603C$. Use all the individual estimates to start the [averaging argument](Rowland-positive.md). On the 128 cells of width 256 from $H/2$ to $H$ take the minimum normalized lower bound rounded down in billionths. Initialize the numerator at the actual integer lower bound for $S_+(H)$. For the next cell add the lower ratio 128 cells earlier times the increment of $C$. Use the smaller of the normalized bounds at the two ends before subtracting the previous direct damage and applying the earlier high credits. On each cell this comparison holds because the inherited expression is affine in $C$. The lower bound in hpl.py is $2.714 C$ through $2^{47}$. The available main terms are therefore 8.142 for odd indices and 10.863 for even indices.

For the modulus-five statistic in [the earlier shell argument](Rowland-28.md), use the exact maxima across the five translates from the same count table through 666. Above 666 take the same absolute costs as before. The program g5.py obtains 87 in place of 92.

## Shell adjustments

Use $l=26$ in the earlier $c_d$ with $d\le384$. The minimum logarithmic argument is above 17.41. The derivative of $K$ exceeds .9. The 1.01 shift factor suffices since at the smallest argument the upper logarithmic derivative is below 15 and the relative shift is at most $101/174762$. The shift cost decreases thereafter by the formula for $U$.

For $d=23,27,30,32,36,42$ replace the previous product with the dyadic upper endpoint by a bound for the actual product. With $Y=\lceil(n+20)/d\rceil$,
$$
 (n+20)C(Y)\le dY C(Y)\le (l-3)d C(2Y)/2.
$$
This follows by the upper differential comparison at $2Y$. For the analogous shell and modulus-five factors at lengths at most $(n+7)/7+2$, use $l-2$ as the upper logarithmic derivative in place of $l+3$. The relevant lengths in those comparisons are the upper budgets, all large enough for the differential comparison. Use small-mark cutoff 256 in the shell, width $272/8$, and the allowance 1.07 for the large-mark width. For the free alternation the additive width is at most $15/8$ while the main width exceeds 32. The modulus-five cutoff remains 512. The 44 and 1600 weight bounds now start at $2^{21}$, with 45 allowed for the former.

For the whole mark at $4r+2u-q$, when $r$ ends ordinarily and $q$ is proper, distinguish the preceding length $p$. At $q=p$ use just the count bound 17. For proper marks at constrained $p$ use the first constrained mark moment lifted first to $r$, then through the integration. In both cases retain the earlier coefficient 12.25. For the other proper marks $q\le r/4$, so $7(4r-q)\ge26.25r$ and the coefficient after integration becomes 13.125. The multipliers are .875 and .9375 respectively, from dividing 24.5 and 26.25 by twice the slope 14.

## Large marks and high moments

Put $p(P)=\#\{b\in P:b>t/2\}$ at length $t$. In powers.cpp use the earlier compact transfer through $2^{27}$ for the cumulative moments
$$
 M_{jk}(w)=\sum_{t\le w,P}(m+1)^j p(P)^k,\qquad j+k\le8.
$$
After a free run of multiplicity $v$ only the $v$ new endpoints can be above half. A strict single may also allow the immediate predecessor, because the next older mark is less than the new gap, which is at most half the new length. For $v\ge2$ the previous length is below half by strict growth. Thus use $v$ for free and $v+1$ for strict, with upper multiplicity plus one for the large blocks. Keep these moment charges on all births including ordinary ones. They use the actual cap at the creation of the row in the upper calculation. Add the seed contributions through 2000 using the previous raw moment of order $j+k$. For the following computations split into 64 equal cells, with $b$ the next endpoint plus 12 and the comparison count at the left endpoint.

For the normalized newest weight tail let $x$ be the lower weight and $f$ the number of free choices. The symbol inserted at the $i$th free step appears at least $2^{f-i}$ times counting its descendants, since every later free step doubles all previous occurrences and a constrained extension retains the previous prefix. These sets of occurrences are disjoint, including when two symbols agree. If the assigned mark is at most half the old length $t$, each of these occurrences adds at least $t/2$ to the baseline length $(x+1)t$. For $f\le8$ and a subset $I$ of the $f$ choices at or below half, charge
$$
 M_{|I|,f-|I|}\left(\left\lfloor\frac{2b}{2(x+1)+\sum_{i\in I}2^{f-i}}\right\rfloor\right).
$$
Take the smaller of this sum over subsets and the old raw bound. At larger $f$ keep the old bound. Tail26.py gives .004 at each negative degree, and a factor of two at the earlier targets from $2^{23}$.

For $x=8$ and $2\le h\le8$ with $8\mid y$, apply this rule to the exact frequency list $q$. With $j=|I|$, $k=|q|-j$ and $d=9+y+\frac12\sum_{i\in I}q_i$, the integrated charge is at most
$$
 \frac{d}{y}\sum_{w=0}^{\lfloor b/d\rfloor} M_{jk}(w).
$$
Indeed at most one negative degree occurs for each older increment and its count is bounded by $(b-dt)_+/y$. The sum in intpowers.py includes the whole upper cell at every integer argument. All these pairs together cost below .130.

## More pairing in the kernel at eight and sixteen

Follow eight ordinary steps. At a constrained ancestor of depth $k<8$ keep the smaller of the earlier chord charge and the pairing estimate. In the latter take $d=32-7/2^k$. For the paired choices the loss per pair is at most $2+s/2^{k+2}$. Use the constrained cubic raw moment lifted $k$ times. For unmatched choices use the second absolute signed moment lifted $k+1$ times, the last lift for the integration. In refine.py that moment uses the previous jgrid.cpp data above 2000 and the larger cubic raw bound below. In the final surviving case the ancestor length is strictly below $2000\cdot2^4$. The earlier Pascal calculation gives the two constants 294000 and 42600.

At a most recently created ordinary mark use the previous cancellation bound eight for fixed older increment $u$. Put $d=32-7/2^i$ for $i$ later ordinary steps. By the shift-free propagation of the earlier draft, the cost before the factor eight and the mark moment is at most
$$
 2^i C(\lfloor (N-16u)/(2d)\rfloor)
$$
when $16u\le N$. For $i=0$ use the ordinary parent directly. For $i\ge1$ use $2^{i-1}F(t)$ at the last length $t$ and sum through $\lfloor(N-16u)/d\rfloor$. Integrating the decreasing bound over $u$ from zero and using the binary recurrence gives at most $2^i(d/16)c_d$ in normalized units. Replace $d/16$ by two. The seven possible nonempty subsets cost a total moment factor $3A_2+3A_1+A_0$. The entire family costs below .917.

## Totals

The three shells cost below 2.604 and the modulus-five family below 1.785. The short pairs outside the two new calculations cost below 1.826 and 2.947 in the two parities. The other short costs are .012 for the preceding weights nine to fifteen, .328 and .001 for singles including long runs, .070 for the polynomial terms and a further 1.330 at even indices. The normalized preceding-weight tail costs below .388. Use .008 for the two newest-weight tails and .002 for the smaller-target tails and short empty cases.

Together with .130 and .917 above, these add to less than 8.08 and 10.53 against 8.142 and 10.863. This would leave $2020\le n<2^{26}$ open. This draft and the original statement remain uncertified in Lean.
