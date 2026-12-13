# A proposed cutoff of $2^{40}$

This is an informal computer-assisted continuation of the [previous proof](Rowland-48.md) for $40\le L=\log_2 n<48$. Keep its notation, the positive main terms, and the same earlier hypotheses. Costs are in units of $C_0=C(\lfloor (n-1)/8\rfloor)$. Put $l=\lfloor L\rfloor$. Use
$$
 c_d=1.01(8/d)^{K(l-\log_2 d)-.01}\quad (8\le d\le400),
 \qquad c_d=1.01(8/d)^{l-\log_2(l-3)}\quad (7\le d<8).
$$
These are upper bounds for $C(n/d+100)/C_0$ by the [differential comparison](Rowland-differential.md), with the upper exponent covering $U(L-\log_2 d)$. The same bounds with $l=40$ suffice uniformly for $d\ge8$. Use the following constants for cumulative sums of $(m+1)^j$ through $y\le2^{46}$, relative to $C(y)$,
$$
 A=(20,1150,78000,8500000,2^{33},2^{43},2^{54},2^{67}).
$$
The first four follow from [the Pascal estimate](Rowland-constrained.md) with 18 doublings instead of 36. The other four follow directly from the last rawdiff.py row. The largest length argument used for the raw counts is below $2^{46}$.

## New transport data

Use the high grid and plus-sign count calculation in [the uniform prefix proof](Rowland-uniform-prefix.md), with $H=65536$. At a positive length $s$ put $V(P)=\sum_{b\in P} b/s$, including the endpoints. Start a second upper channel at the gap cap plus one per count. In pw.cpp use the same count slots and the following weight rule. A run of multiplicity $v$ contributes at most $v$ from the new endpoints, plus at most $1/(1+v)$ times the previous weight for a free run, or $2/(2+v)$ times that weight for a strict run. These follow from length growth. For long blocks keep the whole old weight and add the upper multiplicity. For origins at length through 2000 use the new gap cap plus two as before. Both channels are positive linear combinations and have the same prefix routing as before.

Record direct births of constrained endings above $H$ before any further steps, using the same atoms and ramps. The first six columns after the index weight each by $(m+1)^j$ at the new upper cap for $0\le j\le5$. Column seven uses $V$. Column eight uses $m+1$ only for endings other than a free double or strict single, permitting overcount from the small origins and large blocks. Include the whole high cell when bounding the cumulative mass through any point in it. The checker fullshell.py rounds each printed binary64 upper count upwards to an integer, adds the low raw bounds at $H$ when needed, and divides by the exact $C$ at the left endpoint. Through $2^{47}$ and from $2^{27}$ the cumulative constrained bounds from columns one through six are at most
$$
 G=(.002,.08,6,1500,2000000,6000000000)
$$
in units of $C(y)$. The sum over doubling intervals starting at $H$ of the maximum ratios in column two, omitting the low counts, is below 13.4. This includes the last isolated cell at $2^{47}$.

Let $V_0$ denote the cumulative sum of $V$ over constrained endings above $H$. Write $V_h(Y)=\sum_{t=1}^Y V_{h-1}(\lfloor(t-1)/2\rfloor)$, so the marks at the last constrained ending retain their earlier normalized weights through $h$ ordinary steps. An array of bounds on $V_h(y)/C(y)$ gives the next array by averaging as in integral.py, using each $C(X_{i+1})-C(X_i)$ with the ratio bound 128 places earlier and taking both endpoint averages. This uses zero for indices below the high grid. The checker rounds up in units of $10^{-14}$. Write $M_h(k)$ for the maximum in cells with $2^k\le X_i<2^{k+3}$, and $B_j(k)$ similarly for the full cumulative constrained ratios at order $j$. Denote the last column's full bound by $B_*(k)$.

## The three signed shells

For a single shell $8t-b\le n+7-4i$, $t>X$, first charge all constrained endings at $t$ as in the earlier proof. The cost is at most
$$
 B_1(l-3)c_{7.5}+(2B_0(l-3)+B_*(l-3))c_7 .
$$
For ordinary endings with $b\le H$ use $1.01(l+3)1150H/2^l$ by the earlier width bound. For $b>H$ present at the last constrained ending $s$, let $h$ be the number of subsequent ordinary steps. Thus $1\le h\le l-18$ and $t\le Y=\lfloor n/(8-2^{-h})+2\rfloor$. Fix all lengths except the last. There are at most $(b+16)/8$ possible terminal lengths. Since $s\le Y/2^h$, this costs at most
$$
 \frac{1.001Y}{8\cdot2^h} V_{h-1}(\lfloor(Y-1)/2\rfloor)
$$
before normalization. Using the adjacent bound on $B(Y)/C(Y)$ the total for these marks is at most
$$
 \sum_{h=1}^{l-18} 1.02(l+3)2^{-h}c_{8-2^{-h}} M_{h-1}(l-4)/8.
$$

For a freely created mark followed only by ordinary steps, the whole border costs $20c_{14}$ by alternation. Otherwise fix the next length $v$ and all later lengths through $t$. The eligible free lengths $b$ form an interval with nondecreasing counts. Alternation costs at most $20C(v/4)$ before normalization. At depth $h\ge1$ after the mark this gives at a single $t\le Y$ at most
$$
 20\cdot 2^{h-1} C(Y/4+8\cdot 2^{h-1}),
$$
by ordinary propagation with $g=2$. There are at most $1.001Y2^{-h}/8$ possible terminal lengths. The shift in the last $C$ increases the bound relative to $c_{30}$ by at most a factor 1.1 by the adjacent bound and $h\le l-18$. Thus the cost including the whole mark is at most $20c_{14}+30\cdot20\cdot2^{l+1}c_{30}/80$. The checker gives less than .251 for all three shells together.

## A periodic prefix at modulus five

For any translate $g$ of the function with values $(1,-1,-1,1,0)$ on residues modulo five, put $J(y)=\sum_{s\le y,P,b\in P}g(b)$. Then
$$
 |J(y)|\le315 C(y)\qquad (0\le y\le2^{47}).
$$
Through $H$ use the absolute raw bound 301. Above $H$ the inherited ordinary term uses $J(\lfloor(t-1)/2\rfloor)$ at length $t$. The new endpoint at ordinary steps costs at most $2A_0 C(y/2)$ over $H<t\le y$, by summing first for each parent. Constrained births cost at most column two for births above $H$. Induct through doubling intervals. Earlier ratios are averaged with total weight one, including the base at $H$. Hence it suffices to add the supremum of each error ratio in each doubling interval. Column two costs 13.4. The ordinary endpoint costs less than .1 by summing $40(k+4)2^{-k}$ over $k\ge16$ using the doubling inequality.

At $x=5,h=1$ the new letter $t$ gives coprime weights and costs at most $4A_0c_{12}$. For an old letter $b$ the length is $20s+10u+5v-4b$. As in the previous proof, after four shifts and positive increments the signed coefficient is
$$
 g(b)(n-20s+4b)_+/10
$$
up to a total error bounded by $16A_1 c_{16}$ after summation and normalization. Here $g$ has the shift specified by $n$. Replace the positive part by $(n-20s)_+$. The resulting term costs at most $315 c_{10}$ by integration of $J$. The difference of the two positive parts is nonnegative, nondecreasing in $b$, at most $4b$, and supported on $20s-4b\le n$.

* For $b\le H$ the difference costs at most $.4H A_1 c_{19}$, since $20s\le n+4H$.
* For $b>H$ already present at the last constrained ending with $h\ge0$ subsequent ordinary steps take $Y=\lfloor n/(20-4/2^h)\rfloor$. The cost before normalization is at most $.4Y2^{-h}V_h(Y)$. By doubling the total normalized cost is bounded by
$$
 \sum_{h=0}^{l-18} 1.02(l+3)\cdot .2\cdot 2^{-h} c_{10-2/2^h}M_h(l-5)<.002 .
$$
* For the other $b>H$, use that the partial sums of $g$ on any interval have magnitude at most two. The whole free mark costs at most $20\cdot 2^{l+1}c_{32}$ by summation by parts since $s\le n/16$ and the ordinary counts are nondecreasing. With $h\ge1$ subsequent ordinary steps use $s\le Y=\lfloor n/18\rfloor$. At fixed next length $v$ and subsequent lengths use the earlier alternation argument, with an extra factor at most $.8Y2^{-h}$ for the weight and partial sums. Summing through $Y$ after $h$ steps costs at most $.8Y2^{-h}\cdot 20\cdot2^h C(Y/2+8\cdot2^h)$. This is at most $20\cdot 2^{l+1} c_{36}$ per depth after normalization by the same shift comparison.

These costs, including the main periodic term, are below .260 together.

## Keeping the slopes of both increments

Use the positive projection in [the two-weight expansion](Rowland-projection.md). For an old profile of length $s$ with marks $b_i$ consider an upper length budget
$$
 ds+\sum_i q_i(s-b_i)\le N.
$$
Write $T_k(d;q)$ for the following charge when the last $k$ steps are ordinary and the remaining marks have all been inherited from the ancestor at that depth. With $j=|q|$ set $e=d+(1-2^{-k})\sum q_i$. One valid charge is $A_j c_e$ since all marks are at most $s/2^k$. For $k<3$ and $j>0$ take the smaller of this and
$$
 G_j c_e + \sum_{I\subseteq[1,j]} T_{k+1}\left(d+(1-2^{-k})\sum_{i\notin I}q_i\ ;\ (q_i)_{i\in I}\right).
$$
In the second option the ancestor at depth $k$ either ends constrained, or the marks outside $I$ are the whole border there and those in $I$ are proper. Cumulative $G_j C$ at a constrained ancestor above $2^{27}$ propagates through ordinary steps by the exact binary recurrence. The other ancestors at or below $2^{27}$ in this branch are charged separately. The same applies to the first option with $A_j$ at all sizes. For integrated charges $(N-ds-\sum q_i(s-b_i))_+/y$ use $T_0(d/2;q/2)$ provided $d+\sum q_i\le2y$. Indeed each branch has length coefficient at most $2y$ before halving, so integration costs a prefactor at most one. All uses have at most five marks.

For $2\le x\le8$ and $1\le h\le7$ enumerate the canonical words at both weights exactly as in the projection note. Allow all choices for a newer letter among old marks or the newer borders, keeping the newer assignments to newer borders injective. For each such pattern the slope $y$ and positive remaining mark coefficients $q$ of that note give minimum length before increments
$$
 (x+y+1)s+\sum_i q_i(s-b_i),\qquad \sum_iq_i=y-x-1.
$$
For $\gcd(x,y)\mid12$, multiply $T_0(x+y+1;q)$ by the magnitude of the most negative coefficient of $(1-z)(1-z^{12})/((1-z^x)(1-z^y))$. It suffices to check degrees through $13+\operatorname{lcm}(x,y)$. Indeed the number of nonnegative solutions at a nonnegative degree increases by one after adding the lcm if the gcd divides the degree, and stays zero otherwise. The increase cancels in the differenced coefficients. When the gcd does not divide 12, $x=5,7,8$ and $x\mid y$. Only one of the four degrees occurs modulo $x$. Charge the integrated bound with denominator $y$. In all these estimates one may allow noninjective old marks after the kernel cost has been bounded separately for each valid pattern.

Exclude from this table $h=1$ at $x=2,5$ and the polynomial $x=3,y=4$, accounted for elsewhere. At $x=2,h=2,y=6$ use instead
$$
 2(G_1 c_9+A_0c_{18}+T_1(9;3)).
$$
Indeed the whole mark at an ordinary ending alternates as in the preceding proof. Charge the constrained endings absolutely and take only proper marks at an ordinary ending in the last term.

The shortcheck.py cost over this range is below .151. For $8\le h\le31$ use $i=\lfloor\log_2 x\rfloor$, $j=\lfloor\log_2 h\rfloor$, $d=(x+1)(h+1)$. The charge is
$$
 b_x a(h-1)\sum_{p=0}^i\binom ip h^{i-p} A_{p+j}
 \begin{cases}(12/x)c_d & x\mid12,\\ c_{d/2}&x=5,7,8,\end{cases}
$$
where $b_x$ in order is $1,1,1,1,2,1,1$ as in the [joint bound](Rowland-normalized.md). In the second case for each earlier increment at most one degree is possible and $d\le2(x+1)h$. This costs below .0071. The joint bound handles $h\ge32$ for below .00058.

At $9\le x\le31$ use $2T_0(x+1;q)$ per canonical word with frequencies $q$, and for $32\le x\le63$ use $2a(x-1)A_{\lfloor\log_2 x\rfloor} c_{x+1}$. These cost below .116 in total. For $x=1$ only even $n$ require an additional expense. With the translations by divisors of six as before, charge one negative degree at the earlier weight $4\le h\le63$ not dividing six. Use $T_0(2(h+1);2q)$ through 31 and $a(h-1)A_{\lfloor\log_2 h\rfloor}c_{2(h+1)}$ thereafter, costing below .045. The polynomial terms at weights two and three cost less than .007 for the short weights by the earlier formula through 63.

The omitted large single weights in the polynomial and weight-one terms cost at most $130\cdot 2^{-14}$ by the normalized estimate since the targets are above $2^{32}$. At $x\ge64$ at the original targets use $4\cdot 2^{-32}$. For short cases with empty starting profiles and the discarded small ancestors in the recursive table, even $2^{44} N^3 A_5 C(2^{27})/C_0$ suffices. The $T$ recursion has at most $\sum_{r=1}^4 r^j$ nodes with $j$ marks, by choosing the stage at which each is dropped or retaining it. For the short pairs take $49\cdot2^3\cdot3^4\cdot8^3$ patterns by arbitrary half-palindromes and newer assignments, with at most 1300 nodes each and multiplicity at most 32 from the kernel. For the singles through 31 and the weight-one terms take $3\cdot354\sum_{r=0}^{30}4^{\lceil r/2\rceil}$ by the same reasoning. These bounds and all short crude terms fit in $2^{44}$ branches. Each permits at most two trailing ordinary steps after the small ancestor and at most one summation in an integrated charge. The allowance is below .0001 by differential comparison at $2^{27}$, with the ratio decreasing from $L=40$. These remaining costs are below .009 in total.

Summing gives an adverse bound below .81 for odd $n$, less than the available .861. For even $n$ add .045 against the larger main term $3\cdot 2.15$. Subject to the earlier hypotheses this proves the inequality on this interval. Verification files are in the [border-length archive](Rowland-length-verification.zip). The original all-length statement remains open.
