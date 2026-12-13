# Raw moments on the intermediate range

This note uses the same computer-assisted counts as [the signed prefix estimate](Rowland-uniform-prefix.md), with extra output for the plus sign. All logarithms are binary except in exp. Write $M=m+64$ for a profile with $m$ gaps. At $64\le L=\log n\le256$, for every $0\le y\le n+13$ we use
$$
 \sum_{t\le y,P} M^j\le A_j C(y),\qquad
 A_0=25,\qquad A_j=2^{p_j+.05(L-64)},\qquad
 (p_1,\ldots,p_8)=(12,19.5,27,35,49,70,90,111).
$$
Each sum includes the empty profile. These estimates concern total counts, with no restriction on the signed statistic.

## Starting values

Apply sharp2.py to the extra output of p12.cpp. The same prefix domination used for the quadratic moment works for every increasing function of $m$. Use the exact input rows by gap count through 2000, then the upper endpoints of the gap bins at each low cell, with every nonnegative cell count rounded up to an integer. In each high cell aggregate the cumulative mass with common cap $M$, including the bound $m\le X_{i+1}$, under upward rounding. Round this aggregated mass up to an integer as well. The denominator is the exact $C$ at the left endpoint. Through $2^{47}$ the resulting bounds for orders zero through seven are
$$
 (24,3505,562833,92431959,17346047781,7847039561924,
 17188965266483726,90222990184543934726).
$$
For the eighth moment use $R_8$ in [the interpolation note](Rowland-interpolated.md). Before applying the history factor, use the larger exponent coefficient $1.2$ throughout and use the same integer mantissa bound as in the signed calculation with the shift by three. Through 2000 the polynomial ratio to $M^2$ is bounded by the maximum of $(m+1024)^8/M^2$ for $0\le m\le2000$ and the earlier bound on the second moment is 104112. The exponential part is one throughout the low cells. The resulting maximum before history is below $2^{94}$, hence $R_8\le2^{108}$ through $2^{47}$.

## Continuing the eighth moment

Use the [original moment proof](Rowland-moment.md) and its interpolation with $k=8$. We claim that on the first seven doublings from $2^{47}$ a factor $2^{.037}$ per doubling suffices. For short runs the regular strict sum from the interpolation note, evaluated at $Z(47)$ using the prefactor 1.24, is below .016061. The exceptional strict singles, strict multiplicities two to seven, and free multiplicities two to seven each cost below .00008. For example the second bound is
$$
 6(71/64)^2\cdot1.2\cdot 2^{.58 Z(47)+.5}\cdot 49/2^{47}<.000076.
$$

Write $l=\log X$ for the current budget. In a long block $2^h\le v<2^{h+1}$, if $2^h\le M$ use the same exponential comparison as before. At $h=3$ use the polynomial ratio $(1+16/1024)^8$ and two doublings. For $h\ge4$ use $3^8$ and three doublings. Including the history factor the combined coefficient is at most
$$
 2^{14+l}[(1+16/1024)^8 2^{-2Z(l)+1.2}+l\,3^8 2^{-3Z(l)+3.3}]<.00001.
$$
For $2^h>M$ and $7\le h\le l-3$ use the interpolation bound with $.881l$ in place of $.89l$, $u=h-1$, $p'=h+1.585$ and $w=(p'-.5-.58\cdot.881 l)_+$. The log bound
$$
 14+8(p'+2)+w^2+1.2w+l-80-.881ul+u(u-1)/2+.1u
$$
is convex in $h$. At the endpoints it is below $-167,-42$ respectively at 47 and decreases thereafter. The sum costs below .00001.

For $h>l-3$ the parent length is at most 16. The sum of the actual profile counts there is below $2^{12}$. There are at most $X$ pairs of gap and multiplicity per parent per block. The computed $C(2^{47})$ exceeds $2^{943}$, so $C(X)\ge2^{941+40(l-47)}$ by the fractional bound at exponent 40. With $p=l+.01$ and $w=p-.5-.58\cdot.881 l$, the absolute normalized cost per block has log at most
$$
 8p+w^2+1.2w+l+14+12-941-40(l-47)<42
$$
by convexity and the two endpoints. This costs less than .00001 of the envelope starting at $2^{108}$. Thus nonordinary costs are below .017 times the current envelope and ordinary costs at most 1.008 times the previous one. Since $1.008/.983<2^{.037}$ this closes the induction. From 54 onward the interpolation proof already gives a smaller factor per doubling.

## Lower orders

For order zero the nonordinary costs beyond $2^{47}$ are bounded by the same charges as in the signed drift argument, since each child costs one and ordinary steps are exact. Thus $24+.087828<25$ suffices. For $1\le j\le7$, let $V$ bound the previous range and $W$ the current range ending at $2^{47+k}$. Use $W_8=2^{109+\lceil.037k\rceil}$ and $W_0=25$. Compute in decreasing order
$$
 W_j=\left\lceil\left(\sum_{i=0}^j\binom ji V_i+
 3\cdot10^{-7}(.68)^{k-1}W_{j+1}\right)/.99999\right\rceil.
$$
The binomial is the exact cost of ordinary growth, using the recurrence for $C$. Its initial unit covers the empty profile. Strict multiplicities one to seven have at most $m$ choices. Their coefficient on $W_{j+1}$ is at most
$$
 (65/64)^7 f(1.5,Z(l))+6(71/64)^7 f(2,Z(l)).
$$
It starts below $2.65\cdot10^{-7}$ at 47 and decays by a factor at most .68 per doubling. Free multiplicities two to seven cost at most
$$
 1.5(66/64)^7 f(1.49999,Z(l))+7.5(71/64)^7 f(1.99999,Z(l))
$$
times $W_j$, with coefficient below $.000001$. Long blocks cost at most
$$
 2^l(1+2^{u+2}/64)^7\,2^{-uZ(l)+u(u-1)/2+.1u}
$$
each times $W_j$. The log is convex in $2\le u\le l-1$. The upper endpoint is smaller than the lower one by substitution using $Z(l)\ge.881l$. The sum is below $.000001$ even with $l$ times the lower endpoint. This proves the recurrence by taking the maximum for each order, since each new bound dominates the previous one. The script tri.py checks the asserted powers by integer twentieth powers through $k=210$, using $k\le19+\lfloor L-64\rfloor$ at budget $n+13$.
