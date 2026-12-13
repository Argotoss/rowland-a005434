# A tighter normalized count and cancellation with a preceding large weight

Use the [normalized chains](Rowland-normalized.md), with weight $x=1+t$ for a chain of length $t$. Track the number $f$ of free positions and the moments through degree three of the number $m+1$ of marks. A strict increase appending $v$ gaps from overlap $b$ multiplies $x$ by $1+v(1-(1+b)/x)$. A free run multiplies it by $1+v$.

## Upper transport

Keep the last multiplicity capped at eight if it is at least two. Otherwise keep the trailing number $d$ of singleton runs capped at eight. Keep one bit saying the last run started with a strict increase. If its multiplicity is $w$, there are at most $m-w$ possible overlaps. Delete one additional slot when the bit is set. The earlier defining overlap cannot be used since the proposed gap would equal $w+1$ times the last gap. Remove the final slot in the upper list, keeping the denominator from the full chord. For a first run alone strict increases are impossible.

Prepend a fictitious unit to the chord of lengths, so a mark $b$ is measured by $1+b$. If the last gap is $p$, allowed marks satisfy $1+b\le p$ and $1+b\le x-wp$. In fact the full candidate list before the extra deletion ends just before the gap preceding the last run. This last candidate also satisfies these bounds by the distinct gap inequality. Thus the chord through the last candidate uses fraction at most $1/(1+w)$. At $d\ge2$ use the [Fibonacci comparison](Rowland-strict.md) with $c_0=2,c_1=3,c_{j+2}=c_{j+1}+c_j$. For each of $j=2,\ldots,d-1$ allocate one slot at $2/c_j$ when available. The rest are under a chord terminating at $2/c_d$. Indeed the first step grows length plus one by at least $3/2$ and each next step grows it to at least the sum of its last two values. The latter follows since the added gap exceeds the length before the previous gap.

The transport uses eighths for the chord and 64 steps per doubling. Integer thresholds in scale2 round the powers up at scale $2^{60}$, so comparison with a rational factor gives a safe lower log increment. Every step adds at least 37. The gap cap is exact through 128, then rounded to eighths of a doubling after subtracting the slack $\lfloor i/37\rfloor$ at index $i$. For a multiplicity bin use the lower end for growth and the upper end for the new cap. Counts have upward rounding. Retain the assertions in run2. These bounds apply to cumulative counts and decreasing charges, not exact individual weight counts. The independent enumeration of all four moments through 512 passes at every cutoff and free count. The new cumulative count at $2^{18}$ is smaller by a factor above five than the earlier estimate. It is still over six times the true count at 512.

## Mixed terms at eight

Consider a preceding normalized shape of weight at least $h\ge16$, with $f$ free letters drawn from a parent of length $t$ with $M$ marks. Denote the resulting length by $S$. The three newest labels are unrestricted with weights $4,2,1$. Specify which $k$ choose marks created during that preceding continuation. Their total frequency is $r$, so set $\alpha=16-r$ and $y=\alpha h$. The number of choices of these recent labels is at most the $k$th power of the shape's mark count. For the other $l=3-k$ labels take all old marks. Let $d$ be the initial unit multiplicity when at least eight and zero otherwise. Write $O=M-d$.

At each fixed preceding increment and assignment of all but the $l$ old labels, the adverse coefficient of the newest progression after the two differences is bounded by the following list for $l=0,1,2,3$.
$$
 1,\quad O+2,\quad O^2+2M+2O,\quad
 O^3+2OM+4O^2+4M+4O .
$$
Indeed, a fixed assignment costs at most one since the negative residues 1 and 12 differ modulo eight. On the interval $[0,d]$ telescope a label of weight one against $1-z$, or one of weight four or two against $1-z^{12}$. In the second case the two endpoint blocks have three or six positions, respectively. Parity fixes which orientation of the remaining $1-z$ can contribute, and at most two positions have the right residue at the adverse end. The first case costs at most two as well. Split according to the first label inside the interval. For the triple, if weight one is inside, telescope once more on four or two when possible. This costs $4M+4O+2O^2$. When weight one is outside the cost is $2OM+2O^2+O^3$. All telescoping precedes length truncation.

For any surviving charge a necessary condition on the preceding increment $u$ is
$$
 yu+(9+y)t+\sum_i q_i(t-b_i)\le N.
$$
Here $b_i$ are the older free-letter marks, with weights taken at the [earlier lower bounds](Rowland-20.md) $q_i=\alpha$ times $1,2,\ldots,2^{f-2}$ and $\lfloor h/2\rfloor$, using just the latter if $f=1$. Indeed the length is at least $\alpha S-(7-r)t$. This bound is valid for each original assignment, and hence if there is any adverse coefficient. Bound the number of positive $u$ by the positive part obtained by solving the inequality. Drop restrictions on the older free letters. Retain at most the three largest discounts, using one whole mark and $M/8$ at each right endpoint of eight equal intervals for each. All other positions cost $M$ each.

For each resulting power $M^j$ use the smaller cumulative upper bound between the displayed cost times $M^j$ and $M^{j+l}$ when available. Lift the constrained grid from pairpower by ordinary inheritance, adding one to both $O$ and $M$ and including the empty root. The positive-part integral is a decreasing function of $t$, so the cumulative comparison suffices. The file sum.py uses integer arithmetic after ceiling the earlier grid. Its unweighted moments dominate the direct table through 2000.

## Diagnostic

The [calculation](Rowland-wave.zip) uses the earlier files from the 39 and 45 comparisons. The mixed estimate at the first cell of 39 changes from .298014 to below .039682. The two new arguments have had static review. This is a component estimate only. In particular the empty-parent allowance alone grows too large at smaller inputs, so these changes do not resolve the missing interval.
