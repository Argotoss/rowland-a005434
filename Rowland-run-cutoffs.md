# Eliminating an initial alphabet of gaps

This extends [initial insertion](Rowland-insertion.md) to cuts which need not be ordinary. All lists are in increasing construction order. Fix $m\ge1$. Strip the prefix of gap values at most $m$, leaving a tail $Q$ with first gap $q>m$ if nonempty. Every nonempty stripped prefix has unique form $P,p^j$ with $p\le m$, $j\ge1$, and all gaps of $P$ smaller than $p$. Require $P,p$ to be legal. Write $r=|P|$ for total length, and $A$ for the positive periods of $P$ including its length when positive. Then $r<2p$ by the adjacent distinct gap inequality. Thus only finitely many $P$ occur for each $p$.

In $Q$ write $e=g-t$ for the excess at a gap $g$ preceded in $Q$ by length $t$. Record all positive excesses, including $q$. Let $B$ be the least positive excess except the first for which the preceding gap divides $g$, with minimum of the empty set taken to be infinity. Set $B_p=\min(B,q)$ if $p\mid q$, and $B_p=B$ otherwise.

**Run cutoff.** Start with $K=\lfloor(B_p-r-1)/p\rfloor$. For each positive excess $e\not\equiv0\pmod p$, write $e=ap+v$, $1\le v<p$. Let $i$ be the first of $0,1,2$ such that
$$v+ip>r\quad\text{or}\quad v+ip\in A.$$
Reduce $K$ to its minimum with $a-i$. At the end replace negative $K$ by zero. The allowable positive $j$ are exactly $1,\ldots,K$. For empty $Q$ take $K=\infty$.

Indeed, blocked increases must stay ordinary, explaining $B_p$. Repetitions and formerly constrained changes in $Q$ stay legal. An unblocked positive excess at most $jp+r$ has to be a suffix sum of $P,p^j$. The periods through $jp$ are the multiples of $p$ and the remaining periods are $jp+A$. Multiples of $p$ past $jp$ are also harmless, since if $r\ge p$ the legality of $P,p$ forces $p\in A$, and $r<2p$. For a nonmultiple the displayed test is precisely the test of the largest feasible $j$. Reducing $j$ further cannot spoil the test since a period increased by a period is still a period whenever the sum fits, by composition of the two symbol equalities. This also follows by [deletion](Rowland-deletion.md).

For $p\le4$ each possible $A$ is a full interval from its least period $d$ to $r$. Take $d=1$ when $P$ is empty. The nonmultiple cutoff simplifies to $\lfloor(e-d)/p\rfloor$, so only the least nonmultiple matters. The complete possibilities for $P$ at $p=4$ are the empty prefix, $1$, $11$, $111$, $113$, $12$, $13$, $2$, $3$, using single digits. At $p=3$ they are the empty prefix, $1$, $11$, $12$, $2$. At $p=2$ only the empty prefix and $1$ occur. At five the simplification fails, for example $P=(1,2,2)$ and $Q=(8)$, since three is missing. In the general formula it suffices to retain the least excess per nonzero residue modulo $p$.

## An exact boundary identity

Put $F(z)=\sum a(n)z^n$ and $U_m(z)$ for the series of legal profiles using only gaps at most $m$. For a tail $Q$ sum over the pairs $P,p$ above. The generating function including all its prepended prefixes is
$$z^{|Q|}\left(U_m(z)-\sum_{P,p}\frac{z^{r+(K+1)p}}{1-z^p}\right),\qquad
U_m(z)=1+\sum_{P,p}\frac{z^{r+p}}{1-z^p},$$
omitting terms with infinite cutoff in the subtraction. For $m=4$, $V=(1-z^{12})U_4$ is the polynomial with coefficient list
$$1,1,2,3,4,5,6,6,6,6,5,7,5,4,4,4,1,1.$$
Consequently
$$(1-z^{12})F(z)=\sum_Q z^{|Q|}\left(V(z)-\sum_{P,p} z^{r+(K+1)p}\sum_{i=0}^{12/p-1}z^{ip}\right).$$
Every summand is finite. The problem is now to prove that the resulting coefficients strictly increase past degree 13. The expression retains signed boundary terms, so finiteness of the individual summands supplies no sign.

For $m=2$ there is an especially short variant. Write $\lambda(Q)=\min(q,B)$ and $k=K$ for $p=2$ and empty $P$. The initial run of ones contributes up to $\lambda(Q)-1$. For $1\le j<k$ exactly zero or one initial ones can precede $2^j Q$, since another two is possible and one may replace its first copy by a single one. More directly, all remaining blocked excesses exceed two and the first gap of the augmented tail is two. Thus
$$(1-z)F(z)=1+z^2+\sum_{Q\ne\emptyset} z^{|Q|}(1+z^2-z^{\lambda(Q)}-z^{b(Q)})$$
with $b=2$ if $k=0$ and $b=2k+\lambda(2^k Q)$ otherwise.

The [tests](Rowland-run-cutoffs.zip) use the independent no-split condition. They check the two-gap identity through 70 and the general cutoff and counts through 52 for $m=4,5,6,7,8$. A first attempt to treat the next-to-last possible run size as unrestricted failed already at $P=(1,1,3)$, $p=4$, $j=1$, $Q=(9,9,27)$ because a blocked excess is reached. A different monotonicity guess, that for fixed $p$ the number of $P$ is decreasing with $r$ from $p$ onward, fails at $p=17$ with 30 and 32 at $r=21,22$.
