# A proposed cutoff of $2^{64}$

This is an informal computer-assisted continuation of [the pointwise argument](Rowland-256.md), depending on the same profile correspondence, the [averaged prefix bound](Rowland-uniform-prefix.md), the [raw moments](Rowland-raw-moments.md) and the [large-weight estimate](Rowland-large-weights.md). The aim here is $64\le L=\log_2 n\le256$. Put $z=L-64$, $N=n+13$, $X=\lfloor(n-1)/8\rfloor$, $C_0=C(X)$. All costs below are divided by $C_0$. They bound possible losses in the coefficient at $N$ after multiplication by $(1-q)(1-q^{12})$. We may ignore positive contributions when bounding a family from below.

## Scales

Write $c_d=C(\lfloor n/d+100\rfloor)/C_0$. Use the following upper bounds for $6\le d\le1024$:
$$
 c_d\le\begin{cases}
 1.001(8/d)^{L+2}&d\le8,\\
 2^{.74+(8.01+\log_2 d-64-.97z)\log_2(d/8)}&d>8.
 \end{cases}
$$
The second follows as in the earlier pointwise argument using $L-\log_2 L\ge58+.97z$ in the fractional growth estimate. The loss from the logarithm of the ratio of arguments is below $10^6/n$. Use the adjacent comparison for the first bound, and also if $d$ is so close to 8 from above that the numerator argument exceeds $X$. In all formulas involving the raw moments $A_j$ take $A_0=25$.

For $2^{40}\le y\le N$ write $l=\log_2 y$. For profiles ending constrained, the sum of $(m+1)^j$ through $y$ for $0\le j\le3$ is at most $C(y)\delta_j(l)$, where
$$
 \delta_j(l)=(.13A_{j+1}+3.2 A_j)f(1.5,Z(l)).
$$
Here $f(g,Z)=\exp(.5)g^{-Z+2+\log_2 g+.001}$ and $Z(l)=l-\log_2 l$. Write $s_{jd}=c_d\delta_j(L-\log_2 d)$ below, using the full upper endpoint $n/d+100$ even if the actual range is shorter.

To verify this, use the [moment proof](Rowland-moment.md) with the 64-piece chord at $\beta=1/2$. Relative to $f(1.5,Z)$ the mean of $f(1.5+i/128,Z)$ for $0\le i<64$ is at most .107 at $l=40$ and decreases. The extra atom costs one. Thus strict singles cost at most $(65/64)^3(.107A_{j+1}+A_j)$ in units of $f(1.5,Z)$. The free run with two copies costs at most $1.5(66/64)^3 f(1.49999,Z) A_j$. For the other short multiplicities use
$$
 (71/64)^3(6 f(2,Z) A_{j+1}+7.5 f(1.99999,Z) A_j).
$$
For long multiplicities use at most $l(1+16/64)^3 2^{-l+2\log_2 l+1.2} A_j$ by the endpoint comparison in the raw moment note. The dyadic ratio used there holds also from $l=40$ since $1+2/l\le 2^{.1}$. These give the stated constants, using $f(1.49999,Z)/f(1.5,Z)<1.002$ through $l=257$ and the other ratios maximized at 40. When $j=1$ the last two displays (short and long) can use exponent one in place of three. Denote their combined bound by $U(l)$.

A factor $(N-ds)_+/a$ per object of length $s$ with cumulative counts at most $A C(y)$ costs at most $(d/(2a)) A c_{d/2}$. Indeed sum by thresholds $0\le y\le\lfloor N/d\rfloor$ then use $2\sum_{i=0}^y C(i)=C(2y+2)-1$. We only use this with $d\ge16$. A count restricted to $s$ beyond a cutoff can use the same rule with its bound on that restricted cumulative count.

## The signed shell

Retain the main terms of [the two-increment proof](Rowland-threshold.md). Each of the three errors
$$
 E(A)=\sum_{t>X,P,b}(-1)^b [8t-b\le A],\qquad A=n+7,n+3,n-1
$$
costs less than .105. Here $b$ includes the whole border and zero. We give details because this estimate involves a range of scales.

* At a constrained ending $t$ all marks at most $t/2$ cost $s_{1,7.5}$. For a single strict run of multiplicity one or a free run of multiplicity two at the end there are at most two marks above $t/2$. Indeed before the strict step from length $r$ the largest proper border is smaller than the new gap, so is below half the new length, using also that the gap is at most $r$. For the free double the length before that run is below half the new length. Thus the remaining cost is at most $2s_{0,7}+c_7 U(L-\log_2 7)$. Together these cost less than .015.
* For free endings with $b<H=\lceil n^{.625}\rceil$, eligible lengths are at most $(H+20)/8$ in number, immediately after $X$. Each costs at most $A_1 B(t)$ before normalization. By the adjacent bound $B(t)\le1.001 C_0 (L+2)8/n$ here. The cost is below .017.
* Among the remaining free endings, if the mark and every subsequent stage are free, use alternation as in the earlier proof. The whole border costs $25c_{14}$. Otherwise fix the next free length $v>2H$. The cost at this step is at most $25 C(\lfloor v/4\rfloor)$ by monotonicity of the free count. This is at most $25\cdot 2(L+3) B(v)/H$ by doubling, including the possible endpoint adjustment by one. Propagate over later free steps at total cost at most $(L+2)c_{7.5}$ times this factor. These terms cost less than .00002.
* Otherwise take the last constrained length $s\ge H$ with the mark already present. Write $n/2^{i+1}<s\le n/2^i$, so $i\ge3$ since $2s<t\le n/7.5+2$. There are at most $i-2$ subsequent free steps since $2^{i-1}s>n/4$. For each positive number of such steps, the count at $t$ is bounded by $B(t)\delta_1(\max(.625L,L-i-1))$. Indeed at the first free length $v$ after $s$ use the cumulative estimate through $\lfloor(v-1)/2\rfloor$ if that budget reaches an eligible $s$. Then propagate by the binary recurrence. The sum of $B(t)/C_0$ in this shell is at most
$$
 (1+1.001\min(1/15,2^{-i}))^{L+2}-1,
$$
by $8t\le n+7+s$ and the adjacent comparison. For the factor $\delta_1$ use $\delta_1(L-4)1.5^{i-3}$ by the formula for $Z$. Each resulting product is maximized at $L=64$. In fact $\delta_1(L-4)$ decays by at least $2^{-.51z}$, while the logarithmic derivative to base two of the width bound is at most $\log_2(1+1.001/15)+1/(66\ln 2)<.12$. For $i=3$ through 9 the sum with factors $i-2$ is below .053. For $i\ge10$ replace the width by $68\exp(67/1024)2^{-i}$ at 64. The geometric sum costs less than .009.

The other displayed products in this shell also decrease with $L$ by their powers or logarithmic derivatives. The three errors together cost less than .315.

## Removing preceding weights at least 128

Write $x$ for the newest weight, $t$ for the preceding length and $h$ for the last free weight of the profile at $t$. For $1\le x\le6$ put $j=\lfloor\log_2 x\rfloor$, $k=\min(7,8-j)$, $Y=N/(x+1)$ and $G_0=1.5^k$. For $h\ge128$, the count through $Y$ weighted by $(m+1)^j$, divided by $C_0$, is at most
$$
 F_x=c_{(x+1)G_0}\sum_{r=0}^k 2^{1+[r<k]} A_{j+r} 1.18^r 1.5^{12(k-r)}.
$$

Indeed strip the last $k$ strict runs when available after the last free step, leaving an arbitrary profile. Otherwise strip all $r<k$ such runs plus $v_0\ge0$ extra repetitions of the last free gap, leaving a profile immediately after that free step. Let $v_i\ge1$ be the strict multiplicities. The length growth is at least $G=\prod(1+v_i/2)$ over the removed multiplicities, including $v_0$ when applicable. In the shorter case $h\le\prod(1+v_i)$ since a new gap has slope at most the current length's slope in the free increment. As $1+v/2\ge(1+v)^{\log_2 1.5}$ for integers $v\ge0$, we have $G\ge G_0$ in both cases. Each strict choice costs at most the then current gap count. Starting at $m$ gaps the product of these costs and the final marking cost is at most
$$
 (m+64)^{j+r}\prod_i (1+v_i/64)^8.
$$
With $D=Y/G_0$ and $R=G/G_0\ge1$, the cumulative ratio $C(\lfloor D/R\rfloor)/C(\lfloor D\rfloor)$ is at most $2R^{-12}$ for nonempty parents. For $R\le4$ use the fractional comparison and $D>2^{55}$. For $4\le R\le D$ use $u=\lfloor\log_2 R\rfloor$ doublings in the moment bound, whose exponent of decay exceeds $12(u+1)$ since $\log_2\lfloor D\rfloor\ge55$. Now sum over all tuples, using
$$
 \sum_{v\ge1}(1+v/64)^8(1.5/(1+v/2))^{12}<1.18.
$$
The first 64 terms give less than 1.177 and the rest are bounded by $3^{12}32^{-8}\sum_{v>64}v^{-4}$. The extra repetition sum starting at zero without the numerator $1.5^{12}$ is below two. This yields $F_x$. The six bounds are respectively below $.000107, .00000073, 10^{-12}, 5\cdot10^{-9},10^{-12},10^{-15}$. Allowing four shifts and $a(x-1)$ shapes costs less than .001 in total.

## Short pairs

Use the positive expansion of the earlier proof. Write $s$ for length before the previous increment $u$, then $t$ for the length just before the last increment $v$. The total length is affine in $u,v$ with coefficients $y,x$ and at least $ds$ for $d=(x+1)(h+1)$. Write $j_i=\lfloor\log_2 i\rfloor$. For $x=2,3,4,5,6$ and $h<128$ the generic charge is
$$
 a(x-1)a(h-1)2^{j_x[h\ge64]} A_{j_x+j_h} c_d
 \begin{cases}12/x& x\mid12,\\ 2N & x=5.\end{cases}
$$
Indeed the intermediate profile contributes at most $h$ new borders. For $x\mid12$ cancel the geometric factor, retaining only the $12/x$ possible negative shifts, each determining $u$. For $x=5$ charge the two negative degrees. Summing from respective lower limits $h=3,2,2,5,2$ through 127 costs less than $.009,.006,.00002,.022,.00001$ respectively, by direct substitution using the counts through 126. All bounds below using $c_d$ with $d>8$ decrease from $L=64$ since even the terms with $N$ have $d\ge32$ or grow more slowly than $2^{.97z\log_2(d/8)}$. For a coprime pair $x,y$ or more generally $\gcd(x,y)\mid12$ we also use the bound four when $\mathrm{lcm}(x,y)\ge12$. Indeed nonnegative solution counts at degrees 12 apart in the same residue modulo the gcd differ by at most two, by stepping the first variable over one residue class modulo the reduced second coefficient. This remains true across the initial degree after translating positive variables to nonnegative.

* **Weight one.** For even $n$ keep the three positive terms as in the earlier proof. In $a(n/2+6)-a(n/2)$ the weights $h=2,3,6$ are nonnegative by translation of the free increment. For $h=4$ the length tested is $8t+4u-2b-c$, now writing $t$ for the old length before this increment. For a free ending at $t$, each of $b,c$ is either $t$ or at most $t/2$. For a constrained ending charge both marks. The resulting cost including $h=5$ (one letter) and $7\le h<128$ is below .002 by
$$
 2(A_0c_{10}+A_1c_{11}+A_1c_{12}+A_2c_{13}+s_{2,10}
 +A_1c_{12}+\sum_{h=7}^{127}a(h-1)A_{j_h}c_{2(h+1)}).
$$
Odd $n$ have zero contribution from weight one.
* **Weights two and three with $h=1$.** For the letter $t=2s+u$ the two polynomial multipliers in the earlier proof cost at most 128 times the maximum count at $s\le n/6+5$. Expand that count by its own final weight, with the increment fixed at the target. An upper budget for both is
$$
 128(A_0c_{12}+\sum_{i=2}^{127}a(i-1)A_{j_i}c_{6(i+1)}+F_2)<.0001.
$$
Here $F_2$ covers all large weights since $n/6+5<N/3$. For weight two and an old letter, use the signed expression and shell above. For weight three the old letter gives $12s+6u+3v-2b$. At $b=s$ use $d=10$. For proper $b$ with free ending at $s$ use $d=11$, otherwise use the constrained count. This costs $4(A_0c_{10}+A_1c_{11}+s_{1,10})<.003$.
* **Weight two with $h=2$.** Write $t=4s+2u-q'$ with $q'$ an old border. The length is $4t+2v-b$. The three options for $b$ are $t$, $2s+u$ and an old border. In that order the coefficients of $u$ are $6,7,8$, so at most two negative shifts survive per assignment after cancellation (six shifts spaced by two). At $b=t,q'=s$ the exact multiplier on $q^{9s}$ is $q^8(1+q^6)/(1+q)$. Alternate over $s$ for free endings and charge constrained endings absolutely. For the other cases split $q'=s$ from $q'<s$, using $q'\le s/2$ at free endings in the latter case. The three costs together are below .010 by
$$
 2\big[(s_{0,9}+A_0c_{18}+A_1c_{10.5}+s_{1,9})
 +(A_0c_{10}+A_1c_{12}+s_{1,10})
 +(A_1c_{11}+A_2c_{13}+s_{2,11})\big].
$$
The empty case can be counted separately throughout.
* **Weights four and six with $h=1$.** At weight four the length is $8t+4v-2b-c$. A letter equal to $t$ costs no mark. Old letters cost one each and increase the lower length factor on $s$ by their multiplicity. For six use the generic charge. Together the cost is below .003 by
$$
 3(A_0c_{10}+A_1c_{11}+A_1c_{12}+A_2c_{13})+2a(5)A_2c_{14}.
$$

## Weight five

The length is $10t+5v-4b$. For $2\le h\le4$, any newly created border has slope between one and four in $u$. This gives coprime weights. For an old border the slope of the length is $10h$, so only one of the four degrees occurs modulo five. Charge $(N-(10(h+1)-4)s)_+/(10h)$ per assignment by the range of $u$. Together this costs below .00002 by
$$
 \sum_{h=2}^4 a(h-1)(A_{j_h+1}c_{5(h+1)-2}+4h A_{j_h}c_{6(h+1)}).
$$

For $h=1$, the letter $t$ gives coprime weights. An old letter gives length $20s+10u+5v-4b$, again with only one degree possible modulo five. For $s<n/32$ charge all old letters absolutely at cost $N A_1 c_{32}$. For $s\ge n/32$ with a constrained ending use the integrated bound with $d=16$ and $a=10$. For $b=s$ with a free ending use the period-five summation by parts of the earlier proof on the restricted interval. Including the letter $t$ all these costs are below .001 by
$$
 N A_1 c_{32}+.8\delta_1(L-6)c_8+4A_0c_{12}+16A_0c_{16}+12N A_0c_{32}.
$$

For a proper letter with $s\ge n/32$ ending freely, $b\le s/2$. When $b\le s/16$ use $d=19.75$. Otherwise consider the three intervals $s/2^{r+1}< b\le s/2^r$ for $r=1,2,3$. Along a chain of free steps only one ancestor length can belong to each such interval. If a constrained step intervenes at or after the mark then the last such step has length greater than $s/16\ge n/512$ and is followed by at most three free steps. For each of these depths the marked count at $s$ is bounded by $\delta_1(L-9) B(s)$ as in the shell. Thus the integrated cost is below .185 by
$$
 .9875 A_1 c_{9.875}+
 \sum_{r=1}^3(1-.2/2^r)(A_0+3\delta_1(L-9)) c_{10-2/2^r}.
$$

## Remaining weights

At weights seven and eight the palindromes are $abaaba$ and $abacaba$ respectively, with equality allowed. All four degrees are distinct modulo the weight. Constrained endings at $t$ cost $s_{2,8}$ and $s_{3,9}$ directly. For $t=2s+u$, if at least one of the displayed letters is $t$, then $y$ lies strictly between $x$ and $2x$, so $\gcd(x,y)\mid12$. If all are old, the length is at least $(3x+1)s+2xu+xv$, so there are at most $(N-(3x+1)s)_+/(2x)$ solutions per assignment over the four degrees. The charges are respectively
$$
 s_{2,8}+12A_1c_{16}+\frac{22}{28} A_2 c_{11}<.072,\qquad
 s_{3,9}+28A_2c_{18}+\frac{25}{32} A_3 c_{12.5}<.030.
$$

At weights 9 through 12 count canonical abundant palindromes, renaming letters by order of first appearance. For reproducibility start at the empty string. Given length $i$ and palindrome $w$, try $ww[k:]$ for each proper palindromic prefix length $k$, and $waw$ for every existing letter plus one new letter. Keep a candidate only if there is no intervening palindromic prefix. This lists each string once by its penultimate prefix. At weight 9 the letter frequencies are $(8)$ or $(6,2)$. At weights 10 and 11 together there are eight strings, each with at most two distinct letters. At weight 12 there are three with three distinct letters and nine with at most two. At free endings at $t$ each proper letter lowers its value from $t$ by at least $t/2$. At weight 9 all degrees are distinct modulo nine. At 10 through 12 allow two negative terms. The charges are
$$
 2s_{2,10}+A_0c_{10}+A_1c_{14}+2 A_1c_{11}+A_2c_{14}<.002,
$$
$$
 16(s_{2,11}+A_0c_{11}+2A_1c_{11.5}+A_2c_{15.5})<.002,\qquad
 2(3A_3+9A_2)c_{13}<.013.
$$
For weights 13 through 127 the sum of $2a(x-1)A_{j_x} c_{x+1}$ is below .0031. For weights at least 128 use the large-weight lemma at each degree, costing at most $4\cdot2^{-20}c_8$. Allowing $2^{50}N$ for all short-weight cases with empty starting profiles more than suffices, since with two increments the first has just one possible palindrome and the next at most $a(x-1)(h+1)^{j_x}$ choices. This is negligible by $C_0>2^{943+40(L-51)}$ from the fractional growth estimate with the starting grid.

Combining the displayed budgets costs less than $.70 C_0$ before normalization. The retained terms are at least $3S_+(X)$ at odd $n$ and $3S_-(X)$ at even $n$, hence at least $.861 C_0$ by the averaged prefix calculation. This would give positivity throughout the indicated range subject to the preceding computer-assisted arguments. No conclusion for the whole conjecture follows without the remaining interval.
