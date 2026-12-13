# Estimate starting at 737280

Continue the [preceding calculation](Rowland-3quarters.md) on $45\cdot2^{14}\le n<48\cdot2^{14}$. This is an informal computer-assisted comparison. It inherits the prior dependencies on numerical work and the mathematical reductions.

The same high comparison gives a plus lower bound 4.271 on cells 51 through 63. Keep 4.929 for minus. The odd interior at divisor twelve uses arguments 61439 through 65535. Directly in the earlier signed table the ratio exceeds 4.350 and the comparison of the two $C$ values exceeds .00505, so retain the previous smaller credit. For the joint comparison at five use the previous general upper count 17 on residue two and credit 12.43 at residue four. Indeed the count ratio 12.46 through 65536 on its last half extends by ordinary inheritance, and $12.46C(t-10)\ge12.43C(t)$ from 73000 through 79000. Thus use 17.94 jointly.

## Removing repeated charges

A word obtained by repeatedly replacing $w$ by $waw$ is admissible also with coincident symbols. Its named letters can be recovered from their positions. At weight 16 the unrestricted group with frequencies $8,4,2,1$ includes all fifteen equality patterns. Subtract one canonical class for each of the fourteen nontrivial patterns before applying the other estimates. Binary uniqueness distinguishes the frequency lists. Other classes with the same frequencies are retained.

At newest weight eight and preceding weight $h=2,3,4,8$, for $y=16h$ all newer letters select old marks. The older words are respectively $a,aa,aba,abacaba$ with arbitrary coincidences. Each of these four cases has just one unrestricted product including the corresponding newer frequencies $4,2,1$. Use the special medium calculations already included at 32 and 64, and the general estimate on the full product at 48 and 128. For $h=2,y=24$ the class with frequencies 12 and 3 is included by coalescing the two old newer slots in the medium term with frequencies $12,2,1$. Keep the other classes.

The negative degrees for $(2,3)$ are 1 and 7 at argument $n+8-6s$. Hence at even $n$ its cost is zero. At odd $n$ charge it only if $n\equiv2\pmod3$, when the $(3,6)$ kernel uses translate zero, with adverse bound 5.95 before the factor two. In the other branch keep 22.45 and no $(2,3)$ charge. Retain the $(3,4)$ kernel in both branches.

## Pure powers in the large tail

At each $x=64,128,256$ use the unrestricted assignments at $x/2,\ldots,2,1$ in place of the unique class with $\log_2 x$ symbols. Allow all the previous upper estimates on classes with fewer symbols even when the new calculation already covers them. Use the [unit census](Rowland-unit.md) at a constrained ancestor of length $t$, followed by $k$ ordinary steps ending at $s$. Include the empty ancestor. With $M$ total marks, $d$ initial units when at least eight and zero otherwise, put $O=M-d$, $L=M+k$, $U=O+k$. The first three slots cost at most
$$2L^2+UL+U^2+U^3.$$
Indeed first try the slot of weight one in the interval $[0,d]$. Telescope against $1-z$, leaving at most two adverse endpoints. Otherwise try four and then two in this interval, using $1-z^{12}$. With the weight-one choice fixed, parity selects a single adverse orientation. The possible three or six consecutive endpoints have at most one member of a given class modulo $x/4$ or $x/2$. When all three are outside there are at most $U^3$ assignments. Each adverse assignment has at most one contributing shift since $x$ does not divide eleven. In the length constraint allow all three marks to be $s$.

For $k=0$ replace each remaining weight $w$ by a whole-mark atom and a chord of mass $M$ on the right endpoints $it/24$ for $1\le i\le24$. The inequality is $(2x-7)t-\sum w b_w\le N$. An early diagnostic used the wrong chord direction. Static review found it and the integer calculation uses the corrected endpoints.

At positive depth classify each remaining slot as old, newest, or one of the $k-1$ earlier ordinary endpoints. The corresponding bounds are $t,s,s/2$. Write $y$ for the sum of old frequencies and $h$ for $2x-7$ minus the newest frequencies and half the earlier ordinary frequencies. With $j$ old slots take their multiplicity $M^j$. A necessary condition is $hs-yt\le N$, so bound the increments by
$$\frac{(N-(2^kh-y)t)_+^k}{k!\,h^k\,2^{k(k-1)/2}}.$$
No depth above 16 can occur here. All mixed moments $O^iM^j$ with $i\le3$, $j\le8$ are available by extending the prior unit grid costs with products of the same nonnegative upper channels. The original columns agree bit for bit. Round each upper prefix upward before applying decreasing charges. The remainder of exact.py uses integers. In the first cell these three terms now cost less than .025 in total.

## Two period-seven terms

For $(x,y)=(2,7),(4,7)$ let $q=4,2$ respectively. In $14s\le n-10$ the kernel is the following pattern evaluated at $n+qb$ modulo seven, where $b$ is the selected mark,
$$
 (0,-1,1,0,0,0,0),\qquad (-1,0,1,-1,0,1,0).
$$
All nonzero strides have interval discrepancy at most two. Apply the same [marked estimates](Rowland-marked-moments.md) as at five with each of these seven translations separately. The upper adverse ratios through 80000 are below 21.3 and 21.1. On the complementary strip use the [one-mark width estimate](Rowland-22.md) with divisor 14 and $q=4,2$ instead of divisor 12. Reserve three terminal slots, since the width in slots is at most $(qb+37)/14$. At ordinary marks the slopes $q$ and $14-q$ are nonzero modulo seven. The interval bound 12 allows the two units of discrepancy and the initial exceptions of degree below 13. The costs of the strips are below .04568 and .01241.

The [snapshot](Rowland-45.zip) includes the scripts and reports used by cert.py. A diagnostic read a shadowed name for the interior table. The corrected calculation reloads the table and asserts the exact comparison. Independent reviews covered the new groupings, power terms and periodic costs. The resulting upper sums are below 12.762 and 14.715 against 12.813 and 14.787. This does not certify the earlier floating-point transport.
