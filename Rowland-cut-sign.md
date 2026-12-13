# The first difference at a cut

Use [the signed formula](Rowland-prepending.md) and [indecomposable templates](Rowland-blocks.md). Use construction order. Write $a(0)=1$, $d(t)=a(t+1)-a(t)$, and
$$\delta(T)=[\neg S(T)]-[Z(T)\lor R(T)]$$
for a nonempty profile $T$ of length $t$. Here $Z$ is a gap equal to the current length before adding it. The event $S$ means that consecutive runs both start at excess one. For $R$ also require the first run in the witnessing pair to be noninitial. Put $\delta(\emptyset)=0$. Then $\sum_{|T|=t}\delta(T)=d(t)$, including $t=0$.

## Losing a choice at the boundary

Append an ordinary gap of excess one to a nonempty $T$. Let $\ell(T)$ be the resulting decrease in $\delta$, and put $\ell(\emptyset)=0$. Only profiles ending in an ordinary run of excess one can have a loss. If that run consists of $v$ gaps after a prefix $U$ of length $s$, then $t+1=(v+1)(s+1)$. For $s>0$ the new pair is noninitial. The new value is $-1$ and the old one is $\delta(U)-\ell(U)$, since repetitions in this noninitial run do not change the flags. For $s=0$ the loss is one both for the singleton and for longer pure unit runs. Therefore
$$
 \alpha(t)=\sum_{|T|=t}\ell(T)
 =\sum_{r\mid t+1,\ r<t+1}\big(a(r)-\alpha(r-1)\big).
$$
In particular
$$a(m)-\alpha(m-1)=\sum_{r\mid m}\mu(r)a(m/r).$$
This is also the number of period sets at length $m$ whose words are primitive, by the divisor comparison at zero remainder in [the earlier inversion notes](https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f). The identity for $\alpha$ does not require that interpretation.

## Signed recurrence

For each indecomposable normalized template with ordinary weights $w_i$ and normalized length $p-1$, assign positive ordinary excesses $u_i$ and give it weight $z^{\sum_i w_i(u_i-1)}$. Let $C_p$ be the sum of all weights, $P_p$ the part with $S$ internal to the template, $Q_p$ the part without $S$ and with $u_1=1$. The formal power series
$$
 L(z)=\sum_{t\ge0}d(t)z^{t+1},\quad A_+(z)=\sum_{t\ge1}a(t)z^t,\quad E(z)=\sum_{t\ge0}\alpha(t)z^{t+1}
$$
obey
$$
 L(z)=\frac{z^2}{1-z}+\sum_{p\ge2}\left(C_p(z)L(z^p)-P_p(z)A_+(z^p)-Q_p(z)E(z^p)\right).
$$

To see this use the last cut, and write $T$ for the prefix up to that cut. When $T$ is nonempty no new zero excess can arise since the subsequent overlaps are at least $|T|$. Any internal pair gives sign $-1$. Otherwise the only loss is across the boundary and only when $u_1=1$. This gives the three contributions. When $T$ is empty, every indecomposable template with more than one gap has $Z$. Indeed either the initial gap repeats, or the second is ordinary. To prevent a cut before that second gap requires a later selection of an overlap strictly smaller than the initial gap, hence zero. Thus in this case the sign is $-[S]$. The single gap has sign one for every positive length and supplies the leading series.

The contribution from $C_2 L(z^2)$ to the coefficient of $z^{n+13}$ after multiplication by $1-z^{12}$ equals
$$a(\lceil n/2\rceil+6)-a(\lceil n/2\rceil).$$
At $p=3,4$ the only templates are pure runs of length two and three. The corresponding terms from $C_p L(z^p)$ are sums of earlier differences at the admissible exponents. The other terms must be included separately.

## Check and obstruction

The [calculation](Rowland-cut-sign.zip) constructs normalized profiles using the no-split period rule and tracks the earliest surviving noninitial cut. A two-state calculation identifies adjacent unit excesses, with a third absorbing state for an existing pair. The recurrence reproduced all first differences through index 71. A separate diagnostic truncated the sum at 48 and used the actual inputs through 2688. Over $1344\le n\le2675$, the truncated difference divided by $D(n)$ ranged from 1.736 to 3.090 approximately. Thus discarding the remainder fails. In particular at the empty initial profile the loss from $P_p$ has no shortening factor for the input degree. The recurrence by itself gives no proof of the required inequality.
