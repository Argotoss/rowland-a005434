# Primitive phases and a failure of local signed positivity

Write $b_h(r)$ for the number of period sets at length $2h+r$ with least positive period $h$, $0\le r<h$. These are the [primitive phases](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f) used in the short-period analysis. Write $B_h(v)=\sum_{r<h}b_h(r)v^r$ and $A(v)=\sum_{n\ge0}a(n)v^n$. Count borders including both endpoints and use a single zero at the empty profile. A bivariate form of the divisor identity is
$$
 \sum_{t,P}\sum_{b\in P}u^{t-b}v^b
 =A(v)+\sum_{h\ge1}\frac{u^h B_h(v)}{(1-u^h)(1-v^h)} .
$$

Indeed for $p=t-b>0$ the profile has period $p$. Repeat the first block of length $p$ and let $h\mid p$ be its least cyclic period. This is the least divisor of $p$ occurring as a period in the profile. For a fixed $h$ the short borders below $h$ are exactly those of the primitive phase at $t\bmod h$, and every border of length at least $h$ corresponds to a multiple of $h$ as shift. The latter follows since the comparison spans an entire primitive block. This holds even at lengths from $h$ to $2h-1$, where the least linear period can be smaller than $h$. Both sets of short borders occur by truncation or continuation of the same periodic word. Thus the count in this class is exactly $b_h(t\bmod h)$. Write $p=jh$ and $b=kh+r$ with $j\ge1,k\ge0,0\le r<h$ and sum. In particular $u=z^a,v=z^{a-d}$ gives the [one-mark projection](Rowland-projection.md) for $a>d$.

## Signed growth for a forced period

Let $J(P)=\sum_{b\in P}(-1)^b$. Fix $m\ge1$. Include all profiles at lengths below $m$, and thereafter require period $m$. Let $S_m(H)$ sum $J$ over these profiles at lengths strictly below $H$. Then
$$
 S_m(H)=\frac{H^2}{2}\sum_{h\mid m,\ 2\mid h}\frac{B_h(-1)}{h^2}+O_m(H).
$$
For each $h\mid m$ and $t=kh+r\ge m$, the borders from $h$ upward are precisely $r+h,\ldots,r+kh$ with step $h$. Those below $h$ contribute a bounded amount per profile. For odd $h$ the displayed progression contributes at most one in absolute value. For even $h$ it contributes $k(-1)^r$. Sum over $k$ first. There are only $m$ phases in total for each full period-$m$ cycle of lengths in each divisor class, and all lower-end exceptions have bounded size for fixed $m$.

For $m=4$, one obtains $B_2(-1)=0$ and $B_4(v)=2+2v+2v^2+3v^3$, giving $S_4(H)=-H^2/32+O(H)$. Thus this comparison has a genuine negative quadratic term. In particular no uniform lower bound by a fixed multiple of the number of profiles holds, since their number is only linear in $H$.

## Consequence for prepending

Fix $H>4$ and use the suffix $(H,H+4)$ in construction order. Among prefixes of length $t<H$, the first added gap $H$ is ordinary, and the next is ordinary when $t<4$. At $t\ge4$ it must select the gap $H$ preceded by an ending segment of length four. This is precisely the forced period condition, since $H$ does not divide $H+4$. Thus these are exactly the allowed prefixes through total length $3H+3$. The two extra marks change each signed sum by at most two, preserving the negative leading term. This excludes an approach to the main sign via positivity separately at each fixed suffix.

At $H=68$ there are 279 prefixes with signed total $-5$, and their endpoint signs sum to $-17$. Including both later marks gives $-39$. The [check](Rowland-phases.zip) compares legality in both directions for all 100492 potential prefixes at these lengths. It also checks the bivariate formula at three pairs of integer weights through length 333 and the forced-period counts through 666 at periods through 333 using the earlier marked data. An initial diagnostic incorrectly omitted even repetitions at even divisors when evaluating the alternating sum. The retained checks use phase counts before evaluation, which avoids that mistake.
