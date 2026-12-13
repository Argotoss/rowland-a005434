# Comparison starting at 835584

Continue [54](Rowland-54.md) through the next three cells $51\cdot2^{14}\le n<54\cdot2^{14}$. Use the [new signed lower estimates](Rowland-overlap-loss.md). The principal lower ratios are $3\cdot4.179$ and $3\cdot4.929$. The wider upper estimates cover up to $2^{20}$, and the shorter calculations use just the three new cells.

At seven use mode one of [the period-seven estimate](Rowland-20.md), bound 928. For weights 3 through 20 take the deficit from the raw ordered pair bound. Start the progression at $\max(S_0,(2x-w)t)+x$ with $w$ the frequency at the whole old mark, or zero. This safely delays every progression past the previous cutoff. Use $(S_0,U)=(340,2000),(2000,24000)$. Inherited pairs have zero slope in the increment, so the earlier deficit per translate applies. On pairs involving new endpoints keep only nonzero slopes and delay their credit two more increments by the interval discrepancy bound two. Assign proper labels by falling factorials.

At eight use [the recent-mark estimate](Rowland-recent.md) with one further deduction. Put $W(M,J)=|J|M(M+|J|)/2$, $B(M,J)=(W(M,J+1)+W(M,J-1))/2$, where $M$ counts all marks. For either sign of each translated sum $G$ track the deficit $W-G$ through 2000, with moments through degree five. Through 340 use constrained light mass less the absolute translated sum and an allowance for heavy profiles. Distribute this lower bound from the smallest $M$ first, at most $2W$ per profile. Complete blocks of eight ordinary increments preserve the average inherited deficit and add $B(M+1,J)-W(M,J)$. On a common block of eight weight-two increments, summing over the mark $q$, use the previous three resonance bounds to obtain at least
$$
 (M+1)(W-G)+\sum_q B(M+2,J+(-1)^q)-(M+1)W-M(M+1)
$$
per increment on average. For extra complete blocks with the whole mark, use at least
$$
 \max(0,B(M+2,J+(-1)^t)-|J+(-1)^t|M(M+|J|)/2-M-1).
$$
Round the $B$ terms down. Count only constrained births beyond 340 for the new deduction. Limit the whole-mark excess to the difference between numbers of blocks for $3t$ and $4t$ with that same cutoff. This yields 5282 through 32800. Static reviews covered both cyclic refinements. Their arithmetic is still conditional.

In the empty ancestor tally take the one-label terms with the actual pair $(x,y)$ and the maximum adverse coefficient of the two-factor kernel. For the empty ancestor to be charged separately the label must still be old, so it selects zero. Thus the divisor is $2y$ for all depths zero through nine. The periodic kernel need only be read through one period past degree 13, since the increase in the unfiltered count over a period is one on each allowed residue modulo the gcd, and this increase cancels. In the other empty allowances also sum over all shallower depths. Retain the independent allowances such as the two short pairs. This costs below .081 in total.

In [the snapshot](Rowland-51.zip) budget51.py adds the printed estimates as rationals, with .002 extra for output rounding in addition to the earlier separate depth allowances at seven and eight. The two totals are below 12.519 and 14.208. The estimate is conditional on floating-point calculations and the earlier analytical steps. The remaining interval in this approach is $2676\le n<835584$.
