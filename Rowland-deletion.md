# A hereditary system of partitions

Regard the profile of a binary word as a partition of its length written in increasing order of gaps, with equalities allowed. A new part greater than the previous one is legal if larger than the preceding total, or if it is the sum of an ending segment and is not divisible by the last part. Repetition is always legal.

**Deletion.** Every submultiset of a legal partition is legal. Delete a part $d$, using the first copy in its run. Let the sequence before it have total $t$ and last part $p$, taking $p=0$ at the start. Then $p+d>t$. This holds for an ordinary step and follows from the strict gap inequality otherwise.

For a later strict choice using a segment through the deleted copy, if that segment extended farther back, its part through $d$ has sum at least $p+d>t$. The new step thus becomes ordinary. If the segment started with the deleted part, replace that part by the segment realizing $d$ in the earlier profile, or the choice becomes ordinary if $d>t$. A segment already starting later is unchanged. At the immediate successor a copy of $d$ is legal as before. A larger constrained gap there must use an earlier part as well, so becomes ordinary. All other comparisons with the preceding gap are unchanged. Iterate.

**Forbidden submultisets.** A partition is legal exactly when it contains no submultiset of the form $(b_1,\ldots,b_k,g)$ with $k\ge2$, $b_1\le\ldots\le b_k<g$, and $s=\sum b_i$ satisfying either
$$
 g<s<g+b_1,\qquad\text{or}\qquad s=g,\quad b_k\mid g.
$$
Both patterns are impossible by deletion and the rule for the last part. Conversely choose a shortest illegal submultiset. Its last part must be a strict increase. If $s>g$ and $s-b_1\ge g$, removing the first part would exhibit a segment for $g$ still usable with the same preceding part and divisibility test. The case $s=g$ uses the whole segment. This proves the criterion.

For a fixed gap value and all other multiplicities, the legal multiplicities of this gap form an initial interval when the other parts are legal. For example, when the chosen gap is odd the signs at a fixed later mark cancel in pairs along the interval, even with an upper bound on the total length. Here the mark must be identified independently of the copies removed, such as a specified later gap endpoint. The remaining even multiplicity need not have an interval property in the next coordinate.

The [tests](Rowland-deletion.zip) used the independent no-split period criterion for all 473702 deletions of one distinct size from 123541 profiles through 70 including the empty profile. Among 81156 partitions through 35 there are 486 minimal forbidden ones. The simple reverse strategy fails. For instance $(2,3,6,9)$ cannot grow by a single unit placed either in a new gap or in any existing gap, even if resorting is allowed. The lemma alone gives no pointwise sign.
