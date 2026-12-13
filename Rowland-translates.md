# Keeping the translates in the cyclic estimates

This extends the [weighted low sums](Rowland-3quarters.md). Use $H=666$ for the modulus-seven and modulus-eight computations, with the original upper seed limit $T=2000$. The constrained calculation of two successive free increments again uses their residues, now recording every nonempty pair subset of the frequencies $(4,2,1)$ as well as the triple times $1,m,m^2$. The full triple and both weighted records agree through 340 with the earlier results. At seven retain the ordered pair times the same powers and use the previous comparison starting all further credits at 666. The resulting mode-one estimate is below 715 through 58000.

## Exact ordinary terms at eight

Write $g=(1,-1,0,0,-1,1,0,0)$ and
$$G_S(P,a)=\sum_{(b_j)\in P^S} g(a+\sum_{j\in S}j b_j),\qquad S\subseteq\{4,2,1\}.$$
Here $P$ denotes all marks including both ends and the empty selection has value $g(a)$. Use the [single-mark table](Rowland-marked-moments.md) on singletons. At an ordinary endpoint $y$, each $P$ at length through $\lfloor(y-1)/2\rfloor$ produces exactly one child. Sum over $D\subseteq S$ the old $G_D$ with argument shifted by $y\sum_{j\in S\setminus D}j$. This holds by selecting precisely the labels outside $D$ at the new endpoint. Add the constrained records at each length. Check every subset and translate independently through 22 by the no-split period condition.

For the full triple take the signed sum through $H$ and add all ordinary endpoint increments beyond $H$ whose parents have length at most $H$. Once $y>2H+2$, omit the all-inherited increment and charge the full running prefix through $\lfloor(y-1)/2\rfloor$ separately by induction. The remaining small-parent increments then have period eight and zero mean by the nonzero subset slopes. Thus one needs the signed table only up to $2H+10$. On the larger parents the nonempty choices of new endpoint retain the previous discrepancy cost two, subtracting the exact cumulative raw moments at $H$ from the parent bounds. For constrained births after $H$ retain the previous deficit argument with the improved weighted input and constant-letter block credits. The table bound here and below is over the absolute values of all translates.

## Complete pairs at higher arguments

Use the [recent-position comparison](Rowland-recent.md) and its notation. At a constrained ancestor through 2000, or at the empty root, write $M=m+1$, $P_0=M(M+|J|)/2$, $W=|J|P_0$, $G=JX$ with the triple formed at that ancestor. Fix $k$ further ordinary steps to length $R$. At the next weight-two birth $4R+2u-q$, consider pairs of terminal lengths $j-1,j$ with $j$ even, $2000<j\le y$ and $4R+2\le j$. All $q$ qualify once. After the recent-position terms have been removed, the two nonoscillating expressions for each ancestor mark $q$ are $G$ and $(-1)^q X$. Their sum over all ancestor choices is $(M+1)G$.

The original upper charge here uses one ancestor whole mark and a chord of mass $M$ for the proper marks, giving $(M+1)(W+P_0)$ on every complete pair. Remove $(M+1)P_0$ up to 2000 and for ancestors through $H$ additionally remove $(M+1)W$ less the absolute sum of $(m+2)G$ grouped by ancestor length and maximized over translates. All powers of $J$ in the surrogate use exactly the same upper rows as the original charge. For each of the $k$ later choices of $q$ only the first expression remains in this part. Replace $W$ by the analogous absolute sum of $G$ through $H$. Use only the common interval of complete pairs for these credits, lifting the weights unchanged along the $k$ steps. The first implementation subtracted $W$ once more by counting a spare proper slot twice. This was caught on the empty ancestor and removed.

Use the [strict grid](Rowland-strict.md) with the second absolute moment $J^2$ transported by $(|J|+v)^2$ across a run of multiplicity $v$. When dividing a seed group into two subgroups use the smaller of the whole second-moment bound and the subgroup count times $M^2$, separately in each. Columns 56 to 61 in this modified grid are unused. The shared columns 0 to 49 and 68 to 73 agree with their earlier counterparts in the strict grid.

The resulting estimate for the triple through 32800 is below 3796. The earlier value below 3782 used the incorrect extra subtraction and is discarded.

## Period four

Set $f=(1,0,-1,0)$ on residues modulo four. Then $f(a+2b+c)=g(2a+4b+2c)$. Use the even translates of the subset with frequencies four and two, and check agreement through 340 with the earlier independent table. Retain the same ordinary calculation with $2H+2$ as the limit for the full small-parent increments. The new terms beyond that point average to zero on four successive ordinary endpoints. For larger parents charge four times $2M+1$ per parent for the new terms, using a complete block followed by at most three remaining endpoints. Include all inherited terms through the preceding prefix bounds.

The sum over $b$ factors as $J$, and at most $(M+|J|)/2$ choices of $c$ have the required parity. Use $|J|(M+|J|)/2$ on constrained terms through 32768, with the old heavier groups through 2000 bounded by $M|J|$. From 32769 onward one can use the latter estimate on the entire constrained range above 2000. The resulting ratio through 65536 is below 231.

## Interior of two short pairs

For $(x,y)=(2,8),(4,8)$ write $h=8/x$. In the interior $16s\le n-12$ the kernels at $r=i+hb+c$ are given by
$$
 K_2(r)=\tfrac32(-1)^r+\tfrac12(g(r)+g(r-2)),\qquad
 K_4(r)=\tfrac34((-1)^r+f(r)-f(r-1))+\tfrac12 g(r).
$$
Here $i=n+13-x-8$ modulo eight. These identities follow by checking the eight residues of the coefficients of $(1-z)(1-z^{12})/((1-z^x)(1-z^8))$ beyond its polynomial part. In both cases the sum of the alternating term without its scalar is $(-1)^i JM$. The constrained values of $JM$ computed by deleting the ordinary contributions from the single-mark table agree with a separate sum from the parity histogram.

For a positive number of ordinary steps and both marks inherited from a constrained ancestor through 666, maximize the adverse part of the signed sum by ancestor length over translates of the required parity. Use that upper charge in the interior simplex and retain the previous strip charge. The zero-step term retains the older direct comparison. The first column of the per-parity pair reports applies at odd $n$.

The [snapshot](Rowland-translates.zip) includes the companion [positive subfamily](Rowland-family.md). Its contribution is already included in the estimates. The numerical estimates here depend on the earlier grids and arithmetic and are not formal certificates.
