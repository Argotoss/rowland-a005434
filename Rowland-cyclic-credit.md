# A simultaneous lower estimate for small cyclic discrepancies

This is a candidate refinement of the cyclic estimates of [the 21 draft](Rowland-21.md). For a list of frequencies $w$ of size $k$ use the same period $p$ and sign pattern $g$ as there, and an arbitrary translate $a$. At periods five, seven and eight the data are
$$
 (4; 1,-1,-1,1,0),\quad
 (4,2; 1,-1,0,0,0,-1,1),\quad
 (4,2,1; 1,-1,0,0,-1,1,0,0).
$$
For each profile with $m$ gaps and $M=m+1$ marks, sum $1\pm g(a+w\cdot b)$ over ordered mark selections $b$ with replacement. This is the deficit against the full raw upper bound on a signed sum. Take cumulative sums of this nonnegative quantity times $m^j$, uniformly in both signs and all translates.

## Positive credit by a family of terminal extensions

Take $h=1,2,3$ with $h=1$ the ordinary case. Starting at $r$, add an ordinary step of excess $u$ and then follow the constant palindrome of length $h-1$ on a mark $q$ of the starting profile. The new marks are
$$
 2ir+i u-(i-1)q,\qquad 1\le i\le h .
$$
For $h=1$ there is no $q$ selection. These three families are disjoint. They do not exhaust the profiles. For $h\ge2$ separate $q=r$ with cost coefficient $d=h+1$, and the $m$ proper choices with $d=2h$. For $h=1$ use $d=2$.

Let $B$ be the lower excluded endpoint of an interval and $y$ the upper included endpoint. The number of increments in it for a given profile and mark is at least
$$
 \sum_{i=1}^{\lfloor (y-B)/h\rfloor} [dr\le y-ih].
$$
Indeed the starting offset of the progression is at most $dr$. When it is below $B$, any complete block of $h$ consecutive integers supplies one increment. Otherwise the ordinary floor count suffices. For a cumulative parent quantity $Z(t)$ this lower estimate has the update $F(y)=F(y-h)+Z(\lfloor(y-h)/d\rfloor)$ starting at $B+h$, with zero earlier.

Inherited tuples use the parent deficit. For other tuples record the slots by $s_i=0$ on an old mark and $s_i\in\{1,\ldots,h\}$ on the corresponding new mark. Discard all patterns with $p\mid w\cdot s$. Each remaining sign pattern has sum zero on a full period and interval discrepancy at most two, by inspection of both the start and length modulo $p$. Each such pattern therefore contributes at least the preceding progression count delayed by $2h$, times $M^{\#\{i:s_i=0\}}$. At period eight and $h=2$ exactly three nonempty patterns must be discarded, namely $(1,1,2),(1,2,0),(2,0,0)$. In particular the first one cannot be treated by ordinary alternation even though it uses no old marks.

Multiply both contributions by $(m+h)^j$ and by $m$ on the proper branch. All coefficients in $m$ are nonnegative. The raw cumulative parent moments needed for the nonempty patterns have the same update without the delay or the deficit. Terms above the available order can be dropped. One may restart the estimates at the end of each exact input interval by retaining the preceding cumulative lower bound.

## Evaluation

For each constrained length through the available exact table, subtract the maximum absolute translated sum from the raw moment of order $k$. To multiply this credit by $m^j$, allocate it in increasing order of $m$ with capacity $2M^k$ per profile. Use the resulting cumulative sums for the initial constrained contribution through 666 at five and through 340 at seven and eight. The exact raw moments through 2000 are unchanged. Use the ordinary credit on the whole interval. Use the two constrained credits from the end of the exact signed table through 2000, then restart those credits above 2000. Carry the raw lower moments through order five and deficit lower moments through order $6-k$. In the top moment the extra factor of $m$ at proper selections may require one additional order, which is discarded.

Through 2000 subtract the constrained credit from the actual raw constrained moment and restore the usual absolute endpoint errors on ordinary births. One can also subtract the full credit from the full raw moment. Above 2000 follow the affine comparison in rnew.py of the 22 calculation. Subtract the high constrained credit at the start of the cell divided by the end denominator, freezing that credit after 65536. The cumulative bound applies to each endpoint through $2^{20}-1$.

The maximum ratios obtained in credit.py at 5, 7 and 8 were below 59.58, 1247.31 and 102172. Only the middle one improves the earlier method and the improvement is slight. The initial evaluation overlooked the pattern $(1,1,2)$ on paper. The complete loop in credit.py excludes it. The large raw cubic moments leave a major loss compared with the earlier signed parity method. A follow-up should use the parity-weighted second moment from the outset.
