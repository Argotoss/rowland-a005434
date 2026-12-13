# Cumulative estimates for the finite signed recurrence

Informal proof accompanying r7.cpp with broad7.hpp and refunds.hpp. The assumptions are the gap rule and the input enumeration in the eventual positivity draft. No asymptotics are used. The result concerns an auxiliary statistic. A pointwise comparison with the margin is still missing.

Use the notation of defect.md with $T=2000$ and $H=65536$ as numerical cutoffs. With $B(0)=1$, $B(N)=\sum_{2t<N}B(t)$ for $N>0$, set $J_+(t)$ equal to the sum over profiles of $\sum_b(-1)^b$ including both endpoints and $J_-(t)=a(t)-J_+(t)$. Count the endpoint of the empty profile just once. The result of the calculation is

$$
\sum_{2t<N}J_+(t)\ge 1.560 B(N),\qquad
\sum_{2t<N}J_-(t)\ge 3.677 B(N)
\qquad (2000\le N\le131074).
$$

For either sequence $J$ define $U(N)=\sum_{2t<N}J(t)$ and $h(t)=J(t)-U(t)$. At positive lengths $h$ is the sum of incoming increments at run edges. For an ordinary edge of one free gap the increment is $\sigma(-1)^t$ at child length $t$, and for all others it is the entire child statistic $j$. For any fixed parent, the ordinary edges ending above the cutoff start at an odd length and cover every successive length, so their total loss through any threshold is at most one for the plus sign and zero for the minus sign. Use exact $J$ through 2000. Above 2000 use a lower approximation $h_0$ whose prefixes from 2001 never exceed the true prefixes. Then the replacement in
$$
 \sum_{t\le x} J(t)=\sum_{t\le T}J(t)+\sum_{T<t\le x}\big[U(t)+h(t)\big]
$$
lowers every prefix by strong induction on $x>T$. Each prefix through $x$ gives the same lower bound for $U(2x+1)$ and $U(2x+2)$. No termwise lower estimate on $h$ is required.

## Transport of upper counts

Start with every parent at length $t\le T$, keeping only edges crossing $T$. Then extend at every run boundary through $H$. For a fixed gap count and recent history, the light table majorizes the number of profiles with length at most $x$ and statistic at most $y$, simultaneously for every $x,y$. The majorant consists of atoms on grid points and constant densities in the intervals between them. The length grid begins at $T$ and ends at $H+1$. The last endpoint is never needed as a parent. For any one birth slot a map $(t,j)\mapsto(L(t),I(j))$ with both functions nondecreasing preserves this order by taking inverse images of rectangles. Additional downward shifts of outputs are harmless. Negative parts are sums of lower-threshold indicators since $j$ is integral. Positive credits are handled separately.

On each edge insert $v$ equal gaps $p$ so $u=t+vp$. Write $z=\sigma(-1)^t$ and $\delta=(1-\sigma)/2$. For even $p$ the statistic increases by $vz$, for odd $p$ it decreases by $(v\bmod 2)z$. At the seed rows we use this exactly. At later free rows use $j\pm1$ for $v=1$ and the two lower values $j-v,j-(v\bmod 2)$ for $v\ge2$. The latter correspond to the two parity classes. At later strict rows use $j-v$ for bad signs $s=\sigma(-1)^{t-p}=-1$ and $j+(v\bmod 2)$ otherwise. The bad quota is
$$
 B_0=\frac{m+1+\delta-j}{2}-[z<0],
$$
since the whole border is unavailable. Omit the subtracted indicator outside the seed. Sort bad signs into the earliest slots up to this quota. At any length threshold admitting a prefix of $r$ lower slots there can be at most $\min(r,B_0)$ actual bad choices. Thus every joint lower rectangle is majorized by this operation. For fixed slot the resulting statistic is nondecreasing in $j$, including at the switch to a good sign. The sign of $t$ in the exact seed transitions is treated pointwise.

For free rows put $g=(v+1)t$ and $a=\max(T,g)$. For seed parents each parity class has at most $(X-a)_+/(2v)$ births plus one initial atom, reduced to half an atom for $v=1$ because $a$ is even then. The direct negative charge starts at $a+1$. In transport move the atom to the left grid point and replace the ramp by its chord, implemented by distributing its slope at the two surrounding grid points. For nonseed uniform parents the parity counts at integer $X$ for $v=1$ are at most $(X+1-2t)_+/2$, a convex decreasing function of $t$. For $v\ge2$ they are at most
$$
 (X-g)_+/(2v)+\tfrac12 [X\ge g+v].
$$
The convex part integrates above by the trapezoid rule, and the extra half is covered by the left endpoint's share of the unit atom. For $v=1$ the coded ramp and atom dominate the convex bound at integer endpoints. Integer thresholds suffice because the true support is integral and the majorants are nondecreasing. These integrations apply separately to each lower prefix of the input statistic. Direct losses and strict births instead move the entire cell to its left endpoint.

## Strict slots and history

With $q$ known leading repeats (at least one), there are at most $k=m-q$ slots, starting at cut $q+1$. A single known strict beginning omits a further slot. Use the full list length for the chord before dropping the final slot. A strict choice has suffix $b<h$ for the leading gap $h$, so $b/t\le 1/(q+1)$. By convexity of the decreasing suffix list, after a known bound at cut $i$ multiply it by $(m-i-r)/(m-i)$ after $r$ further cuts. This remains an upper bound when $m$ is an upper cap. The code groups the last list into seven equal fractions, rounded up at the boundaries, using the left fractional endpoint for the bound. If $b$ must also be at most $c=\lfloor(g-T-1)/v\rfloor$ at crossing, the suffix in zero-based slot $l$ is bounded by $c(k-l)/k$ by the chord starting at the first qualifying cut. This is safe even if earlier slots do not qualify. At other lengths use $c=t$. Round suffix bounds up and take the later of $T+1$ and $g-vb$ for a lower length. At nonseed lengths the exact fractional upper bounds have fixed coefficients in $[0,1]$ times $t$, so the lower lengths are nondecreasing on the integers. Any numerical enlargement of the suffix upper bounds can be applied afterward.

Codes 1 through 5 mean consecutive free singles. Each deleted free single leaves at most half the length. Code 0 forgets history. Code 6 knows at least two leading equal gaps. Codes 7 to 9 indicate a strict single after one to three free singles, and 10 and 11 a free single after a strict single after at least one or two free singles. Deleting a complete strict run leaves at most two thirds the length. Codes 12 to 14 know at least 5, 16 or 128 leading equal gaps. Code 15 is a single run from the empty root, with no possible next strict increase. At large gap counts the other codes record a score $s=d-16$ capped at 18 for recent runs of multiplicity at most three. A free run adds three units and a strict run two. Removing $i$ gaps consumes at least $\lfloor i/3\rfloor$ complete recent runs or all the scored runs. The suffix fraction is at most $(2/3)^{\min(s/2,\lfloor i/3\rfloor)}$, using $1/2\le(2/3)^{3/2}$. Replace a remaining square root by $5/6$ above.

## Large classes and credits

The light transport starts at $m\le36$ with $v\le8$ and continues while $m\le48$ and $v\le8$. All other branches enter the broad table. Store upper cumulative counts and cumulative sums of $(-j)_+$, rounding the gap count up. Transfer from the light table by summing threshold counts. An edge increases the second channel by at most $v$ times the first. All subsequent operations preserve these two cumulative inequalities separately. In a combined free row the upper ramp has slope $1/v$ without an atom when $g\ge T$. When $g<T$ use an extra unit atom for $v>1$ since the first gap beyond the cutoff need not be a full stride away. For $v=1$ the ordinary charge is still treated separately. For $v\ge9$ from the empty parent enumerate the first runs exactly. Starting the ramp at 2000 even for arbitrarily large $v$ from this parent proved much too wasteful. For long seeds with $t>400$ and $v\ge9$ the code groups nearby lengths at their left endpoint. The strict choices already all cross, and $c\ge t/2$. For the cap chord one may use $t/2$ instead of $c$ to justify monotonicity before enlarging the suffix bound.

For seed free rows at $v=2,\ldots,8$ from light parents, each parity class contains at least $(X-a-2v)_+/(2v)$ births through $X$. For strict light seed rows starting from a known free single, all $m-1$ slots exist. Count the slots guaranteed to cross using the individual suffix bounds. Among these take as many bad signs as the quota permits for the lower positive-part sum and delay all credits to $g$.

One extra positive credit in refunds.hpp follows actual paths of ordinary steps after the cutoff from the light seeds. For each sign string the paths are counted by the ordinary recurrence restricted to the required parities above $T$. For the resulting parent with $m$ gaps and statistic $j$, let $z,z_0$ be the signs of its length and its predecessor. The $m-1$ strict choices have sign sum $j-\delta-z-z_0$. Thus the positive parts for strict singles sum to $mj-\delta-z-z_0$ when $j>0$, to $(m-1-\delta-z-z_0)/2$ when $j=0$, and to zero otherwise. Delay them to twice the current length. These paths are disjoint from the seed credits. Ignoring all other positive contributions is allowed.

## Arithmetic and reproduction

Use the verified inputs generated by the eventual positivity archive. Run the separate commands in run.sh with that extracted root as argument. The grid itself is arbitrary. Compile with strict floating point and contraction off. Upper counts, slope splits (both fractions computed directly), and loss sums round upward. The seed credit terms accumulate as negatives. The ordinary path credit uses downward rounding, starting from exact integer bucket counts and gap sums at each seed length. These are below $2^{53}$ by the length totals and $m\le36$. The recurrence for $B$ and its prefixes rounds upward. The final signed recurrence rounds downward. A positive computed lower numerator divided by an upper denominator therefore gives a lower bound. The two signs are processed sequentially. The arithmetic and the combinatorial interpretation require independent review. This is a computer-assisted estimate for the stated auxiliary sums, without a Lean certificate.
