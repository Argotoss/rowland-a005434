# Two successive differences in Rowland’s conjecture

**Research draft · 11 December 2026 · A005434**  
This is an informal argument for a partial result. The full conjecture remains unresolved. Two separate Lean files check the compression estimate and the arithmetic of the exceptional weights. The asymptotic argument below still needs independent review.

## 1. Statement

Let $a(n)$ count distinct period sets of binary words of length $n$, with $a(0)=1$. Set
$$
D(n)=a(n+13)-a(n+12)-a(n+1)+a(n).
$$
[Rowland’s question](https://oeis.org/A005434) asks whether $D(n)>0$ for every $n\ge1$. I obtain
$$
\boxed{D(n)+D(n+1)=(3+o(1))a(\lfloor n/4\rfloor).} \tag{1}
$$
In particular, if this argument holds, sufficiently large exceptions must be isolated. The proof gives no explicit starting index. In fact, for every fixed $0<\delta<\log_2(33/32)$ the relative error in (1) is $O(n^{-\delta})$. Sections 7 and 8 identify the extra term that prevents the same proof from settling each individual sign. It amounts, to leading order, to counting even and odd proper borders at length $\lfloor n/4\rfloor$.

The main idea is to sum over three independent choices of gaps between periods. Taking two differences suppresses the resulting poles enough to leave an error of lower order. For the individual conjecture a double pole at $-1$ survives at exactly one triple of weights.

## 2. Profiles and their extensions

Augment the periods by $0$ and the word length $t$. Write their successive gaps, from left to right, as a list $G$ of positive integers. The list determines the signature, including its length. A border of length $b$ means that the first and last $b$ letters agree, so $t-b$ is a period. Include the empty and whole borders.

Here I use the [gap extension rule and signed counting method](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f) of jiyongparkphysics. I include details because the uniform estimates need the exact admissibility criterion. Prepending a gap $p$ creates a word of length $t+p$ with longest proper border of length $t$. The remaining gaps describe this border, by nesting of borders. Let $h$ be the first gap of $G$ when $t>0$. The counting framework for this sequence is surveyed by [Rivals, Sweering and Wang](https://arxiv.org/abs/2209.08926).

* **Free extension.** Take $p=t+u$ for any $u\ge1$. This includes the first gap from the empty list.
* **Repetition.** Take $p=h$.
* **Other constrained extension.** Take a prefix sum $p$ of $G$ with $h<p\le t$ and $h\nmid p$.

For the free case with $t>0$, start from a representative $w$ and use $w c^u w$ for a constant letter $c$. Here is [Brean0’s Fourier padding argument](https://github.com/lefttosolve2/open-math-agents/pull/141095). For a primitive $p$-th root $\zeta$, the two sums of the letters of $w c^u$ weighted by $\zeta^i$ differ by a nonzero geometric sum. Choose the letter giving a nonzero sum. A shorter period $q\le t$ would give cyclic invariance under a shift of $q$ of the first $p$ letters, forcing the sum to vanish. For $t<q<p$, comparison at each index $i<t$ gives either $w_i=c$ or $w_i=w_{i+q-p}$ with a strictly smaller index. This again forces a constant block. At $t=0$ take an unbordered word, for instance a single one followed by zeros.

For $p\le t$ the tail word must have period $p$, and $p<h$ is impossible. The $p$-periodic extension has least period $p$ exactly when the first $p$ letters form a primitive block, since the extension contains two copies. This holds for $p=h$. For $p>h$ a proper power would give a period $d$ of the tail with $d\mid p$ and $d\le p/2$. Then $h\le d$ and $h+d\le t$, so Fine–Wilf gives $h\mid d$. Conversely if $h\mid p$ the block is a proper power. Fine–Wilf also gives $t<h+p$ for every admissible strict constrained extension. In particular **any strict increase of gap multiplies the current length by more than $3/2$**, since $p>\max(h,t-h)$ in the constrained case.

Every profile is generated uniquely. Gaps are nonincreasing from left to right. In building from the right, a run is a new strictly larger gap followed by zero or more repetitions.

## 3. Long lists of gaps are rare

Write $L=\log_2 N$. For any fixed $\epsilon>0$, the number of profiles of length at most $N$ with more than $N^\epsilon$ gaps is at most
$$
2^{(1/2-c_\epsilon)L^2}
\tag{2}
$$
for some $c_\epsilon>0$ and all sufficiently large $N$.

There are $O(L)$ runs by the growth bound. Denote the multiplicities by $v_i$. The factor for a run after the first is at least $1+v_i/2$, and the first length is at least $v_1$. Thus $\sum_i\log_2 v_i=O(L)$. We may fix all multiplicities, all run types (free or constrained at their first step), and the integer parts of the logarithms of all end lengths at a total cost of $O(L\log L)$ bits. Indeed the multiplicities can be written in self-delimiting binary using $O(\sum_i(1+\log_2 v_i))$ bits.

Write $X,Y$ for the log lengths just before and after a run, taking $X=0$ at the first run. Put $M=\max_{j<i}\log_2 v_j$, initially zero, and $M'=\max(M,\log_2 v_i)$. A free choice costs at most $Y+O(1)$ bits. A constrained choice costs at most $M+O(\log L)$ bits, since it is one of at most $O(L)2^M$ prefix sums. These bounds can be used along a branch with the fixed bins, since the free choice uses the known upper endpoint of its bin.

Set $\alpha=1/\log_2(3/2)$ and
$$
P(X,M)=\tfrac12 X^2-\tfrac12(\alpha M-X)_+^2 .
$$
At fixed $M$, its derivative in $X$ is $\max(X,\alpha M)$. This pays for each ordinary run up to $O(\log L)$ bits. For a strict constrained run, $Y-X\ge1/\alpha$. For a free run after the first, $Y-X\ge1$ and the integral over the last unit is at least $Y-1/2$. The first run costs at most $Y+O(1)\le Y^2/2+O(1)$.

For clarity, we must also pay for increases of $M$.

* When $M'\le L^{2/3}$, the sum of the drops in potential from updating $M$ at fixed $Y$ is $O(L^{4/3})$, by the telescoping bound $\alpha^2(M'^2-M^2)/2$ on each drop.
* For a new record $M'>L^{2/3}$, the run has $Y-X\ge M'-1$ and $Y\ge M'$. Its net gain in potential is at least
$$
\tfrac12(M'-1)^2-\tfrac12(\alpha-1)^2 M'^2 .
$$
The quadratic coefficient is positive because $\alpha<2$. For sufficiently large $L$ this pays the run cost of at most $L+O(\log L)$ and leaves at least $\eta M'^2$ for a fixed $\eta>0$. This estimate includes a possible first run of record size.

If there are more than $N^\epsilon$ gaps then the largest record has $M'\ge\epsilon L-O(\log L)$. Summing the costs and using $P(Y,M')\le L^2/2$ proves (2). The bound remains negligible compared to $B(cN)$ below after multiplication by any fixed polynomial, for every fixed $c>0$.

## 4. Comparison with binary partitions

Let $B(0)=1$, and $B(n)=\sum_{0\le t<n/2} B(t)$ for $n\ge1$. Let $P(j)$ count ordinary partitions of $j$ into powers of two. For $n\ge1$ one has $2B(n)=P(n+1)$. Indeed $P(j)=\sum_{0\le h\le j/2}P(h)$ by stripping the ones and halving the other parts. At $j=n+1$ the first two summands give $2=2B(0)$ and the rest give $2B(h-1)$ by induction. This corrects an earlier indexing error. For example $B(5)=3$, $P(6)=6$ and $P(4)=4$. It is nondecreasing. All arguments of $B$ are rounded down unless explicitly integral. We need
$$
B(cN)/B(N)=N^{\log_2 c+o(1)}\quad(c>0\text{ fixed}).\tag{3}
$$
To see this take $k=\lfloor\log_2 N-2\log_2\log_2 N\rfloor$. For $m$ comparable to $N$, count the choices of multiplicities of $2^1,\dots,2^k$ with weighted sum at most $m+1$. Unit cubes at these integer points sandwich the corresponding simplex between budgets $m+1$ and $m+1+\sum_{j=1}^k 2^j$. The lower volume is $(m+1)^k/(k!\,2^{k(k+1)/2})$ and the upper differs by a bounded factor. The remaining larger parts have at most $2^{O((\log L)^2)}$ choices, since there are $O(\log L)$ such sizes with $O(L^2)$ possible multiplicities each. The ones are determined. The resulting bounds on $P(m+1)$ are divided by 2 for $B(m)$. Taking the ratio with the same $k$ proves (3), and also gives $\log_2 B(N)=L^2/2+O(L\log L)$.

Let $F(n)$ count profiles whose last step in the construction is free, and $S(n)$ those ending with a constrained step. Then
$$
a(n)=F(n)+S(n),\qquad F(n)=\sum_{0\le t<n/2}a(t) \qquad(n>0).
$$
In particular $a(n)\ge B(n)$. We claim
$$
a(n)=O(B(n)),\qquad S(n)\le n^{o(1)} B(2n/3).\tag{4}
$$
Write $U(x)=\max_{0\le t\le x} a(t)/B(t)$. Temporarily aim for the second bound with an extra factor $U(n/2)$. Discard the exceptional profiles of (2). In counting the others, each bounded number of choices of gap indices, run types and multiplicities costs $n^{O(\epsilon)}$. We use $n^{o(1)}$ for an upper bound valid with every positive exponent, since $\epsilon$ can be taken arbitrarily small.

Look at the part after the most recent free step. If it contains at least five strict increases, cut off the last five such runs with all their repetitions. The remaining length is at most $n(2/3)^5$. Summing over the remaining profiles gives at most $n^{o(1)}U(n/2) B(2n(2/3)^5+O(1))$ by the recurrence for $B$. Here $2(2/3)^5<1/3$.

Otherwise take the tail just before the most recent free step, of length $t$. The free gap $t+u$ is followed by at least one constrained gap at least as large, hence $3t\le n$. Once the tail and the bounded list of run choices and prefix indices are fixed, $n$ is an affine function of $u$ with positive coefficient, so there is at most one $u$. Summing over $t\le n/3$ gives at most $n^{o(1)}U(n/2)B(2n/3+O(1))$.

Together these estimates give $S(n)\le n^{o(1)}U(n/2) B(2n/3)$, which is the bound needed below. Therefore $a(n)/B(n)\le U(n/2)(1+n^{-\log_2(3/2)+o(1)})$ by (3). Taking running maxima on dyadic intervals gives a bounded product, hence $U=O(1)$. In particular $S(n)=o(B(n))$. For each fixed integer $j$, the formula for $F$ now shows $a(n+j)/a(n)\to1$, because the change in $F$ is $O(B(n/2+O(1)))$ and the two $S$ terms are $o(B(n))$.

## 5. Three free variables

Put $D_h f(n)=f(n+12+h)-f(n+12)-f(n+h)+f(n)$ for $h=1,2$. We estimate $D_h a(n)$ by extracting coefficients of $(1-X^h)(1-X^{12})\sum a(i)X^i$ at $N=n+12+h$.

Starting from the outside of an arbitrary nonempty profile, read back to the third free step. This gives three groups, each consisting in construction order of one free step and then zero or more constrained steps. The outermost group can consist of a free step alone. If fewer than three free steps exist, use only those present.

First remove profiles having at least 80 constrained steps in any of these groups, choosing the outermost such group. Their total count at each of the four lengths is $o(B(n/4))$. Here are details of this truncation.

* By (2) assume the profile has at most $N^\epsilon$ gaps. If the chosen group has at least twelve strict constrained increases, cut just before its last twelve strict increases. The inner tail then has length at most $N(2/3)^{12}$. The removed portion has at most two later free choices and a bounded number of runs, counting the outer groups as well. If the chosen group has fewer than twelve strict increases, cut immediately before its free step. At least 81 new gaps at least as large as the length of the inner tail are then added. Its length is at most $N/82$.
* In either case the tail length is at most $N/82$ since $(2/3)^{12}<1/82$. The removed part has at most three free choices. There are $N^{O(\epsilon)}$ ways to specify run multiplicities and prefix choices besides those free variables. The final length is a positive linear function of the free variables plus a constant. Thus at most $N^2$ assignments are possible, also a valid bound if there are no free choices. By (4) and the recurrence the bound is $N^{2+o(1)}B(N/41+O(1))=o(B(n/4))$.
* If fewer than three free steps remain and the groups are short, the number of gaps is bounded. This contributes at most a polynomial in $N$.

For the remaining profiles fix the three group sizes. There are only finitely many size triples. Start from any inner profile $P$ of length $t$ and introduce the three free increments $u_i\ge1$ in construction order.

To remove dependence of the admissible prefix indices on $u_i$, use a signed sum as in the [fixed-border calculation](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f). Keep the tag $Q=\lfloor t/h_0\rfloor$ with $h_0$ the first gap at the current stage. A free step resets $Q$ to 1. A constrained step takes one of the following options.

1. Repeat the first gap and increase $Q$ by 1.
2. Add every prefix sum of two or more gaps as a possible prepend, with sign $+1$ and new tag 2.
3. Subtract every multiple $j h_0$ for $2\le j\le Q$, also with new tag 2.

These subtractions are exact because the multiples occur among the periods. All admissible strict constrained choices have new tag 2 by $p\le t<2p$. Rejected copies cancel as identical lists with identical tags, even under later operations. After the first free step the tag is bounded by the fixed group sizes. It is important to truncate by group sizes before this expansion, since individual formal lists need not be valid profiles.

Each resulting term of the generating function, up to sign, is
$$
X^{L(P)}
\frac{X^{x+y+z}}{(1-X^x)(1-X^y)(1-X^z)}. \tag{5}
$$
The weights $x,y,z$ correspond to the most recent, second most recent, and third most recent free steps. They belong to a fixed finite set. Put $W=1+x+y+z$. Then
$$
x\ge1,\qquad y\ge1+x,\qquad z\ge1+x+y,\qquad L(P)\ge Wt. \tag{6}
$$
To check these assertions, start with coefficient 1 on each gap in the final length and undo the steps. Undoing a constrained prepend adds nonnegative weights to the remaining gaps, increasing the first weight by at least 1. Undoing a free prepend with current weight $w$ extracts its independent variable with coefficient $w$ and adds $w$ to **every** remaining gap. Here $x=1$ exactly when the outermost group consists of just a free step. The weights are bounded independently of $P$ since each operation increases the maximum weight by at most a bounded factor.

For tails with at most $N^\epsilon$ gaps there are $N^{O(\epsilon)}$ terms per tail. The other tails are negligible by (2), even allowing polynomially many terms and choices of the three increments. We do not restrict the ranges of the increments in (5).

## 6. The poles and the paired difference

At a primitive $d$-th root of unity the pole order remaining after the differences is
$$
\ell_d=\max\{0,\ [d\mid x]+[d\mid y]+[d\mid z]-[d\mid h]-[d\mid12]\}.
$$
Let $\ell=\max_d\ell_d\ge1$. Partial fractions bound the coefficient of each shifted term by $O(N^{\ell-1})$. All constants are uniform because the weight triples are from a fixed finite set. By (6) only $t\le N/W$ contributes. Summing over the tails gives
$$
N^{\ell-1+o(1)}B(2N/W+O(1))
=B(n/4)\,N^{\ell-1+\log_2(8/W)+o(1)}. \tag{7}
$$
This is negligible whenever $W>4\cdot 2^\ell$.

**Arithmetic check.** For $x\ge2$ under (6) the only failure of this strict inequality for $h\in\{1,2\}$ occurs at $h=1$, $(x,y,z)=(2,4,8)$, $d=2$. For $x=1$ the only critical triple is $(1,2,4)$, for both values of $h$. Both arithmetic implications are checked in the accompanying Lean file.

For $x=1$, order 1 with $W\le8$ gives the indicated triple. Higher order requires $d\nmid12$ dividing both $y$ and $z$, with order exactly 2. Thus $y\ge5$ and $z\ge10$, giving $W\ge17$.

For $x\ge2$, $W\ge12$ handles order 1. For order at least 2 and $W\le16$, $x\le3$ and $y\le5$. If $d\mid12$ it must divide all three weights and must not divide $h$. This leaves $d=2$, $h=1$, $x=2$, $y=4$, $z=8$. If $d\nmid12$ it must divide at least two weights, forcing $d=y=5$, $x=2$, $z=8$, impossible. For order 3 and $W\le32$ we need $d\nmid12$ dividing all weights and $x\le7$. Thus $d=x=5$ or $7$. When $x=7$, $y\ge14$ forces $W>32$. When $x=5$, $y\ge10$ and $z\ge16$ with $5\mid z$ also force $W>32$.

The triple $(1,2,4)$ requires exactly three free steps with no intervening constrained steps in these groups. In fact at each stage undoing a constrained step would increase the next weight above its minimum. Thus the length is $8t+u_3+2u_2+4u_1$ with $u_3$ the most recent increment. The factor after differencing, apart from $X^{8t}$, is
$$
X^7(1+X^4+X^8)
\begin{cases}
1/(1-X),&h=2,\\
1/(1-X^2),&h=1.
\end{cases}
$$
With $N=n+12+h$ the contribution is therefore
$$
\big[\,h=2\ \text{or}\ N\ \text{odd}\,\big]
\sum_{j=0}^2\ \sum_{0\le t\le (N-7-4j)/8} a(t).
$$
Each sum over $t$ equals $F(2\lfloor(N-7-4j)/8\rfloor+1)$, asymptotic to $a(\lfloor n/4\rfloor)$ by Section 4. For $h=2$ every other triple is negligible by (7). Since $D_2 a(n)=D(n)+D(n+1)$, this proves (1).

For the stated error rate, the strict integer inequality in (7) gives $W\ge 4\cdot 2^\ell+1$. The smallest saving in the exponent is therefore at least $\log_2(33/32)$, up to $o(1)$. The truncation in Section 5 saves more. The fixed shifts in Section 4 incur relative error $n^{-\log_2(3/2)+o(1)}$, also smaller. All the upper bounds with an arbitrarily small extra exponent can be taken simultaneously since the number of group sizes and weights is fixed.

## 7. The single remaining oscillation

For $h=1$ the additional exceptional triple $(2,4,8)$ can be read directly. There is exactly one outer constrained step, since each such step increases the first weight. There is none between the free steps, because in reversing the construction an intervening constrained step would at least double the current minimum weight. More explicitly, immediately after reversing the most recent free step the remaining weights are at least 3. Reversing any further constrained step would give a first weight at least 6. After reversing the second free step the remaining weights are at least 7.

Write $\mathcal B(P)$ for the borders of $P$, including 0 and $t$. The last free step is followed by a choice of a prefix sum, including the first gap, with no subtraction since $Q=1$. The last two weights are 4 and 8 exactly when the selected prefix contains all three new free gaps. Its complementary suffix has length $b\in\mathcal B(P)$. Thus the total length is
$$
16t-b+2u_1+4u_2+8u_3,
$$
where the increments here are numbered from newest to oldest. The rational factor after taking differences is
$$
\frac{X^{14}(1-X)(1-X^{12})}{(1-X^2)(1-X^4)(1-X^8)}.
$$
Its only double pole is at $-1$, with leading part $(3/8)(1+X)^{-2}$. The coefficient at degree $j\ge0$ is $(3/8)(-1)^j j+O(1)$. The bounded errors sum to $o(B(n/4))$ since $t\le N/15$ and (2) controls the number of border choices. With $N=n+13$ define
$$
Y(N)=\frac18\sum_{t\ge0}\ \sum_{P\text{ of length }t}
\ \sum_{b\in\mathcal B(P)}(-1)^b (N-16t+b)_+ .
$$
For the empty profile count its sole border 0 once. The result is
$$
D(n)=3[2\mid n]\,a(\lfloor n/4\rfloor)
+3(-1)^{n+13}Y(n+13)+o(B(n/4)). \tag{8}
$$
Here the $(1,2,4)$ contribution is zero for odd $n$ and is evaluated in Section 6 for even $n$.

An estimate keeping $Y(n+13)/a(\lfloor n/4\rfloor)$ uniformly away from both 0 and 1 would prove eventual positivity for individual $n$. Controlling this signed border sum and making the error bounds effective are still open tasks in this approach. The paired result by itself cannot certify any particular unchecked index.


## 8. A simpler description of the oscillation

There is a way to remove the moving weight from (8). For $m\ge1$ put
$$
R(m)=\sum_{P\text{ of length }m}\ \sum_{b\in\mathcal B(P),\,b<m}(-1)^b .
$$
Thus $R(m)/a(m)$ is the mean number of even proper borders minus odd proper borders, including the empty border. With $m=\lfloor n/4\rfloor$, I get
$$
D(n)=3\begin{cases}
R(m),& n\text{ odd},\\
a(m)-R(m),& n\text{ even}
\end{cases}
+o(a(m)). \tag{9}
$$
This formulation would permit studying the two signs through a single statistic of an ordinary profile. Here are the estimates needed to justify it.

### Removing the border shift

Put $H=\lceil N^{1/2}\rceil$. First replace $(N-16t+b)_+$ in $Y(N)$ by $(N-16t)_+$. For $b<H$ the absolute error summed over marked profiles is bounded by
$$
H N^{o(1)} B((N+H)/8+O(1))=o(B(n/4)).
$$
Indeed $t\le(N+H)/16$, and (2) allows a subpolynomial factor for marking a border. Here and below (3) also holds when the multiplier tends to a positive constant, by monotonicity.

For $b\ge H$, estimate both sums separately. Each marked border corresponds to a stage of the construction at which the length is $b$. Call a profile bad if any step reaching a length $s\ge H$ is constrained. The number of bad profiles at length $t\le N$ is at most
$$
N^{-\frac12\log_2(3/2)+o(1)} B(t).
$$
To see this, count by the number of free steps after the last such constrained step. At the constrained step (4) gives this bound uniformly for $H\le s\le N$, and below $H$ the count is zero. Each further free step preserves this upper bound by the recurrence for $B$. The number of possible depths is $O(\log N)$. Their total contribution to either weighted sum is bounded by
$$
N^{1-\frac12\log_2(3/2)+o(1)} B(2N/15+O(1))=o(B(n/4)),
$$
since $t\le N/15$ and (2) again permits marking. The exponent after division by $B(n/4)$ is $1-\tfrac12\log_2(3/2)+\log_2(8/15)<0$.

For good profiles write $g(s)$ for their count. For $s\ge H$ it equals $\sum_{u<s/2}g(u)$, hence increases weakly there and is $O(B(s))$. At a marked stage $b\ge H$ the weight at fixed final $t$ is nonnegative, nondecreasing in $b$ and at most $N$. If the mark is the final stage $b=t$, summation over $t$ alternates. The weight then decreases in $t$, and summation by parts gives $O(N B(\lfloor N/15\rfloor))$, negligible by (3). Equivalently, every partial alternating sum of the increasing $g(t)$ on this interval is bounded by its final value.

Otherwise fix the next stage $s$ after the mark, and fix all subsequent lengths through $t$. The possible marked lengths are exactly $H\le b<s/2$. Every one of the $g(b)$ profiles extends uniquely along these lengths by free steps. Alternation in $b$ bounds the weighted sum by $O(N B(\lfloor s/2\rfloor))$, at most $N^{1-1/2+o(1)}B(s)$ by (3). Each subsequent free step preserves this bound with $s$ replaced by the new length, even though the weight was evaluated at the final length, since the bound is uniform in that length. Summing over depths and final $t$ gives $N^{1/2+o(1)} B(2N/15+O(1))=o(B(n/4))$. This proves that the shift can be omitted.

### Counting the two outer free steps

In $R(m)$ discard profiles whose final two steps are not both free, including those with only one step. The total error is $o(B(m))$. Indeed the number of such profiles is at most $1+S(m)+\sum_{1\le u<m/2} S(u)$, and (4), (3) and the recurrence bound this by $m^{-\log_2(3/2)+o(1)} B(m)$ before marking. For the remaining profiles write the last two transitions as $t\to u\to m$, both free. The mark at the intermediate length $u$ contributes $\sum_{1\le u<m/2}(-1)^u F(u)=O(B(\lfloor m/2\rfloor))$ by monotonicity. All other proper borders are the borders of the inner profile of length $t$, including $t$. Each such profile occurs with multiplicity
$$
(\lfloor(m-1)/2\rfloor-2t)_+=\tfrac18(N-16t)_++O(1).
$$
The bounded errors have total $O(N^{o(1)} B(N/8+O(1)))$, again using (2). Thus $R(m)=Y(n+13)+o(B(m))$, proving (9).

In particular, for eventual positivity it would suffice to find an absolute $\eta>0$ such that $\eta a(m)\le R(m)\le(1-\eta)a(m)$ for all sufficiently large $m$. Neither that bound nor an explicit threshold for checking the remaining finite interval is established here.

### A uniform size bound

One can bound the size of the new statistic without the extra subpolynomial factor for marking. Set $R(0)=0$ and $\rho=\log_2(3/2)$. Decomposing by the final step gives
$$
R(m)=\sum_{0\le t<m/2}R(t)+\sum_{0\le t<m/2}(-1)^t a(t)+O(m^{-\rho+o(1)}B(m)).
$$
The error counts the constrained final step with any border marked, by (2) and (4). In the alternating sum the $F(t)$ part for $t\ge1$ is $O(B(m/2))$ by monotonicity. The absolute sum of the $S(t)$ terms is at most $m^{o(1)}B(2m/3+O(1))$ by summing (4) and using the recurrence for $B$ (each rounded argument occurs at most twice). The term at zero is just 1. Thus
$$
\frac{|R(m)|}{B(m)}\le \max_{0\le t\le m/2}\frac{|R(t)|}{B(t)}+O(m^{-\rho+o(1)}).
$$
The errors are summable over dyadic scales, giving $|R(m)|=O(B(m))$. In particular (9) gives $|D(n)|=O(a(\lfloor n/4\rfloor))$. This argument controls the magnitude but leaves the sign undetermined.

## 9. Numerical checks and their limits

I used [jiyongparkphysics’s table through 1160 and counting program](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f) to extend the counts through 1300. The overlapping 11 values at lengths 1150 through 1160 agreed, as did the merged table with the [OEIS b-file](https://oeis.org/A005434/b005434.txt) through 654. I got $a(1300)=66\,791\,631\,898$.

* Among $1\le n\le1287$, the smallest $D(n)$ was 4 at $n=3$. The separate 12-block sufficient inequality in the compression note had minimum slack 3. Its 11-block analogue failed at 267, 1107, 1163, 1233 and 1283.
* At $2\le m\le321$, the smallest $R(m)/a(m)$ was $104/1836$ at $m=47$, and the largest was $280/312$ at $m=28$. At $m=1$ the ratio is exactly 1. I used the same counting program with one prescribed border at a time and cross-checked the first 60 signed counts using a Python recurrence.
* The asymptotic expressions can have large errors in this range. For example $R(301)/a(301)$ is about 0.191, while $D(1205)/(3a(301))$ is about 0.553. The numerical checks do not establish the asymptotic estimates or usable error constants.

The verification archive includes the extension, prescribed-border counts, two Lean files, and instructions to reproduce these tests.

