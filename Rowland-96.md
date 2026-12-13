# Estimate on the upper quarter of the range through $2^{21}$

This extends [the 21 draft](Rowland-21.md) using the [assignment and shell refinements](Rowland-wedge.md). Put $n_0=96\cdot 2^{14}=1,572,864$ and take $n_0\le n<2^{21}$. The [calculation files](Rowland-96-calculation.zip) contain the separate diagnostics. This is a working estimate with dependencies on the preceding drafts. The scalar calculations include floating point and lack certified rounding bounds. The script slice/run takes completed 21 and 22 directories as arguments. The components were checked separately. A clean run of the reassembled archive remains to be done.

Keep $N=n+13$, $C_0=C(\lfloor(n-1)/8\rfloor)$, $M=m+1$, $J=\sum_{b\in P}(-1)^b$ and $V=\sum_{b\in P}b/t$. Keep the earlier lower estimates 10.857 and 13.686 since the argument of the sign estimate lies in the covered range. Change the comparison endpoints and use the exact binary table. In the discrete shell lift use groups of 32 consecutive targets, the right endpoint for the numerator and left for the denominator. This gives less than .53728 for the inherited part per shell. Including the earlier charges gives 2.766 for all three.

## A joint sign moment

For $g=(1,-1,0,0,-1,1,0,0)$ and fixed $a,d$, the parity of $a+d$ selects a pair of opposite signs four apart. Hence the residue of $a+2c+d$ modulo four forces one parity of $c$ to get a nonzero sum over $b$ in $g(a+4b+2c+d)$. That sum has magnitude $|J|$. Summing over $c,d$ costs at most $|J| M(M+|J|)/2$.

In residual/joint.cpp propagate $J^2$ along with $|J|$, adding at most $2v|J|+v^2$ for a birth of multiplicity $v$. With only $|J|$ available at a heavy seed use $M|J|$. For each of the eight translates keep the exact constrained sum through 340. Use the joint estimate for the later constrained part. On ordinary births propagate the old sum by the binary recurrence. For each new tuple the endpoint frequency is between one and seven, giving interval discrepancy at most two. This yields the recursion of residual/eight.py with the initial term and endpoint error of the 22 draft. The ratio through 135000 is below 7750. This covers the principal integral at eight. For its displacement use the earlier weighted bound with the direct integral in the wedge note. In each positive-depth cell maximize over both endpoints *before* selecting the smaller bound. Taking pointwise minima before a convexity estimate can fail. The same change was made at five and seven.

## Direct counts inside each constrained branch

For a single weight let $s=2^kt+\sum_{i=0}^{k-1}2^iu_i$ after $k$ ordinary steps from the nonempty constrained ancestor of length $t$. Write the residual cost as $hs-\sum_j q_j b_j$ with $h=d+\sum q_j$ and remaining marks $b_j$ at this ancestor. A removed mark satisfies $b\le s/2^i$ at depth $i$. Use caps $b_j\le a_j t$ with $a_j=1$ for high and unexamined marks, $1/2$ for low. Put $D=2^kh-\sum q_ja_j$. Integration over the positive increments costs at most
$$
 (N-Dt)_+^k/(k! h^k 2^{k(k-1)/2}).
$$
At zero depth use the inclusive indicator. For a pair the program stores half of $d,q$ and uses an additional increment of coefficient $y$. Double $h,q$ back for this formula, replace $k!$ by $(k+1)!$, raise the numerator to $k+1$ and divide by $y$. Parity conditions use the full frequencies and apply only when the older increment vanishes modulo the newest weight. Use the half split, the relative mark comparison and the option of stopping early from the wedge note. The sum against upper cumulative counts is computed by differencing on bins and taking $t$ at the lower end. This is legitimate for each nonnegative decreasing kernel. In solve.py the binomial evaluation has an allowance of $10^{-9}$ times the sum of absolute monomials. The two early prototypes with an omitted charge for undecided labels and an erroneous rescaling of the older comparison were discarded.

At twelve the numerator cancels the last geometric denominator leaving only one adverse equation. On a constrained parent fix all labels except the smallest frequency. This determines at most one remaining mark. On an ordinary parent $2r+u$ either no label uses the new mark or exactly one of frequency $w$ uses it. At fixed older marks the positive coefficient $24-w$ forces $u$. The effective divisor on $r$ is at least $37-w$, with $w=0$ in the first case.

## Accounting

The two principal pairs at seven and eight cost .671 and 1.427 including rounding, recent marks and the survivor. At five retain the earlier joint constant 41. Replace the first eight displacement charges by .384 and allow another .009 for all deeper charges. In the empty ancestor bound enlarge the special coefficient from $2^{18}$ to $2^{20}$ to include the five labels of the special $(8,64)$ sum. The mixed calculation and late single calculation are on the entire doubling. For the even large-weight term use $13\cdot52 c(16)$ from the earlier exponent-19 calculation. At the smallest polynomial targets the exponent-17 test gives less than 272. Use 100000 together with the preceding estimates for larger targets.

| Charge | Odd | Even |
|---|---:|---:|
| Three shells | 2.766 | 2.766 |
| Five | 2.271 | 2.271 |
| Other short pairs and polynomials | .705 | .705 |
| Two period-eight pairs with recent terms | .522 | 1.666 |
| Long pairs at seven and eight | 2.098 | 2.098 |
| One-mark widths | .636 | .815 |
| Singles | .872 | .872 |
| Medium | .458 | .458 |
| Mixed | .074 | .074 |
| Large weights | .182 | .182 |
| Empty starts | .052 | .052 |
| Other even terms | 0 | .586 |
| Total | 10.636 | 12.545 |

The budget comparison is rational. Conditional on the estimates and their earlier dependencies, the remaining interval after the exact checks through 2675 is $2676\le n<1,572,864$. The conjecture has not been proved.
