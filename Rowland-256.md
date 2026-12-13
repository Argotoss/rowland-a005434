# Reducing the effective threshold to $2^{256}$

This is a refinement of [the earlier pointwise argument](Rowland-threshold.md). It uses the same decomposition and the same assumptions on the profile representation and computer-assisted signed prefixes. It is an informal proof, with a large finite interval still open. In this note $L=\log_2 n\ge256$, $N=n+13$, $X=\lfloor(n-1)/8\rfloor$ and $C_0=C(X)$. Write $z=L-256$. We show that the total error in that decomposition is below $.018 C_0$.

## Estimates used for every family

Use [the interpolated marked counts](Rowland-interpolated.md). Through any length at most $N$, each cumulative moment of order $j\le8$ of $m+256$ costs at most $2^{p_j}$ times $C$ at that length, where now
$$
 p_j=37.30+.031z+28(j-2)_+-8(2-j)_+ .
$$
This rounds up even at $N$. Put $C_d=C(n/d+100)$ with integer arguments rounded down. The volume bound in the finite-kernel note gives, for $9\le d\le 2048$,
$$
 \log_2(C_d/C_0)\le b(d)-.99 z\log_2(d/8),\qquad
 b(d)=.74+(10.1+\log_2 d-256)\log_2(d/8).
$$
Indeed the lower bound for the power is $L-\log_2 d-\log_2 L-2$ and the log of the ratio of arguments is at least $\log_2(d/8)-10^6/n$. The derivative of $L-\log_2 L$ exceeds .99. For the other direction use $C(n/7+100)\le 2^{50+.194z}C_0$ and $C(n/7.5+100)\le 2^{25+.094z}C_0$ by the adjacent comparison. Some upward rounded $b(d)$ values are

| $d$ | 9 | 10 | 11 | 12 | 14 | 16 | 18 | 19 | 24 | 32 | 36 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| log bound | −40.5 | −77.3 | −110.6 | −141 | −194.7 | −241.1 | −282 | −300.8 | −381.7 | −481 | −521.6 |

In the [large-weight lemma](Rowland-large-weights.md), the same integer calculation with a linear term added gives for $t\ge2^{100}$
$$
 \sum_{h\ge128}a_h(t)\le 2^{26}t^{-.77} C(t/8),\qquad
 \sum_{h\ge256}a_h(t)\le 2^{27}t^{-1.15} C(t/8).
$$
The added terms are $.77(l+1)$ and $1.15(l+1)$, with $l=\lfloor\log_2 t\rfloor$. For $r\ge7,8$ respectively, the derivative bound on $E$ in that lemma is at most $-.785,-1.18$ once $y\ge43$. The finite sums in taildecay.py round up to 33567130 and 67121555. At $r\ge160$ the same elementary derivative estimate on the simpler bound gives a contribution below 1 even after the linear addition.

For each weight $h<256$ there are at most $a(h-1)$ possible normalized shapes, with at most $\lfloor\log_2 h\rfloor$ free letters. By the enumeration through 255 these counts for $h<256$ sum to 128124466, below $2^{27}$; through weight 8 they sum to 35. A shape followed by a fixed assignment of old letters gives at most one increment for a fixed final length. For weights 2 and 3 there is one shape each. For $h=9$ at most two free letters are possible, because three free steps alone bring length plus one to eight and the first constrained step multiplies it by at least 1.5 (a repetition of a fresh free gap has exactly that factor).

## Marked constrained profiles and the shell

Use $H=\lceil n^{.74}\rceil$. At every length $H\le t\le N$ the total number $S_1(t)$ of profiles ending constrained with one border marked satisfies
$$
 S_1(t)\le 2^{-65-.39z}B(t).
$$
For each weight $2\le h<128$ the mark and the letters cost at most $(m+256)^{1+\lfloor\log_2 h\rfloor}$ per old profile through $t/(h+1)$. The log bound on $C(t/(h+1))/B(t)$ is
$$
 .74+(10.1+\log_2(h+1)-256\cdot.74)\log_2((h+1)/2)-.73 z\log_2((h+1)/2).
$$
This uses the same volume argument as before with $B(t)=C(\lfloor(t-1)/2\rfloor)$, using $\log_2 t\le L+.001$. The constant part for $h=2,3,4,8$ is at most $-103.2,-176.6,-233.2,-381.5$ respectively. For $h=2,3$ use $p_2$. For $4\le h<8$ use $p_3$ and for $8\le h<128$ use $p_7$, allowing the $2^{27}$ factor in both ranges. For $h\ge128$ multiply the decaying bound by $t+1$ and use the same ratio estimate at $h+1=8$. These bounds give the stated sum. In particular $a(t)\le 2^{p_0+1}B(t)$ there, by retaining the free count as well.

Consider $E(A)$ for $A=n+7,n+3,n-1$ as in the earlier proof. We bound each error by one unit $U=2^{-11}C_0$.

* For $b<H$ all contributing lengths are within $H+10$ of $X$. Their marked count is at most $(2^{p_1}+1)B(t)$ per length. Here $B(t)\le2 C_{16}$ by the adjacent comparison. The total is at most $2^{p_1+3} n^{.74} C_{16}$.
* For $b\ge H$ with a constrained step at or after the mark, use $S_1(s)$ at the last such step as in the earlier proof. With no subsequent free step this costs $2^{-65-.39z} C(n/7+100)$. With one or more, $b<t/2$, so the total is at most $(L+2)2^{-65-.39z} C(n/7.5+100)$.
* For a mark followed only by free steps and created freely, alternation at the whole border costs at most $2^{p_0}C_{14}$. Otherwise the sum at the next free length $v>2H$ costs at most $2^{p_0} C(v/4)\le 2^{p_0-176-.73z} B(v)$ by the preceding ratio estimate. Propagate as before at a cost of at most $(L+2) C(n/7.5+100)$ times this coefficient.

The four bounds and the whole border term sum to less than $U$. For example at $z=0$ the two largest log costs relative to $C_0$ are at most $29.30+3+.74\cdot256-241.1<-19$ and $-65+50=-15$.

## Older weights at least 256

At newest weight $2\le x\le8$ write $t$ for the preceding length with weight $h$ there. When $h\ge256$ charge the four original terms. There are at most $a(x-1)(t+1)^f$ choices at the newest step with $f=\lfloor\log_2 x\rfloor$. For $t<\sqrt n$ use the actual gap count in place of $t$ in this factor, bounding the whole range by $4\cdot35\cdot2^{p_3}C_{64}$. For $t\ge\sqrt n$ use the decaying bound at 256. In this range $(t+1)^f\le1.01t^f$. The sum of $C(t/8)$ through $t\le N/(x+1)$ is at most $4C_{4(x+1)}$ by the binary recurrence. Thus for each $x$ use
$$
 2^{32} a(x-1)\max(1,(N/(x+1))^{f-1.15}) C_{4(x+1)}.
$$
For $x=8$ the log relative to $C_0$ at $z=0$ is at most $32+4+1.85(256-\log_2 9+.001)-521.6<-17$. At $x=4$ the analogous bound is below $-60$, and the other cases are smaller than the $x=8$ bound. All decay as $z$ increases. This group costs less than $U$.

## Weights two through eight with $2\le h<256$

Use the positive two-step expansion in the earlier proof. The total length is at least $(x+1)(h+1)s$ for the profile at $s$ before these two free increments. The two letter sets for fixed shapes cost at most $(m+256)^k$ with $k=\lfloor\log_2 x\rfloor+\lfloor\log_2 h\rfloor$. If $k>8$ use $2^{(k-8)L}(m+256)^8$, since $s+256<n$. For $x\mid12$ there are at most $24/x$ shifts after cancellation, each fixing the earlier increment. Otherwise use $4N$.

For reproducibility, for each interval $[a,b]$ of $h$ in the following table take $k$ at $h=b$, $d=(x+1)(a+1)$ and add
$$
 \log_2 a(x-1)+w+p_{\min(k,8)}+(k-8)_+ L+b(d)-.99z\log_2(d/8)
$$
to $\log_2(24/x)$ for $x\mid12$ or $L+2.1$ otherwise. Here $a(x-1)$ denotes the sequence, and $w=2$ for the first two columns, $27$ thereafter, bounding the log of the sum of the earlier shape counts. The entries are upper bounds for the log cost relative to $C_0$ at $z=0$. Each expression decreases with $z$.

| $x$ | 2 | 3 | 4–7 | 8–127 | 128–255 |
|---|---:|---:|---:|---:|---:|
| 2 | separate | −90 | −110 | −200 | −1000 |
| 3 | −90 | −180 | −210 | −300 | −1100 |
| 4 | −140 | −230 | −260 | −345 | −990 |
| 5 | separate | −50 | −70 | −155 | −790 |
| 6 | −250 | −350 | −370 | −455 | −1090 |
| 7 | −50 | −140 | −160 | −250 | −880 |
| 8 | −60 | −150 | −170 | −45 | −665 |

At $h=2$ let $t=4s+2u-q$ where $q$ is any old border. The other new border is $2s+u$. For $x=2$ the final length is $4t+2v-b$. When $b\ne t$ it is at least $10s$. When $b=t$, it is at least $10.5s$ if $q\le s/2$. These terms together cost at most $36\cdot2^{p_2} C_{10}$. At $b=t,q=s$ there are at most $12\cdot2^{p_0}C_9$ contributions. At $b=t,s/2<q<s$ the profile at $s$ ends constrained. The contribution is at most
$$
 12(2^{p_1} C_{64}+2^{-65-.39z} C_9)
$$
by summing the marked bound for $s\ge H$ and the ordinary moment for $s<H$. For $x=5$ the final length is $10t+5v-4b$. If $b=t$ or $b=2s+u$ then the other increment weight is 12 or 16, coprime to five, so the cost is at most $8\cdot2^{p_1}C_{18}$. For old $b$ the length is at least $26s$, costing at most $4N\cdot2^{p_2}C_{26}$. These two exceptions and the entire table together cost less than $U$.

## Weight one

For even $n$ keep the same three positive terms as in the earlier argument. In the error involving $a(n/2+6)-a(n/2)$ the weights at least 128 cost at most $2 C_{16}$. Weights 4 through 7 cost at most $70\cdot2^{p_2} C_{10}$ and weights 8 through 127 cost at most $2^{28+p_6}C_{18}$. For weights 2 and 3 there are five equality tests in total. For each, the whole border costs at most $2^{p_0+1} C_{12}$ and proper borders when the underlying profile ends freely cost at most $2^{p_1} C_{14}$ by solving for its free increment. For a constrained ending at length $t\le n/6+2$ expand its own last free weight $j$.

* For $2\le j<128$, solving $2ht-(h-1)b=\text{constant}$ fixes the last free increment, since $b$ has slope at most $j$ and $t$ has slope $j$. For $2\le j<4$ the cost is at most $2\cdot2^{p_2} C_{18}$, and for $4\le j<128$ at most $2^{27+p_7}C_{30}$.
* For $j\ge128$ use $2^{p_1}C_{64}$ below $\sqrt n$, and otherwise sum $(t+1)2^{26} t^{-.77} C(t/8)$ through $n/6+2$, costing at most $2^{30} n^{.23} C_{24}$.

Thus all weight-one errors fit in $U$. Odd $n$ give zero for this weight.

## The remaining pairs with $h=1$

Write $t=2s+u$. Keep the main signed sum from $x=2$ with the old letter and charge its three shell errors as above. The two polynomial cases at $x=2,3$ with letter $t$ together cost at most $128\cdot2^{p_0+1} C_{12}$ by the pointwise estimate for $a(s)$. At $x=3$ with an old letter use $8\cdot2^{p_1} C_{10}$. At $x=4,6$ use the short palindrome list below, giving respectively $12\cdot2^{p_2} C_{10}$ and $20\cdot2^{p_2} C_{14}$. At $x=7$ use $4N\cdot8\cdot2^{p_2} C_{22}$ for old letters only and $4\cdot8\cdot2^{p_2} C_{16}$ for the coprime cases with a new letter. These errors apart from the shell fit in $U$.

At $x=8$ every palindrome in question has the form $bcbdbcb$ with the three letters allowed to coincide. This follows by the palindromic prefix rule or the short enumeration below. If every letter is $t$ the other weight is 9, coprime to eight, giving cost $4\cdot2^{p_0}C_{18}$. With $j=1,2,3$ positions among $b,c,d$ assigned old values, the respective lower bounds on length are $19s,21s,25s$, since the frequencies are $1,2,4$ and each old letter is at most $s$. Hence the remaining cost is at most
$$
 4N(3\cdot2^{p_1} C_{19}+3\cdot2^{p_2} C_{21}+2^{p_3} C_{25}).
$$
This gives less than $U$ for weight eight with $h=1$. At $z=0$ the log of the first term relative to $C_0$ is below $258.01+\log_2 3+29.30-300.8<-11.9$.

For $x=5$ the letter $t$ gives the coprime case costing at most $4\cdot2^{p_0} C_{12}$. For an old letter $b$ the length is $20s+10u+5v-4b$. We use the following bounds.

* When $b<s$ and $s$ ends freely, $b\le s/2$. Only one of the four degrees can contribute at fixed $s,b$ by the residues modulo five. The number of solutions is at most $(N-18s)_+/10$. Consequently the cost is at most
$$
 \frac{18}{10}\,2^{p_1}\sum_{s\le N/18} C(s)\le .9\cdot2^{p_1} C_9<U.
$$
This uses summation of the decreasing weight by its threshold counts, followed by the binary recurrence. The log cost relative to $C_0$ at $z=0$ is below $29.30-40.5+\log_2 .9<-11.35$.
* For $b<s$ and a constrained ending at $s$, and for the constrained part of $b=s$, the original absolute cost is at most $4N(2^{p_1} C_{64}+2^{-65-.39z} C_{16})$ together, by splitting below $H$ and using $S_1$ above it. For $b=s$ at a free ending, apply the period-five summation by parts in the earlier argument. The replacement errors and variation cost at most $16\cdot2^{p_0}C_{16}+12N\cdot2^{p_0} C_{32}$. Allow $4N$ for the empty profile. Together with the letter $t$, this costs less than $U$.

For the short palindrome checks, extend from length $i$ to a length $j$ in $[i+1,2i+1]$ by overlaying two copies at a palindromic prefix of length $2i-j$ when $j\le2i$, or by inserting a letter between copies otherwise. Keep all resulting palindromes up to renaming symbols. For lengths $1,2,3,4,5,6,7$ respectively the lists are $a$, $aa$, $aba$, $aaaa$, $aabaa$ or $ababa$, $abaaba$, $abacaba$, with equality of symbols allowed. For example, at length seven an overlap from length five requires a palindromic prefix of length three and forces period two. From length six it forces period one, and from length four the earlier palindrome is constant.

## Single weights at least nine and conclusion

For $9\le x\le127$ use the four original terms. At $x=9$ use at most $4a(8)2^{p_2} C_{10}$. Weights 10 and 11 together cost at most $4(a(9)+a(10))2^{p_3} C_{11}$. For 12 through 15 use $4\cdot284\cdot2^{p_3} C_{13}$ and for 16 through 127 use $2^{29+p_6}C_{17}$. For weights at least 128 use the decaying large-weight lemma at each degree, at most $2^{28}n^{-.77} C(n/8+2)$. These terms together cost less than $U$. The root terms, if not already included, cost at most $4N<U$.

The total of these estimates is below $16U$, whereas the retained main terms contribute at least $3\cdot.006C_0$ by the uniform signed prefix bound, with the two signs assigned as in the earlier argument. This establishes the conditional threshold.

