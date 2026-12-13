# Cancelling recent coordinates at modulus eight

This is a trial refinement for the cyclic principal integral on $2^{19}\le n<2^{20}$. The normalized quantity in the earlier notes is a cumulative translated triple, in units of $C(y)$. Use
$$G(P)=\sum_{b,c,d\in P}g(a+4b+2c+d)=J(P)X(P),\qquad g=(1,-1,0,0,-1,1,0,0).$$
Here $X$ is the sum without the first coordinate and $J$ is the alternating sum. Use any sign and translate. Write $M=|P|$ for the number of marks. A fixed $d$ determines the parity of $c$ for a nonzero term. Thus $|X|\le P_0=M(M+|J|)/2$. For any nonzero slope modulo eight the sum of translates over an interval has magnitude at most two, by enumerating the residues.

Keep the [previous calculation](Rowland-80.md) at ordinary births and through 2000, with the direct upper moments of [the boundary estimate](Rowland-boundary.md) in the rounding term. For higher constrained terminals separate births
$$S=4R+2u-q,\qquad q\in P_R,\ u\ge1$$
and price all remaining terminals by $|J|P_0$. The residual columns in joint.cpp carry the same two absolute moments used previously, now restricted to these other births. All 62 earlier columns and six common residual columns agreed exactly on the 519 rows checked.

## First cancellation

At $S$ the two new marks are $L=2R+u$ and $S=2L-q$. Fix the parent and $q$. All triples whose slope in $u$ is nonzero modulo eight cost at most two per triple on the interval of $u$ giving $2000<S\le y$. Use $2M((M+2)^3-M^3)$ per parent through $R\le y/3$. The exceptions are

* all three old, giving $JX$,
* $b=S$, $c,d$ old, giving $(-1)^qX$,
* $b=L,c=S,d$ old, and $b=c=L,d=S$, together costing at most $M+1$ per choice of $q,u$.

In the last line separate $q=R$. For proper $q$ take a chord on $[0,R]$ with 16 upper rectangles, multiplying by $M$. This holds because the count of $q$ above a given relative threshold, excluding the whole, is at most that of $M$ uniform points in total mass. A bound for the cumulative number of increments in $(2000,y]$ is obtained by rounding the upper endpoint to even. For each even $j$ in this interval a fixed $q$ contributes once in the pair $j-1,j$ if $4R-q\le j-2$. All these absolute counts may be taken on the rounded interval.

## Second cancellation

In the first two exceptions use the triples $(b,c,d)$ on the old profile at $R$, and $(q,c,d)$ there respectively. Take the latest selected mark that lies after the last constrained ancestor, if present. It has the form $r=2t+v$ with $k$ further ordinary steps to $R$. Fix the profile of length $t$, later increments, $u$, and all indices. The range of $v$ is an interval since the length is affine. The slope of the cyclic argument is a nonempty subset sum of $4,2,1$ because no later coordinate is used in the triple. Its cost is at most two.

With $M$ now the number of marks at $t$, there are at most $3M^2+3M+1$ triples using the new endpoint. For the first exception $q$ has $M$ earlier choices with $4R-q\ge (4-2^{-k-1})R$, or one choice at each of the $k+1$ later depths $0\le i\le k$ with divisor $4-2^{-i}$. For the second exception $q$ is already in the triple and may equal $r$. Use divisor $4-2^{-k}$ there. A preliminary trial used the earlier divisor also in this case and was discarded. To count the remaining increments set $v=0$ and use the exact ordinary count recurrence on nonnegative weights, allowing $S\le y$ with no lower restriction.

If no such mark occurs, the selected triple stays on the constrained ancestor (or the empty profile) before $k$ ordinary steps. Lift its weights unchanged. For the first exception use $|J|P_0$. For the second use $P_0$ when $q$ is among the ancestor marks, and zero otherwise because the latest selected mark was removed in the preceding case. Charge ancestor whole $q$ with divisor $4-2^{-k}$, and proper choices by $M$ and a 48-step upper chord from $4-2^{-k}$ to 4. Each later $q$ has divisor $4-2^{-i}$ at depth $i<k$. The maximum tested cutoff 32800 and $R\ge2^k-1$ allow truncation after depth fourteen.

## Status

Take the smaller of the prior constrained estimate and the new one at each upper endpoint above 2000. The calculation in all8b.py gives a maximum cumulative ratio below 5604 through 32800. This includes the required argument $n/32$. The previous bound at period eight through 135000 was 7745. The calculations use floating point, and the analytical argument is a draft. The gain does not close the interval. Produce the joint grid via reviewgrid, run new8.py and separate.py to generate their intermediate data, then run all8b.py. The working imports also use the previous grid and residue files. The preliminary programs print intermediate diagnostics, which are superseded by all8b.py. An earlier diagnostic applied a difference of cumulative sums outside its intended interval and printed negative values. In the retained calculation this difference is used for the high charge only above 2000.

Static review found a potential rounding issue at ties in the 48-step upper rectangles. Computing their lookup indices by integer division changed the maximum from 5603.1341 to 5603.2650. The comparison with 5604 still passes. The two unused memory mappings of the earlier histogram were removed. The other binary-grid diagnostics were reused.

## Independent rounding of the old marks

A separate improvement concerns the assignment of three old marks to frequencies $4,2,1$ in the displacement. First apply the [pairing of initial unit marks](Rowland-unit.md). For $d$ initial units when $d\ge8$ and $d=0$ otherwise, let $O=M-d$, $V$ the sum of fractions $b/t$ at $b\ge d$. Pad the three lists left after pairing by positions zero up to the sizes $O,O+1,O+3$. For $d>0$ the sum of remaining positions of $[0,d]$ is at most six in each coordinate, so each list has relative sum at most $V$.

The average relative position on every padded list is at most $9/16$. This follows from the ordinary chord at $d=0$. If $d>0,O=1$ all unpaired positions are at most three. Otherwise the gaps beyond $d$ are at least $d+1$, giving $d/t\le1/O$. The chord from $d$ to $t$ bounds the sum of the $O-1$ positions above $d$ by $Ot/2+(O/2-1)d$. In the first list the only extra possible position is zero. In the next two lists the additions are at most one and six. These are covered by the extra one and three slots respectively since $t\ge 8$. Finally $1/2+(O/2-1)/O^2\le9/16$.

Condition on all other lengths. The displacement as a function $F$ of the total relative shift is nonnegative, convex, nondecreasing and zero at zero. Drop the signs when bounding the remaining adverse contributions. Round each of the three positions independently to zero and one with the same mean. By convexity this increases the average cost. Increase all three probabilities to $p=\min(9/16,V/O)$. The expected value $f(p)$ of $F(4B_1+2B_2+B_3)$ for independent Bernoulli variables of parameter $p$ is convex. Indeed its second derivative is a sum of expectations of nonnegative two-coordinate differences by convexity of $F$. Thus $f(p)\le(V/O)f(9/16)/(9/16)$. Multiply by the list sizes to obtain an upper sum using $V(O^2+4O+3)$ and seven positive coefficients. The new pilot convex2.py gives 1.057 before using the smaller older alternatives at each depth. The paired remainder, ordinary recent marks, survivor and rounding costs are separate as before.
