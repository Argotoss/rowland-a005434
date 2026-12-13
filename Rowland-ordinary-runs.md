# Why strict constrained increases matter

Restrict to profiles where every run starts with an ordinary gap. Repetitions of that gap are allowed. Write $f(n)$ for this restricted count, $f(0)=1$, and $F(x)=\sum_{0\le n\le x} f(n)$ with $F(x)=0$ for negative $x$. Put
$$
 E(N)=f(N)-f(N-1)-f(N-12)+f(N-13).
$$
Then for even $N$,
$$
 E(N)=([N\equiv2\bmod 10]-[N\equiv0\bmod10]+o(1))F(N/10).
$$
In particular this entire class fails the conjectured inequality infinitely often. This concerns a subfamily only.

## Growth comparisons

The last run adds $m$ copies of the gap $t+u$, where $t$ is the previous length and $u\ge1$. Thus
$$
 f(n)=\sum_{m\ge1}f_m(n),\qquad
 f_m(n)=\sum_{\substack{t\le(n-m)/(m+1)\\t\equiv n\bmod m}}f(t)
$$
for $n\ge1$. In particular $f_1(n)=F((n-1)/2)$. Summing this term alone near the upper limit gives $F(\theta x)=O(F(x)/x)$ whenever $0<\theta<1/2$. By four applications at $.45$ we obtain $x^2 F(x/65)=o(F(x/2))$.

In fact $F(\rho x)=o(F(x))$ for every $\rho<1$. To prove it, write
$$F(x)=1+\sum_{m\ge1}\sum_{j\ge1} F((x-mj)/(m+1)).$$
The terms $m\ge64$ total at most $x^2 F(x/65)$. Each remaining inner sum is bounded above by integrating $F(s/(m+1))$ on $[0,x]$ against $ds/m$. At $\lambda x$ the sum bounds the integral on $[0,\mu x]$ from below whenever $1<\mu<\lambda$ and $(\lambda-\mu)x\ge63$. Indeed the entire integral up to $\lambda x-m$ is covered by the right endpoints of those steps. Rescaling and dropping bounded initial intervals gives
$$
 R(\lambda):=\liminf_{x\to\infty} F(\lambda x)/F(x)\ \ge\ \mu R(\mu).
$$
Choose arbitrarily many decreasing factors between $\lambda$ and $\sqrt\lambda$. Since $R\ge1$, iteration gives infinity. The recurrence for $f$ with the same tail truncation shows $f(n)=O(F(n/2))=o(F(n))$, so bounded additive shifts have no effect on ratios asymptotically.

## Residues

For any modulus and class define discrepancy up to $x$ as the absolute difference between its $f$ sum and $F(x)$ divided by the modulus. The supremum over all classes, moduli and cutoffs through $X$ is $O(F(X/2))$. For an induction with proposed constant $K$, approximate $f(n)$ by the sum of
$$
 F((n-m)/(m+1))/m,\quad 1\le m\le63.
$$
This sum is nondecreasing. Its discrepancy is at most twice its final value by partial summation, since the partial sums of the centered class indicator have magnitude at most one. The approximation at $m=1$ is exact. The induction errors for the other terms sum over all $1\le n\le X$ to at most $62K\sum_{n\le X} F(n/6)=O(KF(X/3+2))$, by summing $f_1$. The omitted tail and $f(0)$ contribute $o(F(X/2))$. Thus for all sufficiently large $X$ the coefficient of $K$ is below $F(X/2)/2$, and increasing $K$ covers the finite initial range. The same argument applies at any smaller cutoff.

Consequently $f_m(n)=F((n-m)/(m+1))/m+O(F(n/(2m+2)))$ uniformly for $1\le m\le63$. Hence $f(n)\sim F(n/2)$ and $f(n+h)-f(n)=O_h(F(n/4+O_h(1)))$ for fixed integer $h$, by bounding the change of each mean by a bounded number of $f$ values.

## The exceptional run

For even $N$ the $m=1$ contribution vanishes. For $m=2,3,4$ the shift by twelve retains only
$$
 f_m(N)-f_m(N-12)=
 \sum_{\substack{1\le j\le12/m\\(m+1)\mid N-mj}}
 f((N-mj)/(m+1)).
$$
The numbers of retained terms are two and one respectively for $m=2,3$, also at $N-1$. Their differences are $O(F(N/12+O(1)))$. For $5\le m\le63$ the residue estimate and subtraction of means give that same error. Larger $m$ cost $O(N F(N/65))$. At $m=4$, one term occurs exactly for residues $2,3,4$ modulo five. Subtract the term at $N-1$ and use $f(n)\sim F(n/2)$ to obtain the displayed result.

The [computation](Rowland-ordinary-runs.zip) compares two recurrences through 400. It finds 4074 negative values for $14\le N\le12000$, the first at 18. The asymptotic argument is independent of that test.
