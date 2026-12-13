# Bounds for ordered overlaps of strict changes

Use construction order. Let the current length be $t$, the number of gaps $m$, the last gap $p$ and its multiplicity $v$. An admissible strict change selects an overlap $b$, adding a gap $t-b>p$ which is not a multiple of $p$. List eligible overlaps from largest to smallest, starting at rank $i=0$.

## Removing a slot

If the last step was constrained there are at most $m-2$ choices. Indeed only marks strictly before the last run can be selected. This already suffices at multiplicity at least two. At multiplicity one after a strict change, its defining overlap is forbidden since selecting it gives $2p$. In all cases there are at most $m-v$ choices.

When $k=m-v>0$, write $a=k-1$. Then
$$ b_i\le t\frac{a-i}{(v+1)a+1}. $$
Indeed let $g$ be the gap immediately before the last run and $s$ the length just before $g$. Then $t=s+g+vp$ and $p>s$ by the rule for distinct adjacent gaps. Since $s\le ag$, this gives $s/t\le a/((v+1)a+1)$. The eligible marks belong to the list through $s$, so for $a>0$ the chord of that list gives $b_i\le s(a-i)/a$. For $a=0$ only zero is possible. Using any lower estimate of $v$ only increases the bound. If only overlaps at most $L$ are counted, the truncated list up to its last mark at most $L$ similarly gives $b_i\le L(k-i)/k$.

Suppose the last $d$ gaps each start a new run. Put $j=\min(d,i+2)$ and define $c_0=2,c_1=3,c_{j+2}=c_{j+1}+c_j$. For $j\ge2$ and $m>j$,
$$ b_i\le\frac{2t}{c_j}\frac{m-2-i}{m-j}. $$
The first step from length $s$ in the last $j$ gaps gives length at least $3s/2$. Every subsequent length is greater than the sum of the preceding two, again by the rule for distinct adjacent gaps. Hence $s\le2t/c_j$. The mark before the last two gaps lies at rank zero in the full list of potential overlaps. The element of rank $i$ cannot exceed the mark after $m-2-i$ gaps. Use the chord through $s$ as before. If these $j$ steps were ordinary take $c_j=2^{j+1}$. When $m=j$ and $i+2=j$, the earlier bound suffices.

## A sharper estimate for some seeds

From a profile at length $s>0$ with $m-2$ gaps take one ordinary step to $2s+u$ and one constrained step using any mark $q$ of the original profile. Thus $t=4s+2u-q$. Eligible overlaps for the next strict change belong to the old marks through $s$, with $q$ excluded. For $q=s$ the latest gap repeats, otherwise selecting $q$ again would double the latest gap. Thus
$$ b_i\le t\frac{m-2-i}{3(m-2)+1}. $$
For $q<s$ the last old gap is at least $s/(m-2)$, so $t>3s+s/(m-2)$ and use the chord. For $q=s$ use $t>3s$ and the chord with the top mark removed. The sum of proper marks divided by $t$ is at most $(m+3)/6$, since the intermediate mark is at most $2t/3$ and the old marks total at most $(m-1)s/2$.

Through 2000, with at most 36 gaps in the parent, count guaranteed births on the step-two progressions starting at $3s+2$ for the whole mark, $4s+2$ for even proper marks and $4s+1$ for odd proper marks. Each progression is a subset of the true progression. These births are disjoint by uniqueness of the last free step and its overlap. They are never pure. Use the improved cap on just this part and retain the pure-run exclusion on the rest. The older upper bound on the absolute sign sum applies on each part separately, also capped by the number of marks times the part count.

## Implementation

Use the same upper transport as the [earlier grid](Rowland-22.md). All the rational bounds are nondecreasing in the gap count cap at fixed rank. For a lower length $t$ at a grid point and a relative upper fraction $f$, the quantity $(w+1)t-w\lfloor ft\rfloor$ is nondecreasing in integer $t$, so it is safe for $w$ new gaps. Use this monotonicity on nonseed transfers. Each seed is evaluated at its exact length since the truncation bound on overlaps need not give monotone child lengths. Within each of the 32 groups use the first rank since the bounds decrease with rank. The new comparison is exploratory.

The [trial](Rowland-strict.zip) uses the original low tables and scripts for 56. Direct no-split traversal through 68 checked all 483858 strict choices over 107708 nonempty profiles, including all truncations and all shorter known histories. The new fifth moment at the cell starting at 131072 was about .594 of the earlier upper estimate. The residual terminal chord at 56 changed from .17966 to .15102. Static review confirmed the rank argument and identified the need to keep seed lengths exact. The computation has not been used to revise a cutoff.
