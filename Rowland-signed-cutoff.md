# Signed border sums with a sloping cutoff

Let $a(t)$ count distinct period sets at length $t$, and use the gap rule and growth estimates in the adjacent-margin note. For integer $N\ge0$, fixed $j\ge 2$ and $X=\lfloor N/j\rfloor$, put
$$
 E_j(N)=\sum_{t,P}\sum_{b\in B_P}(-1)^b [N<jt\le N+b].
$$
Here $P$ runs over profiles of length $t$ and $B_P$ includes both 0 and $t$. This working argument gives
$$
 |E_j(N)|\le X^{o(1)} B(N/(j-1)).
$$
In particular at $j=8$ this is $X^{o(1)}B(8X/7)$, an error of order at most $X^{-0.807+o(1)}B(2X)$. The exponent comes from the possible whole border. This result addresses one component of the local formula for Rowland’s conjecture. The argument is informal, and no practical threshold follows.

## Preliminaries

Write $Tg(t)=\sum_{2r<t}g(r)$, $B(0)=1$, $B(t)=TB(t)$ for $t\ge1$. We use $B(ct)/B(t)=t^{\log_2 c+o(1)}$ for fixed $c>0$, with real arguments rounded down. Also $B(t+o(t))\le t^{o(1)}B(t)$ by monotonicity and comparison to every fixed factor greater than 1. We assume $a=O(B)$, $S(t)\le t^{o(1)}B(2t/3)$ for profiles ending with a constrained step, and the long-profile estimate (2) in the adjacent-margin note. The latter allows any bounded number of extra marks at subpolynomial cost, by first dropping profiles with more than $t^\epsilon$ gaps and then letting $\epsilon$ decrease to zero. This applies when the unmarked bound is at least $B(ct)$ for some fixed $c>0$.

We also use the estimate $t^{o(1)}B(t/2)$ for profiles with newest free increment of weight $x\ge3$. Indeed from a length $r$ before that step the resulting length is at least $(x+1)r+x$. If there are fewer than five strict increases after the free step, choose their indices and the intervening run multiplicities at subpolynomial cost and solve uniquely for the increment. Sum over $r\le t/4$. Otherwise remove five strict runs, leaving length at most $(2/3)^5t$, and sum over those lengths. This works since $2(2/3)^5<1/2$. Weight 2 consists precisely of
$$
 s=4r+2u-q
$$
with $q$ any border of a profile of length $r$, free increment $u\ge1$ and new borders $2r+u,s$. These facts also follow from the palindrome correspondence.

We need an elementary transport inequality. For $1/2\le c<1$ put $f_c(t)=\lfloor ct\rfloor-3$ and $V_c(t)=B(f_c(t))$ when $f_c(t)\ge0$, zero otherwise. Then $TV_c\le c^{-1}V_c$. For each contributing $r$ use the disjoint real interval $[cr-3,c(r+1)-3)$. Throughout it $B(\lfloor y\rfloor)\ge V_c(r)$. Its upper endpoint is at most $c(t+1)/2-3\le f_c(t)/2$. Integration therefore gives at most $TB(f_c(t))$ for the sum of the integrals, since the nonnegative integer parts used satisfy $2\lfloor y\rfloor<f_c(t)$. This proves the inequality, including empty sums. We absorb the fixed shift in $V_c$ at subpolynomial cost above a fixed positive threshold. Bounded starting lengths can be handled directly.

## Cancellation before a second constrained step

Put $\alpha=0.72$ and $\rho=\log_2(3/2)$. We first give a uniform estimate on marked profiles of length $r\le Y$. Choose a signed mark $d\ge r^\alpha$, positive, and optionally another border $q$, possibly equal to $d$. Suppose that, when varying just the marked length $d$ and holding the other stages of the construction fixed, the restrictions cut out a bounded number of integer intervals. If $d$ equals $q$ or $r$, those quantities vary with it. Separate these index coincidences before summing. The total signed sum with sign $(-1)^d$ costs at most
$$
 Y^{-\alpha\rho+o(1)} B(2Y).
$$
Here and below costs bound absolute values of sums, with cancellation taken only inside each specified family.

To check this, put $H=(Y/2)^\alpha$ and first discard $r\le Y/2$ at cost $Y^{o(1)}B(Y+O(1))$. For the rest $d\ge H$. If the step producing $d$ or any later step through $r$ is constrained, the last such step has length $l\ge H$. The count of profiles ending there with a constrained step is at most $Y^{o(1)}H^{-\rho}B(l)$. Subsequent free steps preserve the bound by $TB\le B$ and there are at most logarithmically many choices of depth. Marks cost only a subpolynomial factor. Otherwise the step at $d$ and all subsequent steps through $r$ are free. Fix the profile just before $d$ and all subsequent lengths. The sum over $d$ is bounded by the number of intervals by alternation. If the next length is $w$ then there are $O(B(w/2+O(1)))$ earlier profiles, since their length is less than $w/4$. This is $Y^{-\alpha+o(1)}B(w)$ up to a constant since $w>2H$. Further free steps again preserve the bound. If $d=r$, the earlier profiles instead cost $O(B(Y+O(1)))$ directly. When the second mark is present, in the free case it is either among the earlier borders, among the fixed later lengths, or equal to $d$. The same moment bound or the logarithmic number of later lengths covers these choices.

## A uniform constrained sum

For $s\le Y$ ending constrained, mark $b\ge s^\alpha$. Impose the shell condition either at $t=s$ or at a fixed later $t$ independent of $s$ (with $s$ bounded above as required). The sum with sign $(-1)^b$ is bounded by $Y^{o(1)} B(Y)$, uniformly in the shell parameters.

For $x\ge3$ sum the absolute bound $s^{o(1)}B(s/2)$ over $s\le Y$. For $x=2$ use $s=4r+2u-q$ and consider the three possible locations.

* For the new free border $b=2r+u$, fix the older profile and $q$. The conditions in $u$ are a bounded number of intervals, so alternation costs a constant. Summing over $r\le Y/3$ suffices.
* For an old border $b\le r$, fix $u$. Apply the preceding estimate at length bound $Y/3$ with $d=b$ and second mark $q$. Indeed $b\ge s^\alpha\ge r^\alpha$. The total over $u$ costs at most $Y^{1-\alpha\rho+o(1)}B(2Y/3)\le Y^{o(1)}B(Y)$ since $(1+\alpha)\rho>1$.
* For $b=s$ the sign equals $(-1)^q$. At $q\ge r^\alpha$, $q>0$, use the same estimate with $d=q$. At $q<r^\alpha$ or $q=0$, one has $4r\le Y+Y^\alpha$. Summing first over $r$ and then over the $O(Y)$ values of $u$ costs at most $Y^{1+o(1)}B(Y/2+o(Y))\le Y^{o(1)}B(Y)$.

All interval assertions above follow by substituting the variable length. The other lengths and marks are constant or affine. The only nonlinear comparisons involve an affine function versus a nonnegative affine function to the power $18/25$, so a bounded number of intervals suffices. Varying a free length between its two neighbors preserves the earlier profile and all later free steps.

## Transfer to the final length

First handle marks produced by a free step and followed solely by free steps. For a whole border the count of such profiles is $Ta(t)$, a nondecreasing function. Its alternating sum over the allowed interval costs $O(B(N/(j-1)))$. Otherwise let $v$ be the length immediately after the mark. Fix $v$ and every later length, including $t$. The permitted marked lengths form an interval below $v/2$ and their counts $Ta(b)$ are nondecreasing. Their alternating sum costs $O(B(v/2+O(1)))$.

In all other contributing profiles let $s$ be the length at the last constrained step. The mark is at or before $s$. If $b\ge s^\alpha$ and $s=t$, use the uniform constrained sum at $Y=N/(j-1)$. If $s<t$ let $v$ be the first free length after $s$. Fix $v$ and every later length. Apply the same bound at $Y=(v-1)/2$, costing $v^{o(1)} B(v/2)$. In both uses of $v$, the marked length is less than $v/2$.

Let $h\ge0$ denote the number of free steps after $v$. At fixed $t$ the contribution is bounded by $X^{o(1)}2^h V_{1/2}(t)$ by transport. Bounded $v$ force $t-X=O(1)$ and can be counted directly by at most a constant times $B(t)$ at each such $t$, using free chains. Otherwise $b<v/2\le t/2^{h+1}$, so at most $O(X/2^h)$ lengths occur, all at most $N/(j-1/2)$. This costs $X^{1+o(1)}B(N/(2j-1))\le X^{o(1)}B(N/(j-1))$ after summing over $h$.

## Smaller marks at the last constrained step

Let $h$ count all free steps after $s$. First take $b\le s^\rho$. At fixed $t$ the absolute cost is at most $X^{o(1)}(3/2)^h V_{2/3}(t)$ by transport, treating bounded $s$ separately. Since $s\le t/2^h$ and $t\le 2(X+1)$ there are $O((X/2^h)^\rho)$ possible lengths, all $X+o(X)$. As $2^\rho=3/2$, the total cost is at most $X^{\rho+o(1)}B(2X/3)=X^{o(1)}B(X)$.

For $s^\rho<b<s^\alpha$, take $c=2^{-\alpha}$. We claim that at fixed $s$ and fixed final $t$, summing over profiles at $s$ with the shell condition costs at most $s^{o(1)}B(cs)$. Weight $x\ge3$ already costs at most $s^{o(1)}B(s/2)$. At $x=2$ separate the following cases.

* If the profile at $r$ ends constrained, sum $S(r)$ with extra marks over $r\le s/3$, solving for $u$ uniquely. This costs $s^{o(1)} B(4s/9+O(1))$. For this estimate use monotonicity of $B$ and at most two inverse images of $\lfloor2r/3\rfloor$.
* Otherwise for $q<r$, necessarily $q\le r/2$, hence $r\le2s/7$. Summing over these profiles gives $s^{o(1)} B(4s/7+O(1))$. Both bounds suffice since $4/7<c$.
* At $q=r$ the new free border is $(s+r)/2$, too large to be in this family for large $s$. The mark $b=r$ would give $r<s^\alpha$, a negligible range by the fixed-scale estimate. For a proper mark $b<r$ the only further condition on $r$ from $s=3r+2u$ is a size and parity restriction. At each fixed eligible $r$ use the cancellation argument above for $b>s^\rho$. A constrained step at or after $b$ through $r$ gives a saving $s^{-\rho^2+o(1)}$ on $B(r)$ by taking the last one and transporting. Otherwise fix the next free length $w$ after $b$ and later lengths through $r$. The interval sum over $b$ costs $O(B(w/2+O(1)))\le s^{-\rho+o(1)}B(w)$, which transports to $r$. These bounds apply to all profiles at the eligible $r$, including those ending freely as required, by retaining only free endings when counting paths. Summing over $r\le s/3$ costs $s^{-\rho^2+o(1)}B(2s/3+O(1))$, sufficient since $\rho+\rho^2>\alpha$.

The shell restriction here is imposed before taking the signed sum, with both $s$ and $t$ fixed. The $h$ subsequent free steps do not depend on the earlier choices. Transport the resulting bound by $T^h V_c\le2^{\alpha h}V_c$. The width is $O((X/2^h)^\alpha)$ as before, giving $X^{\alpha+o(1)}B(cX)=X^{o(1)}B(X)$ in total. This proves the claimed bound.

## Checking the use in the local formula

The two-weight family $(2,4)$ has latest free increments $u,v$ in chronological order and lengths $8t+4u+2v-b$. After applying the differences, its multiplier apart from $z^{8t-b}$ is
$$
 \frac{z^6(1-z)(1-z^{12})}{(1-z^4)(1-z^2)}
 =\frac{z^6(1+z^4+z^8)}{1+z}.
$$
At degree $n+13$ this gives
$$
 (-1)^{n+1}\sum_{i=0}^2\left(\sum_{8t\le n+7-4i} J(t)+E_8(n+7-4i)\right),
 \qquad J(t)=\sum_{P,b\in B_P}(-1)^b.
$$
The three shifted errors together are bounded in magnitude by $n^{o(1)}B(n/7)$ by the preceding argument. This bound does not apply to the sum of absolute contributions from the separate individual borders.
