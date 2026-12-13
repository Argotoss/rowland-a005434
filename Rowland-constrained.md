# Smaller marked counts and constrained endings

Use [the differential comparison](Rowland-differential.md) and [raw moment proof](Rowland-raw-moments.md). Throughout, $0\le y\le 2^{64}+13$, $W=(25,2^{12},2^{19.5},2^{27},2^{35},2^{49},2^{70},2^{90},2^{111})$. Thus $W_j C(y)$ bounds the sum of $(m+64)^j$ over profiles with $m$ gaps through $y$. Denote by $S_j(y)$ the sum of $(m+1)^j$ for profiles ending constrained. All $C$ arguments in upper bounds can be rounded down unless explicitly interpolated.

## A first estimate for constrained endings

For $0\le j\le3$, let $R_j=.25W_{j+1}+4W_j$. I use
$$
 S_j(y)\le R_j C(y/1.5+4)\quad(y\ge2^{24}),\qquad
 S_j(y)\le 2R_j C(y/1.5+4)\quad(y\ge2^{20}).
$$

Apply the 64-piece chord for a strict single from the [original moment proof](Rowland-moment.md), with extra atom and $\beta=1/2$. Write $l=\log_2 y$. For $g=1.5+i/128$ the ratios of $C(y/g)$ to $C(y/1.5+4)$ are at most $(1.5/g)^{K(l-1)-.01}$. Their average is below .214 from 20 and .174 from 24. This costs that fraction of $W_{j+1}$ and an extra $W_j$. The free run with multiplicity two costs at most $.75W_j$ in the same units by summing $(y-3t)_+/2$ over parents, as in the integrated bound of the pointwise argument.

All other endings cost at most
$$
 (6W_{j+1}+15W_j) C(y/2+4)\quad(l\ge24).
$$
For $20\le l<24$ allow $30W_j$ in place of $15W_j$. Strict multiplicities two to seven cost at most $6W_{j+1}$ in these units. Free multiplicities three to seven cost at most $5W_j$ by the same integration. For multiplicities in $[8,16)$ the parent length is at most $y/5$ and at most $y$ pairs of gap and multiplicity are possible per parent. Growth of $(m+1)^j$ relative to the parent weight $(m+64)^j$ costs at most one. Interpolate the numerator upward to the real argument $y/5$ before using the differential bound. The coefficient is bounded by $2^l(2/5)^{K(l-\log_2 5)-.01}$, below 2.4 at 20, decreasing thereafter. For each larger block $2^h\le v<2^{h+1}$, put $u=h-1\ge3$. The comparison from $y/2$ uses $u-1$ further doublings. The coefficient per block is bounded by
$$
 2^l(1+2^{u+2}/64)^3 ((l+2)/2^l)^{u-1}2^{u(u-1)/2}.
$$
The log is convex in $u$ on $[3,l-1]$. At the upper endpoint use $\log_2(l+2)\le.23l$ and $1+2^{l+1}/64\le2^{l-4}$ to see it is smaller than the value at three. Multiplying the lower endpoint by $l$ gives $l(1.5)^3(l+2)^2 2^{3-l}$, below .27 at 20 and decreasing. Combining the terms and using $C(y/2+4)/C(y/1.5+4)\le1.002\cdot .75^{K(l-1)-.01}$ (below .0121 and .0042 at 20 and 24) proves both estimates.

## Ordinary growth

Through $2^{28}$ the data from [the uniform calculation](Rowland-uniform-prefix.md), with the unshifted powers $(m+1)^j$ in rawdiff.py, bound these powers for $j=0,1,2,3$ by the respective multiples
$$
 E=(19,723,32046,2734611)
$$
of $C$. Use the exact input through 2000, upward mass counts and caps through each low cell at the cell's left endpoint, and the same high cumulative caps as in sharp2.py. For budgets beyond $2^{28}$ the ordinary term is bounded by applying the binomial transform once to bounds on the preceding doubling as in the raw moment note. The other term at a budget with $l=\log_2 y$ is bounded by
$$
 1.001 R_j 1.5^{-K(l-\log_2 1.5)+.01}C(y).
$$
This coefficient without $R_j$ starts below .000084 and decreases by a factor at most .69 per doubling, using $K'(l-\log_2 1.5)>.937$ from 28 onward. Thus the sum of the coefficients over 36 doublings is below .000271. We use these improved moments only through $2^{64}$.
The binomial transform propagates each error at most 36 times. Since the $u$-fold transform changes $m+1$ to $m+1+u$, the resulting bounds for orders $j=0,1,2,3$ are
$$
 \sum_{i=0}^j \binom ji 36^{j-i}(E_i+.000271R_i)
 \le A_j,\qquad (A_0,A_1,A_2,A_3)=(20,1500,125000,14000000).
$$
For $j\ge4$ up to eight retain $A_j=W_j$.

## Separating the two previous free steps

For $2^{24}\le y\le2^{64}$, $j=0,1,2$, use
$$
 S_j(y)\le\sum_{(u,g)\in P_j}u C(y/g+16),
$$
where
$$
 P_j=\{(A_j,1.5),(1.1A_{j+1},1.75),(6W_{j+1}+15W_j,2),(8R_{j+1},2.25)\}.
$$
For $j=3$ take $P_3=\{(R_3,1.5)\}$.

The double free run now costs $\tfrac34\sum_{i\le j}\binom ji 2^{j-i} A_i\le A_j$ by integrating over the parent. Keep the bound above for the other multiplicities greater than one. For a strict single whose parent of length $t$ ends with two ordinary steps, the remaining suffix after a strict cut has length below $t/4$, since the cut passes the latest gap and at least one more. Thus the parent length is at most $y/1.75$. Its $m$ choices weighted by $(m+2)^j$ cost at most $1.1 A_{j+1}$ times $C$ by expansion.

Otherwise the parent is itself constrained or has a constrained predecessor followed by one ordinary step. The short initial cases with fewer than two gaps allow no strict choice. For a constrained parent use $m(m+2)^j\le (m+1)(m+2)^j$ and the $2R_i$ bounds through $y/1.5$. For a constrained predecessor with $m$ gaps followed by an ordinary step, use $(m+1)(m+3)^j$ for the strict choices and marks. Here
$$
 \sum_{i\le j}\binom ji 2^{j-i}R_{i+1}\le1.1 R_{j+1}.
$$
For each ordinary length $t$ the predecessor budget is $\lfloor(t-1)/2\rfloor$. For budgets below $2^{20}$ simply charge $2^{22}\cdot 1.1 A_{j+1} C(2^{20})$ in total, below $.1R_{j+1} C(y/2.25)$ by differential comparison at $2^{20}$. For the others propagate by the following rule,
$$
 \sum_{t=1}^Y C(\lfloor(t-1)/(2g)+b\rfloor)\le g C(\lfloor Y/g+2b+4\rfloor)\qquad(g\ge1,\ b\ge0).
$$
Indeed, dominate the sum by the integral of the same left-step function from $0$ to $Y$ after replacing $t-1$ by the variable of integration. Group by unit intervals after scaling and use the exact binary recurrence. Taking $Y=\lfloor y/1.5\rfloor$, $g=1.5$, $b=4$, the two cases combined cost at most $(2.2+3.3+.1)R_{j+1}$ times $C(y/2.25+16)$. This proves the claimed refinement.
