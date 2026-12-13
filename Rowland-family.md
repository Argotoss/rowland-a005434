# A positive family using the last two free steps

Use the [palindrome correspondence](Rowland-projection.md). For any old profile $T$ of length $t$, let $c$ be the number of initial unit gaps, so all of $0,1,\ldots,c$ are marks. Pick a palindrome $w$ with abundant palindromic prefixes on the alphabet of marks of $T$, with $k=|w|+1$ dividing six. Include the empty palindrome at $k=1$. Put $B$ equal to the sum of its letters. For each free increment $u\ge1$, the continuation has length
$$s=k(2t+u)-B.$$

Take the union of two types of profiles.

* Follow this continuation by a free step of arbitrary excess $v\ge1$. The length is $2s+v$.
* From $T$ use the same free increment $u$ and the palindrome $wbw$, for $0\le b\le c$. The length is $2s-b$.

The second word qualifies since its palindromic prefixes include those of $w$ followed by a jump to $2|w|+1$. Further palindromic prefixes between these lengths only subdivide a permitted jump. In particular we need not assert that the prefix at length $s$ is immediately before the final one. The families are disjoint by the last free weight, one in the first case and $2k$ in the second. In the first case the preceding free weight and word are recoverable. In the second the halves and the center of the palindrome give $w$ and $b$. Thus the union is disjoint also across $T,w,k,u$.

At fixed $T,w,k,u$ these are exactly one profile of each length from $2s-c$ onward within the union. Summing over $u$ and applying the two differences gives
$$
 (1-z)(1-z^{12})\frac{z^{4kt+2k-2B-c}}{(1-z)(1-z^{2k})}
 =z^{4kt+2k-2B-c}\sum_{i=0}^{6/k-1}z^{2ki}.
$$
Every coefficient is nonnegative. At $N=n+13\ge14$ there is always a positive contribution even at $k=1$. For even $N$ use $T$ with gap list $(t)$, $t\ge2$, giving $4t+2+2i$. For odd $N$ use $(1,t-1)$, $t\ge3$, giving $4t+1+2i$. These cover the claimed indices.

The special case $w=t^{k-1}$ has a direct version for a penultimate run of $k$ equal gaps $q=t+u$. For $k>1$ and $c=t$, exclude $b=t$ from this direct version, since a further gap $kq$ is then a multiple of the previous gap. In the palindrome version that choice gives a longer pure run after the free step and there is no divisibility problem.

The computation in family.py traverses profiles via the no-split period condition. It recognizes the second case by the prefix weights and the length difference, without generating palindromes. It compares the difference for the selected families to the positive polynomial. The argument does not control the complementary profiles. All these terms occur in the previous signed analysis and their positivity is not an extra credit to add to that calculation.
