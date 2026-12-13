# Estimate starting at 589824

Use the [previous comparison](Rowland-39.md) on the next three cells $36\cdot 2^{14}\le n<39\cdot 2^{14}$. At $X=\lfloor(n-1)/8\rfloor$ the plus estimate on cells 15 through 27 gives 4.313 and the minus estimate remains 4.929. Use 4.323 and .005636 for the two factors in the odd interior at divisor twelve. At period seven the earlier bound restricted to arguments through 23000 gives 669. At eight the corresponding bound through 20000 gives 3581. Keep the 231 allowance on the other period-four contribution. For the mixed tail and the preceding weight eight with $y=128$ use the [finer transport and cancellation](Rowland-wave.md). In the mixed tail handle the empty start separately. The earlier continuation consists of $h$ copies of the increment $u$ with only $h+1$ marks. Here $(x+1)hu\le N$. Allow two adverse shifts, and allow all marks for each free position of the newest continuation.

## A sharper first moment outside weight two

Use the exact subtraction at 2000. Weight-two births up through 2000 have first moment
$$
\sum_{t\le666}\sum_{P:|P|=t}\sum_{q\in P}(m+3)\left\lfloor(2000-4t+q)_+/2\right\rfloor
=305088649190557,
$$
where $m$ counts gaps. The remaining constrained first moment there is 60254257074791. Bound this residual up through $Y\le8000$ by pricing all births of weight $x\ge3$ from the beginning and subtracting that constant. The empty parent costs at most $2(8000)^2$ since it gives a pure run. Every nonempty parent has length $t\le Y/(x+1)$. For a normalized continuation with $f$ letters and $a$ new marks use $(M+a)M^f$, $M=m+1$. The upper number of increments is the positive part of $(Y-(x+1)t)/x$. Use this directly with the earlier normalized moments for $x\ge64$, taking the exact enumeration through 512 then the finer grid with lower endpoints clamped to 513. Here $t\le123$ so the exact raw moments through 256 suffice.

For $5\le x<64$ retain at most three of the largest frequency discounts in the length test, as in the earlier tail, then count positive increments discretely. At trailing ordinary depth $D$ capped at five the $D+1$ latest marks are individually at most $t/2^i$, $0\le i\le D$. Put the remaining $m-D$ on an upper chord with right endpoints through $t/2^D$. Use the actual histogram at each $t,m,D$, with 16 subdivisions through weight 16 and six afterwards. At four and eight group the full binary palindrome with coincidences, counting its usual number of new marks, then for each merged word add just the additional new marks beyond the base number.

For three and four the length is $x(2t+u)-2q$ less a further letter at four. Use the actual [weighted mark data](Rowland-marked-moments.md) on $q$ by trailing depth through 666. Lift by one ordinary step for depth one through 1334 and by two for greater depths through 2000. For the other letter at four use the depth chord with 24 rectangles. Use the full chord method with 24 rectangles for parents outside this marked range. The resulting raw residual ratio is below 1.514 at 4000 and .769 at 8000, before taking the minimum with the earlier estimate. The numerical work uses an extra factor 1.0000001 on the positive sum.

## Adverse directions for one mark

Continue the earlier signed transfer at three and five. Let $G$ be the sum of adverse values over marks at a fixed translate, $X=M-G$ its deficit, and $f$ an upper bound on the cumulative signed sum of $G$. On weight-two births the positive part of the inherited signed expression suffices in the displacement. For a selected proper mark born at $q$ with $i\ge1$ later ordinary steps, its ordinary birth costs at most
$$
 \max(0,f(\lfloor(q-1)/2\rfloor)+(i+1)A(\lfloor(q-1)/2\rfloor)).
$$
The positive part here is taken after summing because the displacement factor is constant at fixed $q$ and subsequent increments. Add the cumulative constrained first moment plus $i$ times the constrained count for the possibility of a constrained birth. Lift this bound $i$ times and use the displaced divisor $4-2^{-i}$.

For proper marks of a constrained ancestor use $m\max(0,G)\le mM-mX/2$, with the ordinary additions bounded by $iM$. Indeed $0\le X\le2M$. For the decreasing charge in the mark use the chord with 12 upper rectangles, then integrate the displacement against the cumulative bound, keeping also the prefix through 500 in that upper bound. Obtain $mX$ at constrained lengths through 666 by removing the ordinary contribution from the marked data. Above 666 through 2000 keep the weight-two births. At the whole choice of the earlier mark the first birth is $3t+2$, then every two. At the proper choices use only complete pairs ending at even $j\ge4t+2$. In each progression the old deficit has new multiplier $m+2$ at the whole and $m(m+2)$ for the proper choices together. The two new positions give at least $2K-4$ deficit over $K$ consecutive arrivals by the periodic discrepancy bound. Add three times the earlier residual deficit credit. Take backward minima of cumulative upper bounds before using nonnegative lifts. The pilot without the constrained birth contribution at $q$ is discarded.

The resulting adverse bounds at five through 31999 are 8.525, 11.254, −1, 14.828 and 26.269. At the joint residue two add 13.45, verified on 58000 through 64000 by the upper count recurrence. At residue four subtract 12.43 by the earlier lower count over the same range. Retain 14.84 jointly. At three through 109999 use 3.20, 19.76 and 15.09. This saves at least 2.68 before doubling, also in the branch requiring residue zero.

## Old displacement at eight

Use the [Bernoulli comparison](Rowland-recent.md). For $d$ initial units when at least eight and zero otherwise put $O=M-d$, $V=\sum_{b\ge d} b/t$, $W=V-1$. The chord on $[d,t]$ gives $V\le (O+1)/2$ since $d/t\le1/O$. After $k$ ordinary steps the inherited fraction is at most $2^{-k}$ and the new marks contribute at most $2-2^{1-k}$. Thus $W\le1+2^{-k-1}(O-k-3)$. This decreases up to the possible depth $O-1$, so depth five suffices thereafter. When a moment is subtracted at the seed, round the stored upper binary64 value twice toward zero first.

The cost $V(O^2+4O+3)$ can drop the last two terms for $d=0$ since all three lists then have size $O$. Charge $VO^2$ in the full grid. In a separate grid with $E=1_{d>0}$ charge $EV(4O+3)$. At fixed $m$ use $EO^j\le\min(O^j,(MO^j-O^{j+1})/8)$ in aggregate, and $EW\le EO/2$. Omit the empty seed and the large-run transfer in this separate grid. On those paths the full grid uses $M$ in place of $O$, and $M^2\ge O^2+4O+3$ for $d\ge8$. Suppress the subtraction of the pure profile in the restricted grid. The new displacement bound is .58222 versus .89889.

## Two differences on unrestricted triples

For the three groups of the [unit calculation](Rowland-unit.md) use the second cancellation on the initial intervals, with $c=2$ at newest weight eight and $c=1$ at sixteen. Once the weight-one choice is fixed, the endpoint blocks in four and two contain three and six consecutive positions. The required residue modulo $x/4$ and $x/2$ admits at most $c$ of them. When weight one is in its initial interval use both differences if either other position is also in its interval. The resulting bound is
$$
 2c(M+O)+cMO+(2+c)O^2+O^3.
$$
This is used only on branches with no forced high choices. Low choices truncate an initial interval to another initial interval. For every other unrestricted position use one whole atom and a chord of mass $M$ on 16 right endpoints. For a position already restricted to the lower half, put the atom at its half cap and take the chord over that half only. Indeed all eligible marks form a prefix. Its last mark is at most the cap, and its preceding marks are bounded by the chord through this last mark, with mass at most $M$. The split index enters the cache key. The initial calculation charged the adjustment for the full chord in addition to the half restriction and is discarded. Independent review identified this issue and checked the two telescoping steps.

The [snapshot](Rowland-36.zip) uses the earlier inputs. The arithmetic comparison is in palm/final.py, which starts from navy/count.py. Use freshmixed.out for the mixed tail and evnew.log with the revised allowance for the even estimate. The other threshold diagnostic of .3 is replaced by .302. The original component values are used. The comparison inherits the previous floating-point and verification limitations.

The corrected three costs are below .52597, .31752 and .01706, respectively. Use only .177 of the saving. This gives upper ratios below 12.933 and 14.734 versus 12.939 and 14.787, respectively. The interval ends at 638975. The overall comparison remains conditional, with no conclusion yet for 2676 through 589823. The other new displacement and first-moment estimates had independent static review. Neither that review nor the arithmetic comparison is a formal certificate.
