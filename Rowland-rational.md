# Summing all initial run lengths at once

In [the coefficient-list recurrence](Rowland-list-recurrence.md), fix a retained subsequence including slot one and let $h$ be its total weight. On the dropped positions, apply inclusion and exclusion over links for which the two adjacent dropped choices are equal. Each set of chosen edges gives blocks with weights $b_i$ equal to the sum of the coefficients in the block. The number of selected edges determines the sign. Conditional on $d$, the blocks independently choose integers in $[1,d]$. Thus the generating series for the new leading coefficient $W$ from this term without its sign is
$$
 \sum_{d\ge1} z^{(h+1)d}\prod_{i=1}^r\sum_{a=1}^d z^{a b_i}
 =
 \frac{z^{\sum b_i}}{\prod_i(1-z^{b_i})}
 \sum_{S\subseteq[1,r]}(-1)^{|S|}
 \frac{z^{h+1+\sum_{i\in S} b_i}}{1-z^{h+1+\sum_{i\in S} b_i}}.
$$
This follows by expanding the bounded geometric sums before summing over $d$. It uses only one-dimensional progression sums. No inequality applies across a dropped and a retained slot because their possible values are disjoint. Retained slots never need the inequality in this shift. Their links are transferred to the new list as usual.

A change of the lower limit to $d\ge d_0$ replaces each numerator inside the sum by its $d_0$-th power. This permits combining a direct treatment at small multiplicities with a rational calculation at large multiplicities. For the latter, only subsets whose first exponent still fits need be processed. The cancellation is exact with signed integer arithmetic.

The code rational.py at 144 agrees with the direct shifted recurrence on all 19,968 nonempty frequency and link classes. The hybrid implementation rfast.cpp uses the rational alternative at selected parent lists. Run bash quick-run. It agrees with the earlier exact table for both columns through 1400 and used 243,392,109 signed updates there, versus 1,234,346,197 direct updates. These include different kinds of operations. The exact extension through 2688 used the direct variant.
