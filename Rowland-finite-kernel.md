# A finite-chain weight for upper estimates

Write $C(t)=\sum_{i=0}^t B(i)$ and $W(t)=1/C(t)$. At positive lengths $B(t)=C(\lfloor(t-1)/2\rfloor)$. The exact kernel for positive-length free chains to any terminal $N$, divided by $B(N)$, is bounded by $W(t)$ for $1\le t<N$ up to the factor $1/(1-B(t+1)/C(t))$ by considering visits to $(t/2,t]$.

## Doubling

For integers $x\ge1$ put $k(x)=\lfloor\log_2 x\rfloor+2$. Then
$$
 B(x)/C(x)\le k(x)/(x+k(x)+1).
$$
Indeed, for $t\ge1$, if this holds through $t$ with $k=k(t)$, then $C(i)\ge C(t)\binom{i+k+1}{k}/\binom{t+k+1}{k}$ for $0\le i\le t$ by multiplying consecutive ratios. At $i=0$ this gives $C(t)/\binom{t+k+1}{k}\le1/(k+1)$. Summing to $t-1$ gives
$$
 C(2t)=1+2\sum_{i<t} C(i)\ge 1+2(t+1)C(t)/(k+1)-2/(k+1).
$$
Since $B(2t+1)=B(2t+2)=C(t)$, the bound follows for both arguments using $k(2t+1)=k+1$ and $k(2t+2)\ge k+1$. The first two cases are immediate. For $r\ge t$ the same comparison gives $C(r)/C(t)\le ((r+1)/(t+1))^{k(r)}$.

## An almost harmonic inequality

The ordinary binary partition numbers satisfy $P(n)=2B(n-1)$ for $n\ge2$ and $P(0)=P(1)=1$. Thus $2C(n)=\sum_{j=0}^{n+1}P(j)$. At any fixed $k\ge 2$ set $a=2^{k-1}$, $w=2^{k(k-1)/2}$ and $y_i=t+1-2^k i$. Count assignments of the parts $1,2,\ldots,2^{k-1}$ (powers of two) by covering unit cubes. The larger parts have total weight $2^k i$ and $P(i)$ choices. The resulting volume estimates are
$$
 2 C(t)\le\sum_i P(i)\frac{(y_i+2^k-1)_+^k}{k! w},\qquad
 2 C(t)\ge\sum_i P(i)\frac{(y_i)_+^k}{k! w}.
$$
For $2B(t)=P(t+1)$ omit the ones, which are determined. The corresponding lower bound has power $k-1$ and factorial $(k-1)!$ with the same $w$. For $2\sum_{j=0}^t C(j)$ one more coordinate of weight one is available, so the lower bound has power $k+1$ and factorial $(k+1)!$, again with the same $w$. The integer count with this extra coordinate exceeds twice the sum by one, from the point with extra coordinate $t+1$ and all other coordinates zero. Its cube meets the simplex only on a set of volume zero, so the lower bound is unchanged.

Apply Cauchy–Schwarz to the upper bound with $r=t+2^k-1$ in the two lower bounds. Then
$$
 C(t)^2\le (1+1/k)B(r)\sum_{j=0}^r C(j).
$$
Fix $k=12$ and $t\ge2^{36}$. The doubling lemma gives
$$
 B(r)\le1.00001 B(t),\qquad C(2r+2)\le1.00001 C(2t),
$$
since $B$ is a shifted value of $C$ and the three consecutive index comparisons cost at most $\exp((\log_2 t+4)\cdot 4100/(t-2))$ each. It follows that
$$
 2/C(2t)\le1.084 B(t)/C(t)^2\le1.084(W(t-1)-W(t)).
$$
Therefore $\sum_{u>2t}W(u)\le1.084 W(t-1)\le1.085 W(t)$, grouping $2v+1,2v+2$ with $v\ge t$.

## Fractional growth

Take $L=\log_2 t\ge36$ and $k=\lfloor L-\log_2 L\rfloor-1$. At integers $r\ge t$ compare the lower volume estimate at $r$ with the upper estimate at $t$. Subtracting $2^k i$ from the numerator and denominator of $(r+1)/(t+2^k)$ only increases the ratio when $r+1\ge t+2^k$. For smaller $r$ use monotonicity. Hence
$$
 \frac{W(r)}{W(t)}\le\min\{1,\exp(1/2)(t/r)^k\}.
$$
In particular for $r\ge3t/2$ this gives $4(L/t)^{\log_2(3/2)}$. At a doubling one can also use the sharper $(\lfloor L\rfloor+3)/(2t+2)$ from the first lemma.

These estimates give a finite-kernel substitute for the exponential phase weights in future absolute estimates on remote increments. No summed bound on those increments is claimed here.
## A uniform bound on all descendants of one large profile

Use the run construction in the eventual positivity draft. At any parent with its latest run multiplicity fixed, length $t$ and $m$ gaps, an ordinary child is obtained by one free gap. Its new signed increment has alternating sign down the row. At any other child with $v$ new gaps the increment is its whole signed value, bounded in absolute value by $m+v+1$. For the weight $W(t)=1/C(t)$ charge $W(2t)$ for the ordinary row at each parent, and $W(t')(m+v+1)$ for each other child of length $t'$. Repeat below **every** child.

For $t\ge2^{36}$ put
$$
 A(L)=0.58(L-\log_2 L),\quad M=m+64,\quad q=\log_2 M+6-A(L),\quad
 F(q)=2^{q+1.75(q_+)^2},\qquad L=\log_2 t.
$$
The sum of charges including the descendants but excluding the incoming edge is at most
$$
 W(t) M F(q).
$$
This bounds the corresponding finite-chain charges at any target by the same quantity times $1.001$, by $B(t+1)/C(t)\le k(t+1)/(t+2)$ and since the finite kernel is decreasing up to the target after deleting the terminal mass, and is bounded by $1.001 W$ there. Ordinary rows are grouped before taking absolute values. This is a local estimate at a large profile. Summing it over a collection of first crossings is a separate task.

**Proof.** Work by induction on the depth and divide by the proposed bound. Write $Z=L-\log_2 L$. We use $Z\ge30$, $Z'\ge0.959$, $A'\ge0.556$. The preliminary estimates give
$$
 W(2t)/W(t)\le2^{-Z},\qquad W(\lceil1.5t\rceil)/W(t)\le4\cdot2^{-A}.
$$
For each multiplicity $v$ the sum of weights of free children is at most $1.085W(\lfloor(1+v)t/2\rfloor)/v$, by grouping the decreasing tail in intervals of length $v$. At $v=2$ and odd $t$ the floor in this bound can be accommodated by using $4.01$ in place of 4, by the ratio bound for adjacent values of $C$. There are at most $m$ strict choices, each with length greater than $(1+v/2)t$. A child has $M'=M+v$.

We have $2^q/F(q)\le1$ and
$$
 \frac{2^q F(q-d)}{F(q)}\le1\quad(d\ge 1/3.5).
$$
For $q\le d$ the log ratio is at most $q-d$, and for $q>d$ it decreases. Also $F(q-d)/F(q)\le2^{-d}$.

* Ordinary children give a continuation ratio at most $1.085(65/64)2^{-0.533}<0.763$, since $q$ drops by at least $0.556-\log_2(65/64)>0.533$. The ordinary row charge adds at most $2^{A-Z}/(64M^2)$.
* Strict singles and free doubles decrease $q$ by at least $0.556\log_2(1.5)-\log_2(65/64)>0.30$ for the former, and more than $0.8$ for the latter. The ratio from both together including their incoming charges is at most
$$
 4.01\cdot2^{-A} (m+1)(66/64)\frac{1+F(q-0.30)}{F(q)}\le 4.01(66/64)\cdot2/64<0.130.
$$
* For strict doubles and all choices at $3\le v\le7$, use doubling. The drop is at least $0.556-\log_2(71/64)>0.4$, hence the total ratio is at most $6\,(71/64)\,2^{A-Z}\,2/64<0.001$.

For $2^h\le v<2^{h+1}$ with $h\ge3$ put $u=h-1$. The sum of child weights divided by $W(t)$ is at most
$$
 M 2^h 2^{-u Z-0.479u(u-1)}
$$
by $u$ doublings for both families. Also the actual child length is at least $2^u t$.

If $2^h\le M$ then $M'\le3M$ and $q'\le q$. For $h=3,4$ the increase of $\log_2 M$ is at most $\log_2(96/64)$, and for $h\ge5$ one has $0.556u>\log_2 3$. The block ratio is therefore at most
$$
 3\cdot2^{h-uZ-0.479u(u-1)}(2^{L+1}+2^{A-6}) < 2^{-h-10}.
$$
Here $M\le t+64\le 2^{L+1}$ and $M/F(q)\le2^{A-6}$. The log after adding $h+10$ decreases with both $L,h$, and is negative at $(36,3)$.

If $2^h>M$, we have $M'\le3\cdot 2^h$ and $q'\le h+8-A(L)-0.556u\le0.444h$. Since $1/F(q)\le2^{A-6}/M$, the block ratio is at most
$$
 6\cdot 2^{2h-uZ-0.479u(u-1)+A-6+0.444h+1.75(0.444h)^2}<2^{-h-10}.
$$
After adding $h+10$ to the log and using $Z\ge30$ one obtains a quadratic with negative leading coefficient, negative value and negative derivative at $h=3$. This completes the depth induction. The nonnegative series then satisfies the same bound.
