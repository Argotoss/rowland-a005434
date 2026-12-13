# A second recurrence for the weighted lists

This is a way to compute the same lists as in [the reverse substitution method](Rowland-adjoint.md) without enumerating the records of source runs. The recurrence follows from [initial insertion](Rowland-insertion.md).

For a normalized profile retain its ordinary coefficients $w_1,\ldots,w_f$ and record which consecutive ordinary slots are linked by repetitions alone. Store the number of normalized profiles sharing these data. A pure unit run of length $s$ has list $(s)$ with no links and multiplicity one.

Prepend $d$ unit gaps to a nonempty profile having the given normalized data. The first excess of the suffix must be $d+1$, since its first gap is larger than one and cannot be a strict constrained extension from unit gaps. Subsequent excesses $u_i$ may be any integers in $[1,d+1]$ such that linked slots do not have equal values at most $d$. These conditions are necessary and sufficient for the result to be normalized. Indeed excesses at most $d$ become strict constrained extensions, and the remaining ones give excess one in the combined profile.

Keep $i$ exactly when $u_i=d+1$, so index one is kept. The new coefficient list starts with
$$
 W=d\big(1+\sum_{i\text{ kept}} w_i\big)+\sum_{i\text{ dropped}} u_i w_i
$$
and is followed by the kept coefficients in order. To see this, restore an arbitrary first ordinary increment $p$. The first run now has length $dp$. In the suffix a dropped slot uses excess $u_i p$ because its sum reaches into the initial run. A kept slot uses $dp$ plus its own new ordinary increment. Substitution gives the formula. The first two new slots are linked. Later slots are linked precisely when their old indices were consecutive and linked, because each dropped slot becomes a strict increase. The normalized profile determines its initial unit run and then the original suffix data uniquely. This proves the multiplicity update.

As $W>w_1$, the lists can be processed in increasing order of their first coefficient. For total length through $N$ only a list of total $s$ with $s+w_1+1\le N$ ever needs to be expanded again. When a list is created, it contributes its multiplicity times a product of positive geometric series on its coefficients. At fixed retained tail, collect all $W$ first and apply the other geometric series only once. The last coefficient is the slope of the latest ordinary increment. This simultaneously gives the part with slope at least 64.

The uncompressed choice of all $u_i$ is sufficient for a small prototype. For a polynomial number of operations per input list, fix $d$ and the subset kept. There are at most $2^f\le N+1$ subsets. Process the slots in order with a table of the previous choice and the current value of $W$. Combine equal table entries, imposing the linked tests before each update. This also preserves the complexity bound of the reverse substitution argument, since each record produces at most one link pattern and every distinct list comes from some reverse branch.
