# Stripping the first run in a normalized profile

This is a way to control the high-weight count in [the previous draft](Rowland-21.md). A normalized profile has a unit excess at each ordinary step. Read its gaps in construction order. Let the length be $x-1$ and the number of ordinary steps $f$. For $f=1$ the only possibility is a pure unit run. Suppose $f\ge2$.

Remove the entire initial run of $d$ ones and subtract $d$ from subsequent lengths. The next gap was $d+1$, since the first strict increase on a pure run is ordinary. These shifted lengths form a valid profile. A repeated gap is still repeated. A strict gap formerly exceeding the preceding length still does so, and a strict constrained gap using a remaining suffix of length at least $d$ retains the same gap and the same test for divisibility by the previous gap. A cut into the removed part at $b<d$ becomes ordinary with excess $d-b$. Every original ordinary step after the removal point now has excess $d+1$.

Normalize the shifted profile again, retaining its entire index history. The [gap rule](Rowland-renewal.md) guarantees the interior choices are independent of the positive excesses. Let the resulting length be $y-1$, with $g$ ordinary steps. Write $\lambda_i$ for the coefficient of the $i$th excess in the final length. Then $\sum_i\lambda_i=y-1$ and
$$
 \lambda_i\ge1+\sum_{j>i}\lambda_j,\qquad
 \lambda_1\ge\lceil y/2\rceil,\qquad
 (\lambda_g+1)2^{g-1}\le y.
$$
Indeed the coefficient difference for a new index starts at one, was zero before that index, and is nondecreasing. An ordinary step doubles it and subtracts one. A constrained step doubles it and subtracts its value at a previous prefix. This also proves the inequalities by backward induction.

Write the excesses of the shifted profile as $1+z_i$. Then
$$
 z_1=d,\qquad 0\le z_i\le d,\qquad
 \#\{i\ge2:z_i=d\}=f-2,\qquad
 x=y+(1+\lambda_1)d+\sum_{i=2}^g\lambda_i z_i .
$$
The stripped normalized profile, $d$, and all the $z_i$ reconstruct at most one original profile. The frequencies alone need not determine the history. For example the two different gap lists $(1,1,1,4,7)$ and $(1,1,1,1,5,5)$ have the same frequency vector $(12,2)$ at $y=15$.

One necessary restriction is useful. If successive shifted ordinary slots have no intervening strict run, they cannot have equal $z_i=z_{i-1}<d$. For a preceding run with gap $h=t_0+1+z_{i-1}$, the new gap would equal $t_0+vh+1+z_i=(v+1)h$ and the original step would be a strict increase by a forbidden multiple. The coarse bound below does not need this restriction.

## Cumulative bound

For a target $x\le X$ put $R=\lfloor(X-y)/(1+\lceil y/2\rceil)\rfloor$. For $g\ge f-1$ each normalized shifted profile contributes at most
$$
 \binom{g-1}{f-2}\sum_{d=1}^R d^{g-f+1}.
$$
The summand is a decreasing function of $y$ after summing over $d$. Thus it is safe to use upper cumulative counts by $g$ differenced at the left ends of bins. The bound can be iterated because $R\ge1$ forces $y<2X/3$. Take the minimum with any prior upper cumulative count at the same endpoint. A full account of multiplicity is essential.

## A pointwise bound for every number of letters

Suppose a profile at length $t>0$ has latest ordinary addition with excess $u$, followed by a normalized continuation of weight $x$. In the [palindrome parametrization](Rowland-palindromes.md), the first free letter has value $A$ in the starting border set, and the second $B\ne A$ since it must break the pure run. Put $P=2t+u-A$. For $S=\{i\ge2:z_i=d\}$ let $B_i$ be the other free letters in the original history, and set $B_1=B$. An ordinary slot of the shifted profile with $z_i<d$ contributes only first letters from cutting within the initial run. Each slot with $z_i=d$ gives the corresponding original noninitial letter with multiplicity $\lambda_i$. This follows also by giving every letter except the first its own formal unit length and tracking those weights in the overlap recurrence. Hence
$$
 N=A+Px+\sum_{i\in S\cup\{1\}}\lambda_i(A-B_i).
$$
The word need not use different values at all later free slots. The terms involving $A$ and $B$ alone show $N\ge t+(t+u)x+\lambda_1$, since the first letter occurs at least $\lambda_1$ times and at least one of $A,B$ is below $t$. Consequently put
$$
 R'=\left\lfloor\frac{N-t-\lceil y/2\rceil-(t+u)y}
 {(t+u)(1+\lceil y/2\rceil)}\right\rfloor.
$$
When $R'<1$ the contribution vanishes. Otherwise fix $S$ and all the actual letter values. The target forces $x$, so after absorbing the slots in $S$ into $D=1+\lambda_1+\sum_{i\in S}\lambda_i$, the only equation remaining is $x-y=Dd+\sum_{i\notin S,\ i>1}\lambda_i z_i$. If there are $r=g-1-|S|$ remaining slots, their last index $j$ is at least $r+1$. The modulus $D/\gcd(D,\lambda_j)$ exceeds $2^{r-1}$ by the frequency bounds. Each of the other $r-1$ slots has at most $R'$ choices. After the last slot is chosen, $d$ is determined. Use one choice if $r=0$, and otherwise
$$
 (R')^{r-1}\left\lceil R'/(1+2^{r-1})\right\rceil .
$$
For a starting profile with $m$ gaps the number of letter choices is at most $m(m+1)^{1+|S|}$. To bound weights $x\ge K$ one needs only $t+u\le \lfloor N/K\rfloor$. Count $f=1$ independently, for instance by the required divisor $x\mid N-A$.


## First interval calculation

For $2^l\le n<2^{l+1}$ and $n\le N\le n+13$ use $K=2^{l-2}$ and $14\le l\le20$. This gives $t+u\le8$. Improve the numerator bound slightly. Write $m'=t+u$, $i=t-A$, $c=\lceil y/2\rceil$, $k=|S|$. There are at least $(1+\lambda_1)d$ first letters. Indeed the number is $(1+\lambda_1)d+\sum_{j\notin S,j>1}\lambda_j(1+z_j)$. Use $\sum_{j\in S}\lambda_j\ge2^k-1$ and $t-B\ge[i=0]$. Consequently use
$$
 d\le\left\lfloor\frac{N-1-m'y-c[i=0]}{(m'+i)(1+c)+m'(2^k-1)}\right\rfloor
$$
for $R'$ in the preceding upper count. The right side decreases with $y$ on its positive range.

The program ms.cpp enumerates normalized profiles through weight 512. The gap-index rule is the same as in the earlier enumeration. Difference the earlier 22 upper cumulative estimates after accounting for the exact seed, placing all remaining mass from lower bins at 513. Truncate at $2^{20}$ since $y<2x/3$ and $x\le N/2$. Apply the integrated recurrence with integer power sums in prod.py, using each earlier cumulative improvement in subsequent cells. The pointwise estimate uses exact starting profiles through seven, counting the two distinguished labels separately from the other slots. Allow $N$ for the empty starting profile and $8\sum_{t=1}^7a(t)(t+1)$ for constant shapes. Take 16 cells at each exponent with the target numerator at the upper end and $C(\lfloor(n-1)/8\rfloor)$ at the lower end. A ceiling in units of $2^{-40}$ gives the following single-target bounds in that normalization.

| $l$ | bound for weights at least $2^{l-2}$ |
|---:|---:|
|14|62.097|
|15|8.043|
|16|.734|
|17|.0552|
|18|.00372|
|19|.000228|
|20|.0000119|

These values are upper estimates for one extreme portion of the sum. They cannot establish the conjecture by themselves. In particular at the lower two exponents the estimate is still large. The computations inherit the assumptions of the 22 normalized calculation. Separately proof-test.py checks the reconstruction and coefficient identities on all 14,710 eligible nonconstant normalized profiles through weight 96. This check is finite.
