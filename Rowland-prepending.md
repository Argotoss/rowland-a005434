# Extending a profile at the small end

Use construction order. For a nonempty profile $G=(g_1,\ldots,g_m)$ let $a=g_1$, $t_i=\sum_{j<i}g_j$, $e_i=g_i-t_i$. Define
$$
 H=\min_{i>1,\ g_i\ne g_{i-1}}
 \begin{cases}
 e_i & g_{i-1}\mid g_i,\\
 e_i+g_{i-1}&\text{otherwise}.
 \end{cases}
$$
The empty minimum is infinity. In particular $H$ is positive by the [gap rule](Rowland-paired-margins.md). Keep $E=\{e_i:0<e_i<H\}$ without multiplicity, and keep the first gap only if $a<H$.

## Exact transition

A single gap $p$ may be placed before $G$ precisely for
$$1\le p<H,\qquad p\le\min E.$$
Indeed any prefix of total length $L$ must satisfy $L<H$. A strict change to a multiple of the previous gap must remain ordinary. At any other change the two successive distinct gaps sum to more than the length before that step. Also a positive $e_i<p$ would make $g_i$ a required period exceeding the full stripped length $t_i$ but strictly smaller than $t_i+p$. There is no such sum of consecutive preceding gaps ending immediately before $g_i$.

Conversely, $p\le a$ allows the old first step by repetition or ordinary extension. Every repetition and every formerly constrained strict step survives, with its selected sum unchanged. A formerly ordinary strict step either stays ordinary or has $e_i=p$, when it selects the whole new preceding length. In the latter case its previous gap cannot divide it, by $p<H$. This proves sufficiency. Removing the first gap from a legal profile always leaves a legal profile since a strict step selecting the removed gap becomes ordinary.

Put $H'=H-p$, and when $a$ was kept and $p<a$ also take the minimum with $a-p$ if $p$ divides $a$, or $a$ otherwise. This accounts for every strict change. An omitted first gap would contribute at least $H-p$. The new set is
$$E'=(\{p\}\cup\{e-p:e\in E\})\cap(0,H').$$
The new first gap is kept if $p<H'$. The empty starting state has $H=\infty$ and no entries. A computation to total length $N$ may include the additional cap $N+1-|G|$ in $H$. A state with empty $E$ permits every valid prefix of length less than $H$, by the same transition or directly by the gap rule.

## Counting consequences

With $L(G)=\min(H-1,\min E)$ and $L(\varnothing)=\infty$, the one-gap decomposition gives
$$a(n+1)-a(n)=a(n)-\#\{G:|G|+L(G)=n\}\qquad(n\ge1).$$
For $J(G)$ the alternating sum on all marks, $J(pG)=1+(-1)^p J(G)$. Thus the cumulative sum of $J$ through $N$ equals the cumulative count minus the sum of $J(G)$ over profiles for which $\min(N-|G|,L(G))$ is odd, with $|G|\le N$. This identity alone gives no sign.

The program cap.py checks both directions against the no-split test and aggregate counts through length 82, including the empty profile. It visited 264454 profiles there. Even with the cap, naive memoization is expensive. Omitting empty sets and singletons consisting of the first gap, a trial caching the greatest horizon reached per key still visited over 2.36 million keys through 512. The procedure does not bridge the remaining verification interval.
## Direct cancellation

Let $m$ be the smallest positive excess and $S_m$ indicate two adjacent runs both beginning with excess $m$. Then $L=m-[S_m]$. For $p<m$ every ordinary gap remains ordinary. At $p=m$ each affected ordinary step selects the whole length, so only divisibility by the previous gap can obstruct it. For a preceding ordinary run of gap $q$ and excess $u$ this amounts to $q\mid m-u$, equivalent to $m=u$ as $m\le u\le q$. For a preceding strict constrained increase with overlap $r$, one has $q-r>a$ as in [insertion](Rowland-insertion.md). Thus $0<m+r<q$ and the obstruction is impossible.

In each class where the constrained choices and the differences among ordinary excesses are fixed, let $s$ be the length at minimum excess one and $W$ the length with every ordinary excess set to one. The contribution to the first difference series at positive indices is
$$
 z^s\left(\frac1{1-z^W}-\frac{z^{1-[S_m]}}{1-z^{W+1}}\right).
$$
The positive progression reaches each term at least as early as its negative counterpart. Their different residues prevent an immediate pointwise comparison.

There is an alternative expression at a single length $n\ge1$. Write $Z$ for any gap equal to the full length preceding it, including a repetition of the initial gap in second place. Write $S$ for $S_1$ and $R$ for a pair witnessing $S$ in which the earlier run is not the first. Then
$$
 a(n+1)-a(n)=\#\{\neg Z,\neg S\}-\#\{S, Z\lor R\}.
$$
Indeed a profile of length $n$ permits a new first unit exactly when $S$ is absent. Its first gap $p$ can be increased by one exactly when $Z$ and $R$ are both absent. A zero excess would require a period one shorter than the new length, impossible since the new first gap is at least two. In the absence of zeros the old first gap was unique, and the next gap if present was strictly larger. It may now repeat the first gap. Every surviving ordinary step of excess one now selects the entire length. Divisibility is excluded precisely when there is no pair in $R$, by the same preceding-run argument or by applying the formula for $L$ after stripping $p$. All other strict selections stay internal. Pair the increases against the old profiles and include all new first units. This gives $[\neg S]-[Z\lor R]$, the displayed expression. The test in law.py checks the identity at every profile through 66.
