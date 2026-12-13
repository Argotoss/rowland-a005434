# Decomposing normalized profiles by the first coefficient

Put $P_j=z^j/(1-z^j)$ and $F=\sum_{n\ge0}a(n)z^n$. Normalize each ordinary excess to one. Its coefficient in the variable length is one entry in the [ordinary list](Rowland-list-recurrence.md). Let $H_a$ be the sum of products of $P_j$ over these lists with first entry $a$, with multiplicity. Then $F=1+\sum H_a$.

## Removing just one gap

For each normalized profile of length $a-1$ let $w$ be its list and join consecutive ordinary positions when only repetitions separate them. Then
$$
 H_a=P_a\sum_{|Q|=a-1}\,\sum_{I\text{ independent}}\prod_{i\notin I}P_{w_i}.
$$
The empty list contributes for $a=1$. The sum is only over normalized $Q$.

Indeed, remove the first gap $p$ in an arbitrary profile. The remaining list is legal by [deletion](Rowland-deletion.md). Among its ordinary excesses none can be smaller than $p$, since an ordinary step of the suffix that needs the removed gap must select that gap in full. An excess equal to $p$ either starts with a repetition of $p$ or becomes a selection of the entire preceding length. Larger excesses become free. Two linked equalities to $p$ are forbidden. This condition suffices also when the first two gaps coincide. In detail, suppose the preceding run of the stripped profile started with gap $g$ after length $s$ and has multiplicity $v$. The proposed new gap at equality is $s+vg+p$. If the earlier run was ordinary this is divisible by $g$ precisely when $g=s+p$, since $0<s+p\le g$ by the lower bound on excesses. If it was a strict change, $s-g$ is less than the preceding gap and $g$ includes that gap and at least one more of size at least $p$. Hence $0<s-g+p<g$. Repetitions and formerly constrained selections are unchanged. This proves the equivalence. Give each ordinary excess of the suffix the value $p$ on $I$ and $p+u_i$ off $I$. Total length is $(1+\sum w_i)p+\sum_{i\notin I}w_i u_i$, as required.

## A second cut

A different factorization uses an ordinary step from length $t$ to $L=2t+u$. Allow this cut when every later constrained step has overlap either zero or at least $L$. This differs from the [earlier cuts](Rowland-blocks.md), which use a threshold of $t$ with no exception. Compress the profile through $L$ into one gap of size $L$. After that step the overlap indices still exist and subsequent gaps are unchanged. At the immediate next step a zero overlap gives the repeated gap $L$ in the compressed list. In the expanded list with $t>0$ the previous gap $t+u$ does not divide $L$ since $0<t<t+u$, so this is a legal strict change. An ordinary next gap works in both lists. Subsequent comparisons have identical previous gaps. Thus expansion is reversible, with any initial profile of length $t$.

Take the last such cut. All later cut tests are preserved by compression and expansion, since zero stays zero and orders of remaining marks are preserved. Call a nonempty profile indecomposable if only its first step supplies such a cut. Let $K_b$ be its product sum by first coefficient $b$. If the initial profile has coefficient vector $v$ and the compressed one has vector $(b,w)$ then the combined vector is $(2bv,b,w)$. Therefore
$$
 H_a=K_a+\sum_{2b\mid a}K_b(z)H_{a/(2b)}(z^{2b}),\qquad
 F(z)=1+\sum_{b\ge1}K_b(z)F(z^{2b}).
$$
For example $K_1=P_1$, $K_2=P_2$ and $K_3=P_3(1+P_2)$. In testing the vector recurrence the first implementation omitted the entry $b$ itself, which failed already at six. The corrected list includes it.

## Sign information

At $a=4$ the five lists give
$$H_4=P_4((1+P_1)(1+P_2)+P_3)=P_1P_3+P_4P_2(1+P_1).$$
The equality follows by multiplying out the geometric series. Consequently $(1-z)(1-z^{12})H_4 F(z^8)$ has nonnegative coefficients. This counts a marked cut with compressed head four. A profile cannot have two such cuts since any further composition multiplies that head by a factor at least two.

For any odd $a>1$, all other entries are even. In fact at most one entry in any vector is odd, by induction. An ordinary step doubles the previous entries and adds one new entry equal to one. A constrained step doubles the vector and subtracts a previous vector padded with zeros. Write $G_a=(1-z)(1-z^{12})H_a$. Then for $0<r<1$
$$
 \frac{G_a(-r)}{G_a(r)}
 =-\frac{1+r}{1-r}\frac{1-r^a}{1+r^a}\longrightarrow -a.
$$
This contradicts coefficientwise nonnegativity, which requires absolute ratio at most one. Multiplying by $F(z^{2a})$ preserves the ratio, and $H_a=K_a$ at odd $a$. To see convergence here, a gap list of length at most $n$ has $O(\log(n+1))$ distinct gaps by the Fibonacci inequality, so the count grows subexponentially. The simple repair of increasing the odd entry by one fails on $(9,6,2)$ because $(10,6,2)$ does not occur. Dividing every entry of an even list by two fails on $(6,2)$.

The [tests](Rowland-heads.zip) include a direct traversal by the independent no-split period criterion. Through head 32 it checks the full list and final-factor recurrences on 1431 normalized profiles, of which 1000 are indecomposable. The independent-set identity was also checked through head 64 against whole-run stripping. These identities do not determine the sign of the sum.
