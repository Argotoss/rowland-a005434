# The first strict increase changes the leading sign

Use the notation of [the restricted computation](Rowland-one-strict.md) and [ordinary runs](Rowland-ordinary-runs.md). Write $G$ for the cumulative sum of $g$, and $S(X)$ for the sum of all signed mark counts on ordinary-run profiles through $X$, including both endpoints. Let $D$ take the coefficient of degree $N$ after multiplication by $(1-z)(1-z^{12})$. The following argument gives eventual strict positivity on this smaller class, with no explicit cutoff.
$$
 D(f+g)(N)=
 \begin{cases}
 3S(N/8)+o(F(N/8)) & N\text{ even},\\
 3(F+G-S)(N/8)+o(F(N/4))&N\text{ odd}.
 \end{cases}
$$
This does not establish a sign after two or more strict increases are admitted.

## Growth and ordinary inheritance

Let $T_mH(X)=\sum_{u\ge1}H((X-mu)/(m+1))$, extending counts by zero for negative arguments. Put $T=\sum_m T_m$, so $F=1+TF$. In the integral comparison of the ordinary-run note, each fixed $m>1$ has integral negligible relative to the first by scale separation at infinity and truncation of the bounded initial interval. The first differs from its integral by at most $F(X/2)$ and the tail is negligible. Hence $F(X)\sim\int_0^X F(t/2)dt$. For $\lambda>1$ and $0<\delta<\log_2\lambda$, induct on successive doublings to get $F(\lambda X-1)\ge cX^\delta F(X)$ for $X\ge1$. The first run alone gives at least $\lambda\int_{2/\lambda}^X F(\lambda t/2-1)dt$. Apply induction for $t\ge2$. The ratio of the resulting lower bound to the target tends to $\lambda 2^{-\delta}>1$, since the integral concentrates at its upper end by scale separation. Choose $c$ small on a bounded initial interval.

Thus $X^j F(X/A)=o(F(X/B))$ if $A>2^jB$. If $H=TH+O(X^{-\delta}F(X))$, then $H=O(F)$, since after division by $F$ the child weights sum to at most one, the arguments at least halve and the normalized errors sum geometrically on every path. With zero data and errors below $L$, the bound gains a factor $O(L^{-\delta})$. The unsigned mark count is $O((1+\log X)F(X))$ by this same path comparison with bounded normalized errors, since $1+\sum mT_mF=O(F)$ by truncation. Here and below a fixed number of polynomially many choices with remaining argument $O(X/C)$ is negligible by taking the fixed truncation $C$ sufficiently large.

## The sign on ordinary profiles

Let $R(X)=\sum_{n\le X}(-1)^nf(n)$. A run of $m$ copies of $r+u$ after a profile at $r$ adds marks with signs $(-1)^u$ at odd ranks and $(-1)^r$ at even ranks. Write $S=1+TS+H$ where $H$ counts these signed new marks. For integer $X\ge600$, $Z=F(X/2)$, one has
$$
\begin{aligned}
\sum_{m\ \mathrm{odd}} F((X-m)/(m+1))&\le1.23Z,\\
\sum_{m\ \mathrm{even}} T_m[F(\cdot/2)](X)&\le .47Z,\\
\sum_m\lceil m/2\rceil F((X-m)/(m+1))&\le2.45Z,\\
\sum_m\lfloor m/2\rfloor T_m[F(\cdot/2)](X)&\le1.34Z.
\end{aligned}
$$
The first two imply $|R|\le3Z$ by induction, summing over $u$ first at odd $m$, using $R$ at even $m$ and including the empty profile. The last two then give $|H|\le6.5Z$. In particular $S=O(F)$.

For details, $F(n)/n^3$ increases from 30. Check through 600. For the inductive step set $z=\lfloor(n-1)/2\rfloor$. For $k\le z$ use $F(k)\le10+(k/z)^3F(z)$, checking $k<30$ against $z=30$. The upper integral then gives
$$
F(n)\le1+10n(1+\log n)+\frac{nF(z)}4(n/(2z))^3
\sum_{m\ge1}(2/(m+1))^3/m.
$$
The series is below 1.225. Therefore $3F(n)\le nF(z)\le nf(n)$, which implies monotonicity.

The series with the same cubic weight and multipliers $[m\text{ odd}],[m\text{ even}],\lceil m/2\rceil,\lfloor m/2\rfloor$ are below $1.203,.415,2.373,1.171$. For the first and third inequalities above apply the cubic bound at $z=\lfloor X/2\rfloor$ with factor $(X/(2z))^3$. For the others put $z=\lfloor(X-mu)/4\rfloor$. For $m\ge2$ and $k<2(z+1)/(m+1)$ use $F(k)\le10+1.11(2/(m+1))^3F(z)$ since $(31/30)^3<1.11$ and the smaller cases are checked through $m=60$, after which only zero is possible for $z<30$. The $F(z)$ sum for each fixed $m$ is bounded by $Z$, using the distinct indices $\lfloor mu/2\rfloor$ in $T_1 F(X/2)$. The additive errors are at most $10X(1+\log X)$ and $10X^2$ respectively for unweighted and weighted sums. Use $F(300)=151116310$ and cubic monotonicity. The [finite checks](Rowland-one-asymptotic.zip) use rational arithmetic and integral upper tails after 10000 terms.

Pairing $u=2v-1,2v$ gives $T[F(\cdot/2)](X)\ge2F(X/2)-2$. Thus induction gives
$$S(X)\ge F(X)/10+7F(X/2)-2000.$$
The margin above 600 is at least $.5Z-2000X(1+\log X)-14>0$. Through 600 the maximum of $F(X)+70F(X/2)-10S(X)$ is 17715 and the maximum ratio $|R|/Z$ is below 1.267.

## Moving the cutoff

For $0\le\alpha\le1/8$, replace the cutoff on profiles $P$ at a mark $s$ by $|P|-\alpha s\le X$. The resulting signed sum is $S(X)+o(F(X))$ uniformly. Restrict the difference to $s\ge L$. The inherited terms have child parameter $\alpha/(m+1)$. The new terms vanish for $X<7L/8$. For fixed $m$ and odd rank the allowed increments form an interval, so alternation gives a bound $O(F(4X/7))$. At even rank and fixed increment the allowed previous lengths form an interval. Apply the estimate on $R$ to get $O(XF(4X/21))$ since $m\ge2$. Truncation of large $m$ works as above. These estimates give a power saving, so the path comparison gives $O(L^{-\delta}F(X))$. Marks below $L$ contribute at most $O_L(F(X/2+O_L(1)))$ in the fixed-width strip. Send $X$ and then $L$ to infinity.

## The terminal strict run

Let $p$ count profiles whose single strict increase starts the last run. Use the formula for $p$ in the restricted computation, with $s=t-a$, $d=v(w+1)$ and $A=d+w+1$. The length is $At-ws+du$. Write $t=r+mq$ with $q>r$ the final ordinary gap in the prefix at $t$. Either $s$ is inherited from $r$ or $s=r+jq$ with $1\le j<m$.

For $d=2,m=1$ the length becomes $8r-s+4(q-r)+2u$. Differencing by twelve retains $1\le u\le6$. For $N+s$ even this gives three choices away from the boundary and none when odd. Subtracting the neighboring coefficient and moving the cutoff gives $3(-1)^N S(N/8)+o(F(N/8))$. To bound the strip $|8r-s-N|=O(1)$, split the profile at $r$ one run further. The remaining prefix has length at most $N/14+O(1)$, and fixing that run's multiplicity and mark fixes its gap up to boundedly many choices. Use the unsigned mark bound and truncate large multiplicities.

For other $d\mid12$ there are boundedly many $u$ and the remaining mark and $u$ fix $q$. The denominators bounding $r$ by $N$ divided by them are $A(m+1)-w$ for inherited marks and $(d+1)(m+1)+w$ otherwise. Both are at least ten in the cases used. For $d\nmid12$ allow another factor $O(N)$ for $q$. The denominators exceed sixteen except for $d=5,w=4,m=1$. Here proper $s<r$ with final multiplicity one at $r$ gives $s\le r/2$, hence denominator eighteen. With multiplicity at least two at $r$, split that run, gaining denominator at least 48 at cost $O(N)$ more. At $s=r$ the equation is $N=16r+10(q-r)+5u$. Its count for $r\equiv N\pmod5$ is $(N-16r)_+/10+O(1)$. Partial summation and the ordinary discrepancy bound give error $O(NF(N/32)+F(N/16))$ in replacing the residue sum by its mean. A bounded shift changes the mean by $O(F(N/16))$. All errors here are $o(F(N/8))$.

## Ordinary runs after the strict one

The unsigned mark bound in the formula for $p$ gives $p(n)=O_\epsilon(n^\epsilon F(n/3))$. Hence its cumulative $P$ is $O(X^{1+\epsilon}F(X/3))$, a power saving over $F(X)$ for small $\epsilon$. From $G=TG+P$ obtain $G=O(F)$ and then $g(n)=O(F(n/2))$. For the reverse bound compare $G$ inductively with $cF$ above its first positive value. The cost of the missing initial values is $O(cX(1+\log X))$, absorbed by $P$ which grows at least quadratically as follows. Take $a=t$, $v=w=1$, the single gap prefix at each $t$, and $q>t$, giving $2t+2q\le X$. Choose $c$ small on the bounded initial interval.

The residue discrepancy of $g$ is $O(F(.72X))$ by the ordinary discrepancy induction with additional error $P(X)=o(F(.72X))$. The monotone means cost $O(G(X/2))$. The induction error for each fixed $m\ge2$ costs $O(XF(.72X/3))=o(F(.72X))$, and larger multiplicities truncate.

For even $N$ the final ordinary singleton vanishes under the differences. For $m=2,3,4$ the shift by twelve retains boundedly many $g$ values through $N/3$, costing $O(F(N/6))$. For fixed $m\ge5$ use the discrepancy and subtract the means, at cost $O(F(.72N/6)+F(N/12))=o(F(N/8))$.

At $N=2n+1$ the final ordinary singleton contributes $g(n)-g(n-6)$ for the class with one strict increase. Its own final singleton gives exactly three consecutive values of $g$ near $N/4$. Each equals $G(N/8)+o(F(N/8))$ by retaining its final ordinary singleton, using $p(t)=O_\epsilon(t^\epsilon F(t/3))$, and truncating all other ordinary multiplicities. In the first difference with shift six the terms of multiplicities two and three retain only boundedly many values through $n/3$. For fixed multiplicity at least four the residue means and discrepancy cost $O(F(N/12)+F(.72N/10))$, again negligible. The terminal strict term at $n$ or $n-6$ costs $O_\epsilon(N^\epsilon F(N/6))$. Thus the odd formula is $3(G-S)(N/8)+o(F(N/8))$ on $g$ alone. The class $f$ adds $3F(N/8)+o(F(N/8))$ by the same calculation with the stronger ordinary discrepancy and without any terminal strict contribution.

For $g$ alone one can also show $G-S\ge F/10+7F(X/2)-400000$. Use $G-S=T(G-S)+P-1-H$, retaining just $P\ge0$. The finite check through 1200 gives maximum $3795484$ for $10S-10G+F+70F(X/2)$ at 166. Above 1200 the induction margin is at least $.5Z-400000X(1+\log X)-16>0$, using cubic monotonicity and $F(600)=13700448892$. This establishes both eventual signs.

An earlier draft incorrectly retained six consecutive values after the shift by twelve on the odd singleton. Independent review identified that the singleton first gives a difference at shift six. The calculation here uses the second singleton before counting surviving values.
