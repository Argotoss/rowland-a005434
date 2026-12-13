# A reduced effective threshold for the individual margins

This draft concerns the original pointwise inequality. Assuming the computer-assisted uniform signed prefix bound, the eighth moment and the large-weight lemma in this folder, I get
$$
 a(n+13)-a(n+12)-a(n+1)+a(n)>0 \quad\text{for }n\ge2^{4096}.
$$
The argument uses the gap and palindrome descriptions. It leaves a large interval of the original problem open. All estimates are informal.

## Scales

Write $L=\log_2 n\ge4096$, $N=n+13$, $X=\lfloor(n-1)/8\rfloor$, $C_0=C(X)$, $P=481+.012L$. The eighth moment through $y\le N$ costs at most $2^P C(y)$, with integer parts understood. For $8\le d\le64$,
$$
 C(n/d+100)\le C_0\,2^{.016L}n^{-\log_2(d/8)}. \tag{1}
$$
Indeed use the fractional estimate in the finite-kernel note with smaller argument $y=\lfloor n/d+100\rfloor$. Its power is at least $L-8-\log_2 L$. The log of $X/y$ is at least $\log_2(d/8)-20000/n$. If $X<y$ use the adjacent comparison instead. The total log loss is below $3(8+\log_2 L)+2<.016L$. Also $C(n/7+100)\le n^{.194} C_0$ by the adjacent comparison, since $\log_2(8/7)<.193$.

The following common budget will be convenient,
$$
 Q=2^{P+80}\left(C(n/9+100)+n C(n/18+100)\right)<2^{-18}C_0 . \tag{2}
$$
This follows from (1) since $\log_2(9/8)>.1699$. We use this budget separately for each of a few families. All length variables below are integral. At a fixed old profile with $m$ gaps, count shapes by the chain of palindromic prefix lengths before assigning letters. This chain has all free increments equal to one. There are at most $2^{17}$ normalized shapes for any weight $x<128$ because the shape is a profile at length $x-1$ and the enumerated counts through 127 are below $2^{17}$. There are at most six free letters, so the possible choices of their values cost at most $(m+1)^6$. The increment is fixed by the desired length. There are at most $x$ new borders from the continuation.

Write $F(t)=\sum_{2s<t}a(s)$ and let $S_1(t)$ count profiles ending with a constrained step, weighting each by its number of borders. Put $S_1(0)=0$. For $2^{64}\le t\le N$,
$$
 S_1(t)\le 2^{P+26}C(t/3),\qquad a(t)\le 2^{P+27}C(t/2). \tag{3}
$$
For weights $2\le x<128$ use the preceding bound, multiplying by at most $m+128$ for the final mark, and sum over old profiles through $t/3$. For weights at least 128 use the large-weight lemma and the trivial mark bound $t+1$. The ratio $(t+1)C(t/8)/C(t/3)$ is below $2^{20}$ by the fractional estimate with ratio at least $2.6$ and power at least $\log_2 t-6-\log_2\log_2 t$. The free contribution is at most $2^P C(t/2)$. When summing (3) at smaller lengths use the aggregate bound $2^P C(2^{64})$ there from the eighth moment. In particular for $y\ge 2^{66}$,
$$
 \sum_{s\le y} S_1(s)\le2^{P+29}C(2y/3+3)
$$
by grouping the three equal arguments and using the recurrence for $C$.

## Removing the slope of the main cutoff

For $A=n+7,n+3,n-1$ let
$$
 E(A)=\sum_{t,P,b}(-1)^b\left([8t-b\le A]-[t\le X]\right),
$$
including both endpoints as possible borders. Only $X<t\le n/7+2$ occurs. I claim $|E(A)|<2^{-18}C_0$.

Put $H=\lceil n^{3/4}\rceil$. For the marks $b<H$ all contributing lengths are within $H+10$ of $X$. At each such $t$ the number of marked profiles ending freely is at most $2^P C(t/2)$ by the eighth moment, and (3) bounds the rest. The adjacent comparison gives $C(t/2)\le2 C(n/16+1)$ for these $t$, since $(L+3)(H+12)/(n/16)<.1$. Thus this part costs at most $2^{P+31} n^{3/4} C(n/16+1)$.

For larger marks, first consider profiles with a constrained step at or after the marked stage. Take the last such step, of length $s\ge H$. The mark is among the borders at $s$. By (3) and the fractional estimate,
$$
 S_1(s)\le2^{P+26} n^{-.42} B(s),
$$
since $B(s)=C(\lfloor(s-1)/2\rfloor)$, the ratio of arguments is at least $1.499$, and the power is at least $.75L-5-\log_2 L$. For a fixed number of subsequent free steps the same bound holds at $t$ by the recurrence of $B$. Sum over at most $L+2$ depths and then over $t$.

All remaining marks are created by free steps and followed only by free steps. For a whole border, alternation of $F(t)$ on the eligible interval costs at most $2^P C(n/14+2)$. Otherwise fix the next free length $v$ and every later length. At that $v$, eligible $b$ form an interval below $v/2$ and their counts $F(b)$ are nondecreasing. Their alternating sum costs at most $2^P C(v/4)\le 2^P n^{-.42} B(v)$ since $v>2H$. Propagate this bound through free steps and sum over depths as above. Thus the remaining cost is bounded by
$$
 2^P C(n/14+2)+(L+2)2^{P+27}n^{-.42} C(n/7+2).
$$
Together with the small marks, (1) and the estimate for $C(n/7+100)$ give the claim.

## One or two free increments

Compute the coefficient at $N$ after multiplying the ordinary generating series by $(1-z)(1-z^{12})$. Each weight $x$ of the newest free increment gives a separate summand. In a two-step family let $h$ be the weight of the previous free increment in the length $t$ just before the newest free step. Let $s$ be the length before that earlier free step. For each fixed pattern of choices the total length is an affine function with positive integer coefficients $x,y$ of the newest and previous increments. This follows from the palindrome correspondence or the positive index rule. In particular $y\ge(x+1)h$ and the length is at least $(x+1)(h+1)s$. When $2\le x\le7$ and $1\le h<128$, there are at most
$$
 2^{34}(m+128)^8
$$
patterns per old profile at $s$ with $m$ gaps. The two palindromes admit at most six and two free letters, and at most 127 new border values appear before the last free step. If $x\mid12$, cancel $1-z^x$ against $1-z^{12}$. There are at most 24 shifted terms, each determining the previous increment uniquely. Otherwise using the four coefficients before cancellation costs at most $4N$ per pattern. If $\gcd(x,y)=1$ there is also a bound of 4. Indeed the count of solutions to $xu+yv=j$ for nonnegative integers is $\lfloor j/(xy)\rfloor$ or one more for $j\ge0$, by fixing one residue class modulo $x$. Its first differences have absolute value at most two, also across the initial degree after translating to positive increments.

The cases with $t=0$ and no earlier free step contribute at most four per weight using the single gap progression. We group all other cases below.

### Weight one

For $x=1$ the contribution is zero for odd $n$, and $a(n/2+6)-a(n/2)$ for even $n$. The part where the preceding step is free gives three consecutive values of $a$, starting at $\lceil n/4\rceil$. Each is at least $\sum_{t\le X}a(t)$ by retaining just the free endings.

For preceding weight $h=2,3$ the step of six cancels the last progression. Each surviving term requires $2ht-(h-1)b$ equal to $n/2+O(1)$, now using $t$ for the length before that preceding free step. More precisely the possible values are $n/2+6-jh$ for $1\le j\le6/h$. The case $b=t$ determines $t\le n/6+2$ and costs at most $2^{P+27}C(n/12+1)$ per term by (3). For proper $b$ with $t$ ending freely, write $t=2s+v$ with $b$ among the borders of $s$. Then $s\le n/14+2$, and each marked profile determines at most one $v$. For $t$ ending constrained, sum $S_1(t)$ through $n/6+2$. The weights $4\le h<128$ can be counted absolutely through $t\le n/10+2$ using the single-weight estimate. The weights at least 128 cost at most $2 C(n/16+1)$ by the large-weight lemma. All errors in this paragraph fit in $Q$ by (3) and the eighth moment.

### Weights two through seven with a large preceding weight

Suppose $h\ge128$. Use the four original terms. There are at most $2^{17}(t+1)^f$ choices at the newest step for each profile at $t$, with $f=1$ at $x=2,3$ and $f=2$ at $x=4,5,6,7$. The newest increment is fixed. For $t<\sqrt n$ use the eighth moment directly with the sharper factor $(m(t)+1)^f$, where $m(t)$ is the actual gap count of the profile at $t$. This costs at most $2^{P+22}C(\sqrt n)$ for all four terms and all six weights.

For $t\ge\sqrt n$ apply the decaying large-weight bound to the profiles at $t$. Since $t\le N/(x+1)$, the sum is at most
$$
 2^{185}\left(n^{1.23} C(n/24+1)+n^{2.23} C(n/40+1)\right).
$$
Here $f-.77>0$ permits the upper length in the power. By (1), $\log_2 5>2.3219$ and $\log_2 3>1.5849$, these two ranges together cost less than $2^{-18} C_0$.

### Weights two through seven with $h<128$

For $x=2,3,4,6$ use the cancellation for $x\mid12$. All families with $(x+1)(h+1)\ge9$ together cost at most $Q$, since $s\le n/9+2$. There are at most $6\cdot127$ pairs and the pattern and shift bounds above apply.

This leaves $h=1$ with $x=2,3$. The length at the intermediate stage is $t=2s+u$. The palindrome is a single letter or a doubled letter. When the letter is $t$, the total length is $(x+1)(2s+u)+xv$. The multiplier
$$
 \frac{(1-z)(1-z^{12})}{(1-z^x)(1-z^{x+1})}
$$
is a polynomial because the two coprime weights divide 12. Its support is in degrees 0 through 13 and each coefficient has magnitude at most four. The contributing $s$ are within 5 of $n/(2x+2)$, so (3) bounds these terms by $Q$. For $x=3$ with the letter $b$ old the length is $12s+6u+3v-2b\ge10s$, again fitting in $Q$ by cancellation. For $x=2$ and the letter old, the length is $8s+4u+2v-b$. The factor after differencing is
$$
 z^6(1+z^4+z^8)/(1+z).
$$
Consequently this family contributes
$$
 (-1)^{n+1}\left(3S_+(X)+\sum_{j=0}^2 E(n+7-4j)\right),
$$
where $S_+(X)$ is the signed prefix from the uniform prefix note.

For $x=5,7$ with $h\ge2$ or $x=7$ and $h=1$ with both letters old (allowing equality), we have length at least $18s$. Indeed the first case follows by the product bound and the last uses $28s-6s=22s$. The uncancelled estimate $4N$ per pattern fits in $Q$ after summing these families. When $x=7$, $h=1$ and at least one letter equals $t$, the weight $y$ is $8,10$ or $12$ since the letter frequencies are four and two, or six for a constant palindrome. These are coprime to seven. The length is at least $16s$ and the bounded-coefficient estimate fits in $Q$.

For $x=5,h=1$ the palindrome is constant. When its letter is $t$ the length is $6t+5v$ and $y=6$ is coprime to five. This case costs at most $Q$. For a letter $b\le s$ the length is $20s+10u+5v-4b$. If $b<s$ and $s$ ends freely then $b\le s/2$, so the length is at least $18s$. If $b<s$ and $s$ ends constrained, use at most $4N$ times the sum of $S_1(s)$ through $N/16$, which fits by (3) since $2(N/16)/3=N/24$. These proper-letter terms together cost at most $Q$.

It remains to consider $x=5,h=1,b=s$. At degree $j$ the number of positive solutions of $16s+10u+5v=j$ is
$$
 [s\equiv j\bmod5]\,(j-16s)_+/10+O(1)
$$
with error at most two on $s\le N/16$, and zero beyond. This follows by counting $1\le u\le((j-16s)/5-1)/2$. For the four degrees $j=n,n+1,n+12,n+13$ replace $j$ by $n$ only in the positive part. The errors total at most $16\sum_{s\le N/16}a(s)$. The resulting coefficient on $(n-16s)_+/10$ has period five in $s$, sum zero per period, and partial sums bounded by four. For the constrained profiles use $4N\sum_{s\le N/16} S_1(s)$, allowing $4N$ separately at zero. For free profiles, summation by parts costs at most $12N F(\lfloor N/16\rfloor)$, since the total variation of a product of a nonnegative increasing and a nonnegative decreasing factor is at most twice the product of their suprema. Here $F(\lfloor N/16\rfloor)\le2^P C(N/32)$. Thus this last family also costs at most $Q$.

### Weights at least eight and conclusion

For $8\le x<128$ the old length is at most $N/9$. The single-weight bound and the eighth moment give at most $Q$ for all these terms. For $x\ge128$ use the decaying large-weight bound on all four degrees. The cost is below $2^{-18} C_0$ by (1).

Collecting the errors, including the bounded root contributions, gives less than $32\cdot2^{-18} C_0$. When $n$ is odd the main term is $3S_+(X)$. When $n$ is even the retained free terms give at least $3\sum_{t\le X}a(t)$, from which we subtract $3S_+(X)$, leaving at least $3S_-(X)$. Both lower bounds exceed the total error by the signed prefix estimates. This proves the claimed implication. No estimate here supplies a finite enumeration through the new threshold.

