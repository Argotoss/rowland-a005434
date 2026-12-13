# A pointwise estimate for large weights

This note assumes the cumulative moment and the palindrome correspondence in the accompanying drafts. Write $a_x(n)$ for the number of profiles of length $n$ whose last free increment has coefficient $x$ in the final length. All logarithms are binary. I obtain the following estimate, conditional on those earlier results,
$$
 \sum_{x\ge128} a_x(n)<2^{-20}C(\lfloor n/8\rfloor)\qquad(n\ge2^{64}).
$$
The estimate concerns the entire infinite range of weights above the cutoff. It does not settle the smaller weights or smaller lengths.

## Counting shapes with a given number of free letters

Set $l=\lfloor\log n\rfloor$, $r=\lfloor\log x\rfloor$, $Y=\lfloor n/2^r\rfloor$. For a fixed old profile of length $t$ with $m$ gaps, the continuation of coefficient $x$ is specified by a palindrome with abundant palindromic prefixes of length $x-1$ on the $m+1$ borders. Its length is at least $(x+1)t+x$. The final length fixes at most one positive free increment per palindrome. Thus it suffices to sum over all old profiles through $Y$ and all such palindromes with $2^r\le x<2^{r+1}$. The palindromic prefix lengths are the border lengths of the palindrome. Their profile has every free increment equal to one, by abundance. At a constrained step the next palindrome is determined by the overlap. At each free step there are at most $m+1$ choices for the middle letter. Hence a profile with $f$ free steps contributes at most $(m+1)^f$ palindromes. Here $1\le f\le r$.

Build a normalized profile by runs. Let $v_j$ be the multiplicities, $s$ the number of strict runs, and put
$$
 H=\sum_j\log(1+(v_j-1)/3),\quad c=r+1-f,\quad i=\lfloor H\rfloor,\quad a=c-i.
$$
For each run, from length $t$ with new gap $p$, let $g=1+p/(t+1)$ be the growth in length plus one from the first copy. Then $g=2$ if free and $g\ge1.5$ otherwise. The total factor $1+v_j p/(t+1)$ is at least $g(1+(v_j-1)/3)$. Therefore $\sum_{\rm strict}\log g\le a$, $0\le i\le c$, and $s\le S=\lfloor a/.5849\rfloor$. The number of border positions, including zero, is
$$
 1+\sum_j v_j\le1+f+s+3(2^H-1)\le D=f+S+3\cdot2^{i+1}.
$$
Use $k=\log D$.

For fixed multiplicities and types, bound the possible sequences of strict choices. At a strict choice from length $t$ with overlap $b$, $g=2-(b+1)/(t+1)$. If run $j$ created the border $b$ and the new run has index $j+d$, then $d\ge2$ because an admissible strict cut passes the entire preceding run. Include zero as a dummy run 0 with one position. By the intervening growth factors
$$
 \frac{b+1}{t+1}\le\min\{1/2,(2/3)^{d-1}\},\qquad
 \epsilon_d=-\log(1-\min\{1/2,(2/3)^{d-1}\}/2).
$$
We have $\sum_{d\ge2}\epsilon_d<1.45$ by summing to 32 and bounding the rest by $-\log(1-u)\le 2u$ for $0\le u\le1/4$. The sum of $g^{-k}$ over choices from this source is at most
$$
 v_j D^{-1+\epsilon_d}=v_j^{\epsilon_d}(v_j/D)^{1-\epsilon_d}
 \le v_j^{\epsilon_d}(v_j/D+\epsilon_d).
$$
The last inequality is weighted arithmetic-geometric mean. Summing over the source runs costs at most $2.45\prod_j v_j^{\epsilon_d}$, where each $d$ is the distance from that source. This bound is uniform over the earlier choices. Multiplying down the tree and using the lower bound $2^{-ka}$ for the weight of each completed path bounds the number of paths by
$$
 2^{ka+1.3s+1.45\sum_j\log v_j}\le2^{ka+1.3s+3.5(i+1)}.
$$
For the last inequality use $\log v/\log((v+2)/3)\le1/\log(4/3)$ for $v\ge2$, by concavity of $\log$ as a function of its argument or differentiation of the quotient. Terms with $v=1$ contribute zero.

For $f+s$ runs the number of multiplicity vectors with $H<i+1$ is at most
$$
 2^{3(i+1)}\left(\sum_{v\ge1}(3/(v+2))^3\right)^{f+s}\le2^{3(i+1)+1.07(f+s)}.
$$
The numerical inequality follows by summing to 64 and integrating the decreasing tail. There are at most $\binom{f+s}{s}$ type strings. Summing first over $s$ and then $i$ gives an upper bound $2^{A(r,f)}$ for the shapes, where
$$
 A(r,f)=\log(c+1)+\max_{0\le i\le c}\left(ka+1.3S+6.5(i+1)+1.07(S+f)+\log\left((S+1)\binom{S+f}{S}\right)\right).
$$

## From shapes to a bound at a fixed length

Put $y=l+1-r$, $d=\max(43,y)$, $q_0=.58(d-\log d)-2.5$ and $e=\max(0,f-2)$. For $M=m+64$ use the moment $P_Y$ of the uniform prefix argument. For $f\ge2$,
$$
 (m+1)^f/P_Y\le 2^{e q_0+e^2/4}.
$$
Indeed $\log Y\le y$ and $ez-(z_+)^2\le e^2/4$. For $f=1$ the quotient is at most $1/64$. Write $m_0(y,f)$ for the corresponding upper bound on the log quotient. For $y<43$ take the minimum also with $e\log(2^y+64)$ and $f\log(2^y+1)-12$, using the length bound. By the moment estimate and the finite initial computation,
$$
 \sum_{t\le Y,P}P_Y\le 2^{19.11+.215\max(0,y-47)} C(Y).
$$
Here $\log 563000<19.11$ and $\log 1.16<.215$. Apply the iterated doubling estimate at $\lfloor n/8\rfloor\ge2^{l-3}$ with $u=r-3$. The log contribution at $(r,f)$ relative to $C(\lfloor n/8\rfloor)$ is at most
$$
 E=A(r,f)+m_0(y,f)+19.11+.215(y-47)_+
 -u(l-3-\log(l-3))+u(u-1)/2+.1u.
$$
For $l\ge64$, $y\ge43$ this decreases with $l$, since the derivative is at most $.58(r-2)+.215-.975(r-3)<0$. For $7\le r\le159$, the integer program tailcheck.py tests every $1\le f\le r$ and $\max(64,r)\le l\le\max(64,r+42)$. This covers the remaining values by monotonicity. It rounds logarithms outward in units of $1/128$ by the bit length of an integer power. The sum of the upper bounds for $2^E$ over $(r,f)$, maximizing over $l$ separately, is at most $4398081651172\cdot2^{-64}$.

For $r\ge160$ use the simpler estimate
$$
 A(r,f)\le c^2/4+c\log(2r+10)+6.5(c+1)+2.07f+2\log(2r+10).
$$
Indeed $k\le i+\log(2r+10)$, $i(c-i)\le c^2/4$, $S\le1.71a$, and the type string costs at most $S+f$ bits. Bound $m_0(y,f)$ by $19.4f+f^2/4+.58 f(l-r)$ by monotonicity and the derivative of the unclipped term above 43. The resulting bound is decreasing with $l\ge r$ even with this larger slope. Set $l=r$. Then $\log(2r+10)\le.054r$ and $\log(r-3)\le.05r$. The kernel terms alone are at most $-.43r^2$ since $u\ge(157/160)r$. The rest totals below $.39r^2$, using $c^2+f^2\le r^2+1$ and $\max(6.5+.054r,21.47)\le.135r$. Thus the remaining sum is at most $\sum_{r\ge160}r2^{-.04r^2}<2^{-64}$. Combining the ranges gives the stated result.

## A decaying version

For $n\ge2^{202}$ the same proof gives
$$
 \sum_{x\ge128}a_x(n)\le2^{160-.77\log n}C(\lfloor n/8\rfloor).
$$
Indeed when $7\le r\le159$, the derivative bound on $E$ is at most $-.785$ from $l=201$ onwards, where $y\ge43$ for all these $r$. For $r\ge160$ the simpler bound in the proof is at most $-.04r^2-.77(l-r)$ for $l\ge r$ by its derivative. Its sum after multiplication by $2^{.77l}$ is below one. This proves the displayed version with room for rounding $l$ down.
