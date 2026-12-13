# A balanced decomposition by runs

This strengthens [the insertion lemma](Rowland-insertion.md). It yields an exact algorithm for $a(0),\ldots,a(N)$ using at most
$$
 2^{(1/4+o(1))(\log_2 N)^2}
$$
arithmetic operations. This is a complexity bound, with no implication that the resulting computation is cheap at the target cutoff.

## Joining at an arbitrary change of gap

Let the prefix $P$ have length $L$, and let $G$ be a nonempty gap profile in construction order. Use $A(P)$ for the positive periods, including $L$ when positive. Let $a$ be the first gap of $G$. Then $PG$ is a profile with a change of gap at the join precisely under the following conditions.

1. The first gap $a$ is a legal new gap of $P$, distinct from the last one if present.
2. Every ordinary excess $u$ of $G$ belongs to $A(P)\cup\{L+1,L+2,\ldots\}$.
3. Two consecutive ordinary steps with only repetitions between them cannot have the same excess $u\le L$.

In the reverse direction, stripping $P$ from such a concatenation always leaves a valid profile. Any constrained selection still within $G$ has its original period test. A selection that reached into $P$ becomes ordinary. Repetitions inside $G$ survive.

For the forward assertion check each position in order. Only an ordinary step in $G$ with excess $u\le L$ after the first gap needs analysis. Its selected sum reaches into $P$ by exactly $u$. Its gap exceeds the entire preceding stripped length, so it remains to exclude multiples of the preceding gap. Suppose that preceding run consisted of $v$ gaps $q$ and began at stripped length $w$. Set $u'=q-w$, possibly nonpositive. The proposed next gap is $(v+1)q+u-u'$. Since $q$ began at a legal strict increase in the combined profile, $L+w-q<q$. Indeed this is negative in the ordinary case and is smaller than the preceding gap in the strict constrained case. Consequently $-q<u-u'<q$, since $u>0$ and $u'\le q$. Thus the forbidden case is exactly $u=u'$, which also implies $u'>0$ and gives precisely test 3. This argument also proves necessity of the tests.

## Cutting and counting

Fix $T<N$. Include profiles through $T$ directly. For every other profile, stop at the end of the first maximal run crossing $T$. The portion up to that point has the form $Q=P a^v$ with $t=|P|\le T$, $S=t+va>T$, $a$ a legal new gap, and $v\ge1$. Both $a,v$ are at most $N$. Count $Q$ itself. Any further suffix $G$ starts with a new gap $b>a$, and $b+a>S$. All of its ordinary excesses are at least $a$ by the second test, since $a$ is the least positive period of $Q$.

Normalize $G$ by setting all its ordinary excesses to one while retaining the indices selected in constrained steps. The index rule ensures validity and allows every vector of positive excesses to be restored uniquely. The links of test 3 are unchanged. Let $y-1$ be the normalized length, and $\lambda_i$ the coefficients of the excesses in the actual length. By [the frequency bounds](Rowland-shift.md), $\sum\lambda_i=y-1$ and $\lambda_1\ge y/2$. Consequently
$$
 N\ge S+\lambda_1 b+(y-1-\lambda_1)a
 \ge S-a+y(S+1)/2.
$$
Only $y\le\lfloor2N/(T+2)\rfloor$ need be considered.

For a fixed $Q$ use alphabet $U=A(Q)\cup\{S+1,S+2,\ldots\}$, restricted in the first position to the legal new gaps. The only other constraints are on linked consecutive slots. Inclusion and exclusion on those edges contracts a selected connected block to one common value in $A(Q)$, subject to the first-position condition when relevant. An isolated slot uses the full allowed alphabet. The block contributes a sum of $z^{du}$ with $d$ the sum of its frequencies. The coefficient of the entire product is multiplied by $(-1)$ for each contracted edge. Summing by the last block gives a recurrence with at most $g(g+1)/2$ products at $g$ ordinary positions. Multiplication is truncated after degree $N-S$. The finite alphabet consists of $a,2a,\ldots,va$ and $va+A(P)$. The first progression and the unbounded progression can each use a moving sum. The remaining finite terms need at most $|A(P)|$ shifts.

Take $T=\lfloor\sqrt{2N}\rfloor$ and let $N$ grow. The two enumerations have sizes bounded by the cumulative profile count through $\sqrt{2N}+O(1)$. The [known growth estimate](https://doi.org/10.4230/LIPIcs.ICALP.2023.100) has leading term $\tfrac12(\log_2 n)^2$ in $\log_2 a(n)$, giving the displayed exponent after multiplying the sizes and allowing polynomial work per pair. Even without that asymptotic input, a direct bound is the product of the two cumulative counts times a polynomial. The calculation does not require the profiles to be stored simultaneously.

## Checks and limitations

The candidate join test in check.py uses the no-split period rule to generate all 16,830 lists through 45. It checks all 162,908 candidate strict joins against membership of the concatenation and counts all internal changes of gap. Separately balanced.py constructs normalized lists with the same period rule, retaining their frequency vectors and the links of test 3. It reconstructs the output through 192 at two different threshold choices, agreeing with the earlier exact table. The practical cost remains large. The [reverse-coefficient argument](Rowland-adjoint.md) improves the theoretical exponent and does not require the growth theorem.
