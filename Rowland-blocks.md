# A scalar generating function for the period-set count

Write $A(z)=\sum_{n\ge0}a(n)z^{n+1}$. In construction order normalize each free step $t\mapsto 2t+u$ by replacing $u$ with one. Keep every selected overlap index unchanged. This depends only on the prefix-index rule. Accordingly each normalized profile $W$ parametrizes its own disjoint family with independent positive free increments. Its length is $\sum_{i=1}^f b_i u_i$, with $b_i$ positive integers. The normalized length plus one is $p=1+\sum b_i$.

Call a position in the normalized profile a cut if it precedes a free step from length $t$ and every later constrained step uses a complementary suffix of length at least $t$. This includes the position at the start of every nonempty profile. Say a nonempty normalized profile is indecomposable if that is its only cut. Let
$$
 C_p(z)=\sum_{\substack{W\text{ indecomposable}\\1+|W|=p}}
 \prod_i(1-z^{b_i})^{-1}.
$$
Then the following identity holds in formal power series.
$$
 \boxed{A(z)=z+\sum_{p\ge2} C_p(z) A(z^p).}
$$

To see this, take the last cut in construction order. The initial segment through the cut is an arbitrary profile $T$ of length $t$. The remaining steps, interpreted as starting at zero, must form an indecomposable profile. In fact all overlap indices following the cut refer to stages at or after the cut. In the prefix rule this is just restricting to prefix sums of gaps added after the cut. The first free reset puts the new run information in exactly the same state as starting at zero. Induction on subsequent steps proves that these choices, including exclusions, are identical in the two constructions. Conversely append any indecomposable continuation and its cut will be last. In normalized lengths after this cut, each length $s$ starting from zero becomes $(t+1)(s+1)-1$. Restoring arbitrary positive increments in the continuation gives final length plus one
$$
 p(t+1)+\sum_i b_i(u_i-1).
$$
Indeed at the cut the coefficient of $t$ is 1, each free step doubles it, and each constrained step doubles it minus the coefficient of the selected overlap. This is precisely the recurrence for the normalized length plus one. The independent excess increments now give the factors of $C_p$.

Two implementations check the identity. In `primitive.cpp` the earliest pending noninitial cut is tracked. An overlap smaller than that cut also kills every more recent pending cut. The program groups by the entire list of coefficients, discarding the normalized shape. Through $p=450$ there are 6,602,582 indecomposables, grouped into 514,496 weight lists. Their expansion reproduces all 450 coefficients. A second derivation uses positive moments below. Both methods depend on the gap rule.

## Positive moments

Let $U(P)$ be all proper border lengths, including zero for a nonempty profile. Let $S(P)$ be the set of allowable complementary suffixes for a new strictly larger constrained gap. For a run of $v$ new gaps $g$ on a profile of length $t$,
$$
 U'=U\cup\{t,t+g,\ldots,t+(v-1)g\}.
$$
If the new gap is free then $S'=U$. If $g=t-b$ is strict then $S'=U\setminus\{b\}$. This follows by skipping the equal-gap run in the next chosen prefix and excluding the one multiple when $g$ was strict.

Define $F(p,e,D)$ by summing $z^{pt}$ times the following products over all profiles. Select distinct elements of $U$, one for each labeled weight $d$ of $D$, and use $z^{d(t-b)}$ for the element $b$ with label $d$. If $e>0$ require one additional distinct element from $S$, with the analogous factor of weight $e$. Include the empty profile only in the unmarked state.

Remove the latest run. Inject any subset of the ordinary labels into the $v$ positions $1,\ldots,v$ giving new periods $ig$. Let $T$ be the remaining weights together with the old special weight $e$ if present. Put
$$
 h=p+\sum_{d\in T}d,\qquad w=vh+\sum_{i\text{ assigned}}i d_i.
$$
The free alternative contributes $z^w F(p+w,0,T)/(1-z^w)$. The strict alternative uses a distinguished $b$ in the earlier strict set. If $b$ is distinct from all retained labels, this contributes $F(p,w,T)$. If $b$ coincides with a retained ordinary label $d$, the contribution is $F(p,w+d,T\setminus\{d\})$. It cannot coincide with the old special label. Summing these terms and the empty case is a positive recurrence. Stopping at the next unmarked state gives the scalar identity above. The code in `positive.py` and `blocks.py` checks the two formulations at small sizes.

The local difference tests the sign of the coefficient at degree $n+14$ of $(1-z)(1-z^{12})A(z)$. Even though the recursion is positive, individual terms after multiplication can be negative. For instance the $p=3$ term has multiplier $(1-z)(1+z^2+\cdots+z^{10})$ on $A(z^3)$. A proof needs to compare contributions from different terms.
