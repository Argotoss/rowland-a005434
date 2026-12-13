# A one-parameter test for the signs in Rowland’s conjecture

**Research draft, 12 December 2026.** This is a partial result. The asymptotic arguments in both notes are informal and need independent review. The computations use integer arithmetic. No claim of a solution is made.

I use the notation and estimates of [Two successive differences](Rowland-paired-margins.md), especially (2), (3), (4) and (9). The problem is [OEIS A005434](https://oeis.org/A005434). A profile consists of the gaps between consecutive periods of a binary word, including endpoints. Write $a(n)$ for the number of profiles of length $n$, with $a(0)=1$. Let $R(n)$ be the sum over profiles of the number of even proper borders minus the number of odd proper borders. This includes the empty border at positive length. Put $R(0)=0$.

## What this gives

For $n\ge1$, let
$$
D(n)=a(n+13)-a(n+12)-a(n+1)+a(n),\qquad m=\lfloor n/4\rfloor.
$$
Define $(Tv)(n)=\sum_{0\le t<n/2} v(t)$, including $(Tv)(0)=0$. Write $B(0)=1$, $B(n)=(TB)(n)$ for $n>0$, and
$$
S=a-Ta,\qquad G=R-TR.
$$
Here $S(0)=1$. At positive lengths $S$ counts the profiles whose most recent construction step was constrained.

The following functions are defined on $1\le x\le2$, with the endpoints identified. Set $s_j=2^jx$ for $j\in\mathbb Z$. Form positive weights $c_j$ by
$$
c_{j+1}=\frac{c_j}{e^{s_j}-1},\qquad \sum_j c_j=1,
\qquad W_x(t)=\sum_j c_j e^{-s_j t}.
$$
The recurrence determines the weights uniquely since both tails of the unnormalized sequence decay at least geometrically. Define
$$
U(x)=\sum_{t\ge0} W_x(t)G(t),\qquad
V(x)=\sum_{t\ge0} W_x(t)(S(t)-G(t)).
$$
Both series converge absolutely and uniformly. Put $x_m=2^{k_m}(\log_2 m)/m$ with $k_m$ chosen so that $1\le x_m<2$ for $m>1$. My reduction gives
$$
\boxed{\frac{D(n)}{3B(m)}=
\begin{cases}
U(x_m)+o(1), & n\text{ odd},\\
V(x_m)+o(1), & n\text{ even}.
\end{cases}} \tag{10}
$$
In particular, strictly positive minima of both functions would prove eventual positivity. A strictly negative value of either would yield infinitely many counterexamples. A zero minimum would need finer analysis. The result uses the asymptotic formula (9) in the earlier draft. All the profiles of length $t$ in one summand are ordinary profiles, independent of $x$.

The terms through $t=710$ can be controlled uniformly without sampling $x$. Write $U_{710},V_{710}$ for these finite sums. The accompanying certificate gives
$$
4.307\le U_{710}(x)\le4.357,\qquad
5.608\le V_{710}(x)\le5.694. \tag{11}
$$
The missing estimates are on the two infinite tails. For instance lower bounds of $-4.30$ and $-5.60$ respectively would suffice for the asymptotic part. A solution for every index would still require an effective threshold and a finite verification up to it.

## Why these weights occur

Consider chains of strictly positive increments $n_{i+1}=2n_i+u_i$, $u_i\ge1$. There are $B(N)$ chains from 0 to $N$. Let $K_N(t)$ be the number of chains from $t$ to $N$ divided by $B(N)$, counting the chain of length zero at $t=N$. Then $B(t)K_N(t)$ is the probability that a uniformly chosen chain from 0 visits $t$. Consequently
$$
\sum_{H\le t<2H}B(t)K_N(t)\le1 \quad(H\ge1). \tag{12}
$$
For any sequence $v$ one has the exact expansion
$$
v(N)/B(N)=\sum_{t=0}^N K_N(t)(v-Tv)(t).
$$
This follows by iterating the finite recurrence. In particular no asymptotic error is present here.

Take a subsequence on which $x_N\to x$. I claim $K_N(t)\to W_x(t)$ at each fixed $t$. Here are details including the two ends of the range of chain lengths.

A chain of $k\ge1$ steps from $t$ has $p_k(M-2^k t)$ realizations, where $M=N+1-2^k$ and $p_k(y)$ counts partitions of $y$ into $1,2,\ldots,2^{k-1}$ (powers of two only), zero for negative $y$. This follows by removing the mandatory ones from the increments. For $M\ge0$ the ratio to the count from 0 is
$$
L_{N,k}(t)=p_k(M-2^k t)/p_k(M).
$$
It is in $[0,1]$ since extra ones can always be inserted. For $k=k_N+j$ with fixed $j$, the ratio tends to $e^{-2^j x t}$. If $k-k_N\to-\infty$ the ratio tends to 1. If $k-k_N\to+\infty$ it tends to zero at every $t>0$.

To prove these assertions, bounded $k$ is elementary from the fixed-dimensional simplex estimate below, with the case $k=1$ immediate. For $k\to\infty$ and $M<2^k$ the ratio at $t>0$ is zero, a case possible only at the upper end. Otherwise let $d=k-\lceil 3\log_2 k\rceil$. First choose the counts of coins above $2^d$, leaving budget $y$ for coins $2,4,\ldots,2^d$, with ones determined. The count at budget $y\ge0$ lies between
$$
y^d/C_d\quad\text{and}\quad(y+2^{d+1})^d/C_d,\qquad C_d=d!\,2^{d(d+1)/2},
$$
by covering the simplex with unit cubes. The portion for any fixed choice of large coins in the numerator divided by the corresponding denominator portion is at most
$$
\exp\big(-d(2^k t-2^{d+1})/M\big)
$$
when $t>0$, by comparing the two volumes at remaining budget $y\le M$ (a negative numerator budget contributes zero). This resolves the upper end and gives the required upper limit in the central case.

For the matching lower limit, the total cost of the $O(\log k)$ large coin types is $o(M)$ in probability under the uniform partition measure. Indeed for any type of size $w$, the number of partitions spending at least $M/\sqrt{k}$ on it is at most $p_k(M-\lceil M/(w\sqrt k)\rceil w)$ by removing those coins. The same volume comparison bounds its probability by $\exp(-d(k^{-1/2}-2^{d+1}/M))$. A union bound suffices. For the other choices $y=M(1-o(1))$ uniformly. The ratio is at least $((y-2^k t)/(y+2^{d+1}))^d$ there when $k-k_N$ is bounded above. In the central case $d2^k/M\to 2^j x$ and at the lower end it tends to zero. This proves all three limits.

Now $K_N$ is the mixture of these ratios with weights $p_k(M)/B(N)$. Passing to a further subsequence, the offset $k-k_N$ has a limiting probability distribution on the integers with both infinities adjoined. This follows by diagonal selection of cumulative probabilities at every integer. The three limits just proved give a mixture of the stated exponentials and possibly a constant and a mass supported at $t=0$. There is no constant part since $K_N(t)\le1/B(t)$ and $B(t)\to\infty$. The limit $K$ obeys
$$
K(t)=\sum_{u>2t}K(u),\qquad K(0)=1, \tag{13}
$$
by first-step decomposition and domination by the summable $1/B(u)$.

For clarity, multiplying (13) out shifts each exponential to the next index and multiplies its weight by $1/(e^{s_j}-1)$. The right side has no mass at zero in the moment representation $K(t)=\int_0^1 z^t\,d\mu(z)$. Both measures are finite by (13) at $t=0$, and equality of all their moments forces equality by polynomial approximation on $[0,1]$. Thus the atom supported at $t=0$ vanishes and the weights are exactly $c_j$. Every subsequential limit is the same. Every phase is attainable because $\log_2(N/\log_2 N)$ grows without bound with successive differences tending to zero.

By the estimates of the earlier note,
$$
|G(t)|+S(t)\le t^{-\log_2(3/2)+o(1)}B(t).
$$
Using (12) in dyadic intervals gives uniform summable tails for both $K_N$ and $W_x$. Each $W_x(t)$ is continuous in the phase by uniform convergence on $1\le x\le2$. Thus the exact expansion applied to $R$ and $a-R$ gives (10) by (9) and compactness. In particular $U+V\ge1$ since $a\ge B$.

## An integer certificate for the finite part

Set $A_*(n)=a(n)$ and $R_*(n)=R(n)$ for $0\le n\le710$. Extend both by the homogeneous rule $v(n)=(Tv)(n)$ from 711 onward. This is equivalent to truncating their sources $S,G$ at 710. By the chain expansion their normalized limits along the phase $x$ are $U_{710}+V_{710}$ and $U_{710}$ respectively.

A simple induction verifies the bounds for all lengths of these auxiliary sequences. For the lower bound on $U_{710}$, form $v=1000R_*-4307B$. Check that $\sum_{i<k} v(i)>0$ and $v(i)>0$ for $k\le i\le2k$, with $k=99000$. Every later value is a prefix sum including the initial positive sum and only positive extra terms. Thus $v(n)>0$ for every $n\ge k$. Take limits, with a weak inequality. The other three comparisons are identical. In addition the same certificate gives
$$
0.4334\le U_{710}/(U_{710}+V_{710})\le0.4344.
$$
This avoids numerical quadrature and the need to bound the oscillation between sampled points. The signs in (11) are deliberately weak to allow equality on passage to the limit.

## How to count without signed corrections

The gap construction from the earlier note builds a profile from the innermost border outwards. A free step adds a gap strictly longer than the old length. A constrained step repeats the current gap or prepends a strictly larger prefix sum that is not a multiple of the first gap. The following observation gives an index rule for this last exclusion.

Suppose the current profile begins with $r$ copies of $h$. Call the remaining list $P$. If the run began freely, $h$ exceeds the length of $P$. Otherwise $h$ was the sum of the first $k$ gaps of $P$. Since this was a strict constrained increase, the length of $P$ is less than $2h$ by the gap rule. Set $k=0$ for the free case. For a strict next step, the allowed prefix indices of the entire list are exactly
$$
r+1,\ldots,m \quad \text{with } r+k\text{ removed if } k>0,
$$
where $m$ is the number of gaps. Indeed a forbidden longer prefix must use a positive multiple of $h$ in $P$, and only $h$ itself is possible. Its location is known already. Repeating the first gap just increments $r$. The rule uses positive counts throughout. It also gives a direct alternative to the formal signed expansion of the earlier draft, since all the allowed indices after the first free step are independent of the actual free increments.

In the code, $J(P)$ sums the signs $(-1)^b$ over all borders including the whole length. A child of length $u$ adds $(-1)^u$ to the sum. For faster enumeration to a maximum length $L$, a free child of length $u$ from length $t$ can be counted in bulk if $2u-t>L$. Its first gap $u-t$ is the shortest possible next constrained gap. Any descendants below the cutoff can therefore only take further free steps, because any new free gap is even larger. The code counts these children with running sums. At the end it subtracts the contribution of the full length. The 710 totals agree with the counts from the previous calculation, and the 321 overlapping signed counts agree with the separate prescribed-border computation.

## Why pairing the sources helps

There is extra cancellation which the absolute convergence bound does not use. With $E(n)=n^{o(1)}B(4n/7+O(1))$ as a size bound, I obtain
$$
\begin{aligned}
S(n)+S(n+1)&=a(\lfloor2n/3\rfloor)+O(E(n)),\\
G(n)+G(n+1)&=R(\lfloor2n/3\rfloor)+O(E(n)).
\end{aligned} \tag{14}
$$
In the notation $O(E(n))$, an arbitrarily small positive exponent may replace $o(1)$ in an upper bound. The saving relative to $B(2n/3)$ is $n^{-\log_2(7/6)+o(1)}$. This is an asymptotic saving. Its implied constant matters.

Here is the counting argument. Consider the last free step, starting with a profile $P$ of length $t$ and adding $h=t+u$ with $u\ge1$. Suppose the final step is constrained. The main family consists of one repetition of $h$ and nothing more. Its final length is $3t+2u$. All other families contribute $O(E(n))$ even allowing one marked border.

* If at least two constrained steps follow the free step then $n\ge4t$. For at most four strict increases, choose the run multiplicities and prefix indices in $n^{o(1)}$ ways after excluding the negligible long lists of Section 3 of the earlier draft. The final length determines $u$ uniquely. For five or more strict increases cut off the last five runs as in Section 4. Their remaining tail has length at most $(2/3)^5 n$. These two bounds both suffice after summing over the tail.
* If just one strict step follows, then $n=3t+2u+p$ for a nonempty prefix sum $p$ of $P$. When the last step of $P$ was free, $p>t/2$ and $t<2n/7$. Otherwise $t<n/3$ and there are only $S(t)$ such profiles. By Section 4 their sum is at most $n^{o(1)}B(4n/9+O(1))$. The empty profile allows no nonempty prefix. The same choice and marking estimates apply.

The main family at length $n$ contributes
$$
\sum_{\substack{3t+2\le n\\ t\equiv n\pmod2}} a(t)
$$
to $S(n)$. At $n,n+1$ the two ranges together take every $t$ up to $n/3$ within a bounded endpoint error. This gives the first line of (14), by the earlier estimate for $S(\lfloor2n/3\rfloor)$.

For the signed version first note that a sum of $a(t)$ against a fixed mean-zero periodic sequence up to $y$ is bounded by $y^{o(1)}B(4y/3+O(1))$. The free part is nondecreasing and the absolute sum of $S(t)$ satisfies this bound by (4). In particular $S(n+1)-S(n)=O(E(n))$ by the main family formula, since the two parities enter with opposite signs. Thus
$$
\sum_{t<n/2}(-1)^t a(t)=O(E(n))
$$
by summing the differences in pairs for $S$ and using monotonicity for the free part. For the sum of the errors here one uses $\sum_{t\le y} B(ct+O(1))=O_c(B(2cy+O(1)))$ for fixed $c>0$.

The free part of $R(n)$ contributes $TR(n)$ plus exactly this alternating sum. The constrained main family contributes
$$
\sum_{\substack{3t+2\le n\\t\equiv n\pmod2}}
\left(R(t)+(-1)^t a(t)+(-1)^{(n+t)/2}a(t)\right).
$$
Indeed the previous two border lengths are $t$ and $2t+u=(n+t)/2$. The sign of this latter length alternates within each fixed parity class. On pairing $n,n+1$ both contributions weighted by signs are bounded by the mean-zero periodic estimate up to $n/3$. The sum of $R(t)$ gives $TR(\lfloor2n/3\rfloor)$ up to bounded endpoint terms, and $G(\lfloor2n/3\rfloor)$ is within the error by (4) and the uniform size estimate in the earlier draft. This proves (14).

Numerically for every $6\le n\le709$ the quotient
$$
\frac{G(n)+G(n+1)}{S(n)+S(n+1)}
$$
lies between $4/17$ at 22 and $3/4$ at 9. Individual terms $G(n)$ can be negative, for example $G(7)=-1$. Formula (14) explains why pairing is useful. It also shows why the experiment cannot decide the signs by itself, since the leading term depends on $R$ at a shorter length.

## An exact conditional reduction for all lengths

There is also a route that bypasses the limit calculation entirely. It is formalized in `Renewal.lean` as `Rowland.Renewal.rowland_if`. Define
$$
X=R-3B,\quad Y=a-R-4B,\quad P_v(i)=\sum_{t<i}v(t).
$$
Two sufficient estimates remain open.

1. For every $i\ge710$,
$$
0\le G(i)+G(i+1)\le S(i)+S(i+1). \tag{15}
$$
2. For every $n\ge1288$, writing $m=\lfloor n/4\rfloor$,
$$
D(n)\ge 3\begin{cases}(TX)(m)& n\text{ odd},\\(TY)(m)& n\text{ even}.\end{cases} \tag{16}
$$

To see the choice of constants, $TR(m)$ is the predicted odd contribution after dividing by 3. The $3B(m)$ subtraction gives room for error. On the even side the prediction is $T(a-R)(m)$, and the allowance is $4B(m)$. Formula (9) in the previous note would imply (16) for sufficiently large $n$ but does not show it from 1288. The constants are chosen using the finite data. This route needs only the two displayed estimates and the finite initial comparisons.

For $v=X$ or $Y$, put $q=v-Tv$. At positive lengths $B-TB=0$, so (15) makes each pair $q(i)+q(i+1)$ nonnegative. Now
$$
P_v(i+2)=P_v(i)+P_v(\lceil i/2\rceil)+P_v(\lceil(i+1)/2\rceil)+q(i)+q(i+1).
$$
The minimum prefix sums on $161\le i\le711$ are 534551 for $X$ and 172424 for $Y$. By induction every prefix at index at least 161 remains positive. For $n\ge1288$, the prefix index in (16) is at least 161, hence $D(n)>0$. The finite check through 1287 completes the implication.

The script `bridge.py` checks the initial comparisons by computation and verifies the earlier, overlapping ranges of both estimates. These computations are separate from the Lean proof. Lean verifies the implication with the two finite initial comparisons and the two infinite estimates as explicit hypotheses. It does not certify the table entries or discharge those hypotheses.

## A weaker sign test for the limits

Even (15) can be relaxed for the asymptotic question. Set $w(i)=B(i)/\sqrt i$. For all $i\ge710$ it would suffice to prove
$$
G(i)+G(i+1)\ge -32(w(i)+w(i+1)),\qquad
(S-G)(i)+(S-G)(i+1)\ge -40(w(i)+w(i+1)). \tag{17}
$$
Here is the quantitative justification. The integer comparison certificate with slightly different cutoffs gives $U_{709}\ge4.30$ and $V_{708}\ge5.60$. Also $G(710)>0$, $(S-G)(709)>0$, and $(S-G)(709)+(S-G)(710)>0$. By grouping pairs starting at either of two successive indices, every prefix sum of $G+32w$ from 710 onward is nonnegative. The same holds for $S-G+40w$ from 709 onward, using the two initial comparisons there. Since $W_x$ is decreasing, summation by parts preserves these signs. By (12),
$$
\sum_{i\ge H}W_x(i)w(i)\le\frac{1}{\sqrt H(1-2^{-1/2})}.
$$
Thus the losses are at most $32/(\sqrt{710}(1-2^{-1/2}))<4.11$ and $40/(\sqrt{709}(1-2^{-1/2}))<5.14$. Both functions would be strictly positive. Estimate (17) is unproved. It serves only to quantify how much cancellation one needs to control.

## Extended numerical checks through length 2000

I computed the totals $a(t)$ and signed sums $R(t)$ through $t=2000$ with a second implementation of the counting formula. It sums over the last two independent free increments by arithmetic progressions. A one-increment program produced identical rows through 1350. The direct counter agreed through 710. The first 1300 total counts also agree with the table used in the earlier investigation. The programs that compute signed sums all use the same gap rule, so their agreement checks implementation errors, not the underlying characterization.

The new endpoint is $a(2000)=1,546,848,166,463$ and $R(2000)=795,722,127,176$. The table permits exactly 1987 comparisons. The minimum $D(n)$ remains 4 at $n=3$. For the 700 additional cases from 1288 through 1987 the minimum is 15,683,526 at $n=1299$.

* Condition (15) holds for every $710\le i\le1999$. In this interval the ratio of the two consecutive $G$ terms to the corresponding $S$ terms lies between 0.3407 and 0.3860.
* Condition (16) holds for every $1288\le n\le1987$. In fact, even removing the two allowances $3B$ and $4B$ left a positive residual in every case checked from 1 to 1987. The smallest unadjusted residual in the new interval was 2,357,141 at $n=1323$. No all-length sign claim for this stronger comparison follows from (9).
* The same integer certificate applied to the longer truncation gives
$$
4.785\le U_{2000}(x)\le4.837,\qquad 6.429\le V_{2000}(x)\le6.515,
$$
and $0.4260\le U_{2000}/(U_{2000}+V_{2000})\le0.4268$. These bounds apply to every phase, with the sources truncated at 2000. The difference between the two truncations illustrates why dropping the tail needs justification.

The exact finite-length route is now numerically checked up to $i=1999$ for (15) and $n=1987$ for (16). To finish by this route, one would have to prove those inequalities beyond the checks, and certify the finite inputs for a fully formal solution.

## Remaining work

The two explicit inequalities (15) and (16) would settle all lengths together with the finite base cases. For the asymptotic route, sufficiently strong bounds on the negative parts of the two tails in (11) would prove strictly positive limiting functions. Absolute convergence alone supplies no numerical bound at 710. Even proving uniform positive limits leaves the task of making (9) effective or finding a direct finite-length inequality. No solution PR is warranted by these results.

The background gap rule and prior counting work are due to [jiyongparkphysics](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f) and the [Brean0 reduction](https://github.com/lefttosolve2/open-math-agents/pull/141095), as detailed in the earlier note. The new enumeration and the integer comparison script are in the accompanying archive.
