# A two-sided differential comparison for binary partitions

Let $C$ be as in [the kernel note](Rowland-finite-kernel.md), interpolated linearly between integers. Then $C'(x)=C(\lfloor x/2\rfloor)$ except at breakpoints. For $L=\log_2 x\ge17$ define
$$
 D(x)=x C(x/2)/C(x),\quad
 K(L)=L-1.18\log_2 L+1.4,\quad U(L)=L-\log_2 L+1.
$$
I get $K(L)<D(x)<U(L)$. In particular the actual logarithmic derivative $x C'(x)/C(x)$ lies between $K(L)-.01$ and $U(L)$ almost everywhere there.

Write $r(x)=C(\lfloor x/2\rfloor)/C(x/2)$. The adjacent comparison gives $1\ge r(x)\ge1-2(L+2)/x$ for $L\ge17$, by using one step at $\lfloor x/2\rfloor+1$. The last derivative bound follows from $L\cdot 2(L+2)2^{-L}<.01$ on this range. On $17\le L\le18$ use the integer calculation sharpgrid.py. At every interval $[t,s]$ of width 16 it checks
$$
 t C(t/2)/C(s)>K(\log_2 s),\qquad s C(s/2)/C(t)<U(\log_2 t).
$$
The logarithm enclosures have mesh $1/128$ by bit lengths of integer powers. Both functions are increasing.

Now continue by doubling. Differentiating with respect to $L$ gives
$$
 \dot D=(\ln 2)D(1+r(x/2)D(x/2)-r(x)D(x)).
$$
The right hand side is valid with the appropriate one-sided values at breakpoints. At a first lower contact, $L\ge18$,
$$
 \dot D\ge (\ln 2)K(L)(1+K(L-1)-K(L))
 -4(\ln 2)(L-3)^2(L+1)2^{-L}.
$$
The subtracted term is below .046 at 18 and decreases. The first term exceeds $K'(L)$ by at least
$$
 .18-\frac{1.18}{L}(1.18\log_2 L-3.23)>.06.
$$
Indeed $-\ln(1-1/L)\ge1/L+1/(2L^2)$ and $K(L)/L>.78$. For the last numerical comparison use the tangent to $\log_2 L$ at 18, or maximize the displayed fraction by differentiation.

At a first upper contact,
$$
 \dot D\le (\ln 2)U(L)(1+U(L-1)-U(L))
 +2(\ln 2)L^2(L+2)2^{-L}.
$$
By $-\ln(1-1/L)\le1/L+1/(2L(L-1))$, the first term is at most $U'(L)-(\log_2 L-3)/L$. The added term is below $1/L$ at 18 and remains so by logarithmic differentiation. Both contacts are impossible by the left derivative test. This proves the claim.

Thus if $2^{17}\le a\le b$,
$$
 (b/a)^{K(\log_2 a)-.01}\le C(b)/C(a)\le (b/a)^{U(\log_2 b)}.
$$
This avoids a fixed prefactor on every fractional comparison. The proof uses the defining binary recurrence and the initial finite check only.
