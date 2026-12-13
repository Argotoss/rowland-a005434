# Census by the first gap and its multiplicity

The [earlier restricted enumeration](Rowland-unit.md) at first gap one generalizes to every first gap. This gives another way to isolate the exceptional profiles with very many marks. It works independently of the unproved estimates on the high range.

## Counting formula

Suppose that the profile begins with $d$ copies of gap $p$, followed by a nonempty suffix of $m$ gaps. As before, let the normalized suffix have weights $w_1,\ldots,w_f$ and links. The first weight $w_1$ is the largest. By [insertion](Rowland-insertion.md) the first slot must have excess strictly above $pd$, and a later slot either has excess strictly above $pd$ or chooses one of $p,2p,\ldots,dp$. Linked adjacent slots cannot have equal small excesses. No other restrictions are needed.

Use inclusion and exclusion on the internal links as at first gap one. Never include a link incident to slot one. In each term contract the chosen edges, adding the weights in each block. Let $b_i$ be the resulting weights, $I$ the indices of nonsingletons. Choose the set $S$ of blocks assigned small excesses, containing $I$ and excluding the first block. The series for the whole profile for this choice before the sign of the edge subset is
$$
 z^{pd}
 \prod_{i\notin S}\frac{z^{(pd+1)b_i}}{1-z^{b_i}}
 \prod_{i\in S}\frac{z^{pb_i}(1-z^{pdb_i})}{1-z^{pb_i}} .
$$
Each block in $I$ has one common choice, which explains why it must be small. Summing the choices for isolated blocks restores all allowed excesses. For $p=1$ the two possibilities for each isolated internal block sum to the positive geometric series.

Expand the final numerators by subsets $J\subseteq S$. The denominator weights are $b_i$ off $S$, and $pb_i$ on $S$. Use the sorted list, gap count $m$ and slope
$$p\left(1+\sum_{i\notin S} b_i+\sum_{i\in J}b_i\right)$$
as keys. The first exponent is the sum of the denominator weights plus $d$ times that slope. Every normalized suffix needed for $d\ge D$ has head at most $\lfloor(N-pD)/(pD+1)\rfloor$. Pure runs add a single profile at $pd$. The code retains the implementation limit of eight suffix slots and the case $N\le2000$.

## Tests

Run the scripts from the parent of center, with the original inputs and the completed unit calculation. The C++20 program census.cpp was compiled with signed overflow traps. For $p=1$, $N=340$, $D=1$ its entire output agreed byte for byte with the independent special formula used earlier. For $p=2,3,4,5,6$ and $D=8$ a separate traversal via the no-split period criterion through 176 agreed in every length, initial multiplicity and remaining gap count. The respective profile totals were 55867, 9910, 2800, 900 and 393. At 2000 subtracting all six families from the earlier histogram left nonnegative integer counts in every length and gap count. These checks do not prove the conjecture.

## Weighted trial

At newest weight $x=2^k$ the unrestricted group uses the marks independently at frequencies $1,2,4,\ldots,x/2$. For a lower bound on $D$ it suffices to bound the number of adverse assignments. At an ancestor of length $t>0$ the necessary test is
$$
 \sum_q q(t-b_q)\le N-x-(x+1)t.
$$
One can multiply the count at slot $q$ by $\exp(-z(t-b_q)/t)$ with $z=sq/x$ and restore the upper bound by multiplying by $\exp(s((N-x)/(tx)-1-1/x))$, $s\ge0$. Use the best $s$ separately for each length and first-gap family. Write $F(z)=(1-e^{-z})/z$ with $F(0)=1$. By the gap chord all marks at $m$ gaps contribute at most $1+mF(z)$.

In the nonpure case the $r=m+1$ marks from $pd$ upward, with $m$ now the suffix gap count, have charge at most $1+(r-1)F(z/2)$ since $t>2pd$. For the earlier marks $0,p,\ldots,(d-1)p$ in a prescribed residue class of indices modulo $h=1,2$ use $e^{-z/2}(1-1/h+dF(z/2)/h)$. This follows by comparing their tail counts at distance $u$ from the right end with $1-1/h+u/h$ for integer widths, then integrating the continuous majorant. At a pure power for the entire interval use $1+d F(z)/h$. Fix all marks outside the progression first. In the progression the parity of the index of a mark with $pq$ even and $x\nmid pq$ is forced once the earlier slots have been fixed. The two adverse residues differ by eleven and thus contribute at opposite parities. The later progression indices disappear at the next binary digit. At $q=1$ with $p\mid12$ one can telescope the progression against $1-z^{12}$ instead. This leaves at most $12/p$ adverse choices at even $p$ and twice that many at odd $p$. For $p=1$ one can use the first difference instead, with at most two choices. At a pure unit run telescope both the first and fourth slots, allowing two endpoint orientations in the first slot and two possible adverse choices in the fourth once the second slot is fixed.

These exponential estimates in many.py are exploratory floating-point diagnostics at sample lengths. They handle the unrestricted group only, including coincident assignments. The remaining shapes at the same weight still require separate bounds. The diagnostic at $x=64,n=65536$ was about .161, of which .145 came from profiles not classified by the new census. At $n=2688$ the same method still cost more than six units. Thus accounting for high multiplicities alone does not close the gap. A previous diagnostic that discarded the classification of the residual group and charged hypothetical interval endpoints regardless of whether an initial interval existed was too loose.

A static review identified a target-offset error in the first diagnostic. The corrected version uses $N=n+13$ for the degree bound throughout and retains $n$ in the denominator. The old calculation would omit a pure run at length 963 at $n=16384,x=16$. The three corrected group estimates at $x=64$ and $n=2688,16384,65536$ are 6.53903, 1.53212 and .16082 respectively, rounded to five decimals. Empty ancestors are excluded. The code now enforces $K<256$ so every list fits. All earlier completed census parameters obey that restriction. The earlier threshold calculations do not use this new trial.
