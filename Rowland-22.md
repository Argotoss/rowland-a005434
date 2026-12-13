# A proposed cutoff of $2^{22}$

This continues the [23 draft](Rowland-23.md) on $2^{22}\le n<2^{23}$. The [calculation archive](Rowland-22-verification.zip) takes the completed 25 and 23 calculations, in that order. This remains an informal computer-assisted argument. It inherits the assumptions on the previous derivations, enumerations, upper transfers and arithmetic. The scalar estimates include ordinary floating point with slack. There is no Lean verification of this argument.

## Main terms and grid

In case three of the [signed renewal calculation](Rowland-27.md), refine only the plus side at $667\le t\le2000$ and $m\le36$. At a fixed seed let $j$ be the proper signed sum and $J=j+(-1)^t$. Rank the proper marks increasingly starting at zero. Of the $m$ coefficients $J+(-1)^q$ exactly $(m-j)/2$ use the minus sign. Against the nondecreasing cumulative multiplicities in $q$, a lower bound is obtained by placing these smaller coefficients last, by rearrangement. Now advance a positive coefficient by the lower bound $i$ and a negative one by the upper bound $\lfloor it/m\rfloor$ at rank $i$. In rank.py subtract the former signed estimate and retain the same alternating charge. All affected children are above 2000. Convolve with the original increments and propagate the difference by ordinary inheritance. The improvement at 65536 exceeds $.086C$. Apply the 24 high comparison in x22.py. The input cells and the first four doublings suffice, since $X=\lfloor(n-1)/8\rfloor<2^{20}$. The lower bound there exceeds 3.369. Thus use 10.107 for odd indices and retain 13.686 for even indices.

Use the 23 upper grid with 128 cells per doubling, 16 gap cap subdivisions per doubling above 64 and 32 pieces on the remaining chord. Keep last multiplicities two through seven in separate classes. With last multiplicity $v$ a strict cut has at most $m-v$ choices and remaining suffix below $t/(v+1)$ since it is less than the repeated gap. Revert to the general history after leaving such a class. The starting cells at 2000 have width eight. The new comparison extends to just below $2^{20}$, supplementing only the rare charge at divisor seven by the 23 calculation above this range. Start the supporting length grid at 128 and carry the low allowance through 256 in each lift.

The first nine Pascal doublings use upper seeds $(12,140,1913,35643,1370477,138660000)$ and the new constrained table. In particular use 325 and 7800 for the first two moments below $2000\cdot2^9$ by link.py, retaining previous allowances when larger. In pas0 use the separate integer ceilings of the normalized contributions in each doubling before summing. The argument for choosing a doubling is the upper length of the ancestor, after division by $2^k$. Use the [previous](Rowland-23.md) ratio functions with exponent 22, and the same derivative allowance 18 at the large arguments.

## Signed shell width

For the three shells keep the previous costs on constrained terminals. At an ordinary terminal $t=X+j$ write $\kappa=n+7-4i-8X\in[0,15]$. A mark contributes when $b\ge8j-\kappa$. For $j=1,2$ compare the sum on inherited marks with the full signed prefix at $\lfloor(t-1)/2\rfloor$. The cost of the missing marks at each parent is bounded by the larger number of even or odd positions in the excluded interval. Thus $17(5+9)=238$ suffices for the two slots, apart from the whole mark. From $j=3$ each contributing mark is at least nine and occurs in at most $b/8$ slots. Use the previous free alternation through depth 17 with width factor one.

For $s$ ending constrained define
$$
 E(y)=8\max_{0\le\kappa\le15}\sum_{j\ge3}\max_{0\le x\le y}
 \left|\sum_{s\le x,P}\sum_{b\in P,\ b\ge8j-\kappa}(-1)^b\right|.
$$
The summation over $P$ here includes only constrained endings at $s$. For $h\ge1$ later ordinary steps put $d=8-2^{-h},Y=\lfloor(n+7)/d\rfloor$. With $L$ the cumulative ordinary lift the bound is
$$
 (L^{h-1} E)(\lfloor(Y-1)/2\rfloor)/8.
$$
For $h=1$ the cutoff on $s$ may vary with the terminal slot, explaining the inner maximum. For $h>1$ fix the intervening ordinary lengths, drop the terminal restrictions after taking absolute values, then sum. In es3.py evaluate $E$ exactly through 666 by the running maxima of signed suffixes of the marked table. Supply the low part of each lift directly through 256. Divide by the grid length **after** lifting. From $Y B(Y)\le18 C(Y)$ the normalized charge is at most $18c(d)/16$ times the maximum ratio of the lift divided by length and by $C$ at divisor $2d$.

For larger $y$ use the smaller of the full length bound and the 23 removed-mark bound. Multiply the relative weights by $y$. For the removed marks the alternation allowance is $541C(\lceil y/3+1\rceil)$ in relative units by the 25 calculation, uniformly in the slot and smaller cutoff. Restore the low marks through 64 in this estimate. From 16000 through 600000 also take the minimum with the bound below before lifting.

Write $P_{j,k}$ for the absolute cumulative constrained moment $(m+1)^j$ lifted $k$ times and $V_{j,k}$ similarly with the factor $V$. Put $I_d A=A(2\lfloor y/d\rfloor+2)$ and $d_k=4-2^{-k}$. Use the following contributions to $E(y)/y$, rounding arguments up where needed. Each signed bound is uniform in the cutoff and threshold, and an absolute term can use the sum of mark lengths divided by $y$. Integrations over $u$ use the decreasing upper sum and binary recurrence as in 23.

* Rare endings cost half the rare first moment by the chord. A strict single from a constrained parent costs $P_{0,0}+2V_{0,0}/3$ at $y/1.5$ plus the average of $P_{1,0}+2V_{1,0}/3$ at $y/(1.5+i/8)$ for $0\le i<4$. The first slot is separate, then apply the chord to zero. The child relative weight is at most $1+2V/3$.
* For $s=4r+2u-q$ use $365C(\lceil y/3\rceil)$ for the intermediate mark by alternation in $u$. If an old mark was created freely $k<6$ ordinary steps before $r$, charge
$$
 \tfrac12\left(365C(y/d_{k+1}+2)+17\sum_{i=0}^k C(y/d_i+2)\right).
$$
For earlier $q$ use $q\le r/2^{k+1}$ and otherwise its endpoint depth $i$. With $u$ fixed the 23 alternation costs a multiple of $2^k C((y-2u)/(2d))$. Summing over $u$ costs at most $2^k(d/2) C(y/d+2)$ before using $b/y\le1/(2^kd)$.
* For an old mark traced to a constrained ancestor $k<6$ steps earlier, separate the endpoint choices of $q$ from proper choices at that ancestor and use the chord for the latter. Charge
$$
 2^{-k-2}\left(\sum_{i=0}^k I_{d_i} V_{0,k+1}
 +\tfrac14\sum_{j=0}^3 I_{d_k+2^{-k}j/4}V_{1,k+1}\right).
$$
Indeed $b/y$ uses $2^{-k}/d$ times the ancestor fraction and integration costs $d/4$. For six surviving steps use
$$
 2^{-9}\left(169\sum_{i<6} C(2y/d_i+2)+2610C(2y/d_6+2)\right)
$$
by the chord on all ancestor marks, since the ancestor length is below 4000.
* The whole mark has sign $(-1)^q$. At freely created $q$ use $17\cdot2^k d_k C(y/d_k+2)/2$ for each $k<6$ by the same alternation. At constrained depth zero use $.75 I_3P_{0,1}$ plus the average of $(d/4)I_dP_{1,1}$ at $d=3+j/4$ for $0\le j<4$. For $1\le k<6$ use $(d_k/4)I_{d_k}P_{1,k+1}$. Restore the empty ancestor by adding $y/2$ times the sum of the first six ordinary simplex bounds at $y/3$, starting at depth zero. For six surviving steps the 23 signed prefix argument with the arbitrary lower threshold gives
$$
 17C(y/2+2)+169(1+y/(256d_6))C(y/d_6).
$$
This uses the monotone main weight obtained by setting $q=0$ in the two cutoffs, with error at most $1+q/2$.

Use each nonnegative formula at the upper endpoint of the cell before normalizing. The three shells cost below 2.431 combined.

## Cyclic sums

Use the 23 deficit argument with the new upper grid. The five respective adverse bounds are 37, 39, 29, 42 and 51. The second kernel costs at most 17 at residue two and gives credit at least nine at residue four by the count lower bound of ten and the adjacent comparison. Thus use 46 jointly. Use 325 for the first moment in the displacement terms. The modulus-five calculation costs below 2.212. Apply the same deficit argument to translates and negatives of $(1,0,-1)$ modulo three, using the difference between the largest and smallest residue counts. Partial sums on strides one and two have magnitude at most one. The resulting absolute bound is $46C$.

For $p=4,7,8$ use the following functions on residues and respective ordered mark frequencies,
$$
 (1,0,-1,0),\ (2,1)\qquad
 (1,-1,0,0,0,-1,1),\ (4,2)\qquad
 (1,-1,0,0,-1,1,0,0),\ (4,2,1).
$$
For each translate sum the function at the weighted sum of marks over unrestricted ordered assignments, including repetitions, on every profile through a given length. The absolute value **after** summation is bounded in units of $C$ by 1730, 1730 and 11000 respectively.

For this check res.cpp computes the constrained contributions through 340. In the 26 enumeration split both excesses over one by their residues modulo $p$ and sum the two progressions with strides multiplied by $p$. Compute the mark histogram once on each such class. At four and eight the largest frequency gives opposite signs on opposite mark parities, hence a factor $J$. At eight the next frequency gives the two residue differences at distance two modulo four, with the final mark supplying the remaining cyclic differences. At seven just convolve the two histograms directly. Check the profile counts through 340 and the individual translated sums through 24 against direct ordered tuples by rcheck.py.

Above 340 charge constrained births by the second raw moment at four and seven, and $|J|(m+1)^2$ at eight by the parity pairing. Use the constrained seed entries through 2000, then the upper grid. Ordinary births propagate the signed sum on inherited marks. When any nonempty subset of labels chooses the new endpoint, the step of its sign pattern is the sum of those frequencies. Every interval sum has magnitude at most two, by inspection through a period. Thus for order $j$ the total ordinary endpoint allowance in absolute units through $y$ is
$$
 2\sum_{k<j}\binom jk Z_k(\lfloor(y-1)/2\rfloor)
$$
with $Z_k$ the cumulative raw moment of order $k$. Use the exact low recurrence and then the earlier affine averaging in rnew.py.

## Short pairs

For $(2,6),(3,6),(4,6)$ use frequencies $q=3,2,1$ with factors $2,2,1$ respectively. On $12s\le n-10$ use the exact signed patterns from 28. For $q=1,3$ these terms are nonnegative in aggregate at odd indices and cost at most $17c(12)$ before the factor at even ones. For $q=2$ use $46c(12)$. Outside that interval use the following bounds with $d_k=12-q2^{-k}$.

* At a constrained terminal charge the first moment at divisor $d_0$. For a constrained ancestor $1\le k<9$ ordinary steps earlier use the relative weight lifted $k-1$ times at divisor $2d_k$ with multiplier $(20q/12)2^{-k} c(d_k)$. Indeed the number of terminal slots is at most $(qb+48)/12$ for a mark $b$. The variable part follows as for the signed shells using the absolute weight. After nine steps use 60 for the all-profile weight. For the constant part of the width reserve the first four slots once across all inherited marks, costing at most $48\cdot20\cdot365 c(11.99)/2^{22}$. Beyond those slots the width is at most $qb/12$.
* For freely created marks at depth $k<9$ take the earlier interval bound $40\cdot17\cdot2^k c(2d_k)$. At positive depths it can be multiplied by the smaller of one and $20(q2^{-k}/12+48/2^{22})$. The terminal interval is restricted by $12s>n-10$ and $d_ks\le n+13$. Apply the previous shift-free propagation to the last length and use the upper derivative comparison at half the terminal budget.

These three costs are below .330, .274 and .012 at odd indices. Keep .138 for $(2,7)$ by the previous estimate. At $(2,8),(4,8)$ retain the 23 argument through depth nine. For either parity the frequency-one case has mean zero. When only the heavier mark is newly created the mean reverses at even indices, so allow a further
$$
 1.5\cdot17\sum_{k=0}^8 c(16-h2^{-k})
$$
for $h=4,2$ by the signed prefix at the earlier parent and ordinary propagation. For $h=2$ group the constant palindrome with the two-letter case. Survivors now use 1913 by the low data. The odd bounds are .692 and .308. The other short pairs in com.py cost below .450.

For $(7,14),(8,16)$ subtract the principal term on **all** profiles at length $s$,
$$
 g(N+w)(N-4xs)_+/(2x),
$$
where $N=n+13$, $w$ is the weighted sum of marks and $g$ is the period-seven or period-eight function above. This costs $1730c(14)$ or $11000c(16)$ by integration. Trace back through seven ordinary steps. At constrained ancestors use the error $3+w/(2x)$ with $d=4x-(x-1)2^{-k}$. As in 24, keep the displacement inside the positive part for the convex option. The two bounds for the displacement use the lifted relative weight times $(m+1)^{j-1}$, at divisor $d$ with multiplier $(x-1)2^{-k}10c(d/2)/(2x)$, or after one more lift at divisor $d/2$ with multiplier $(d/(4x))c(d/2)$. In the survivor term use the appropriate Pascal moment and the chord bound of half the raw moment for the relative weight.

At recent ordinary marks charge both the original kernel and the subtracted term. For fixed older increment the former costs at most eight by the [30 argument](Rowland-30.md). For the latter write the continuous multiplier as an integral of interval indicators, at most two per slice by the cyclic sums along a nonempty subset of frequencies. For either comparison the shift-free propagation of the [26 calculation](Rowland-26.md) applies, integrating from zero in the older increment. Use $17,325,7800$ for the raw parent moments. The total costs are below .450 and .903.

For even indices with preceding weight four in the weight-one term use the coefficient of $(1-z^6)/(1-z^4)$ at $n/2+2-8s+2b+c$. The full period-four function applies through $16s\le n-16$. The unrestricted pair again includes the constant shape. Use $1730c(16)$ for the full initial interval. Outside it trace six ordinary steps as in the other pairs. Recent marks cost at most six per progression by the interval sums and initial exceptions. For survivors use the width factor $20(1-d/16+.00001)$ at $d=16-6/64$. The total is below .152.

## Other terms

For single weights nine through 32 keep the distinct labels of the canonical words. At an ordinary endpoint at most one such label can be newly created. In inner() take the previous assignment estimate at a constrained ancestor and the unmarked bound if there are no remaining labels. At depth seven use the raw moment and allow this option also from depth five, selecting Pascal bounds by the maximum ancestor length. At each earlier depth recurse on all old marks or one new mark. Preserve the length deficit from the choices already made.

For a new mark of frequency $r$ at depth zero with $\gcd(r,x)\mid12$ keep the earlier bounded kernel. At positive depth $k$ under the same condition, fix the old profile, older assigned letters and later ordinary lengths. The varying endpoint belongs to an interval. Within each degree pair separated by 12 either both congruences are insoluble or each selects one residue modulo $x/\gcd(r,x)$. The extreme cutoffs differ by $12/r$, giving discrepancy at most $1+\lceil12\gcd(r,x)/(rx)\rceil\le3$. The two pairs together cost at most six. Keep injectivity until taking this bound. With current length coefficient $e$ and $j$ remaining marks, the resulting estimate is $6\cdot2^k A_{j-1} c(2e)$. The total through 32 is below .422. Above 32 use the earlier .011 plus .001 for long runs, evaluated on 64 cells.

In the medium calculation separate $(8,32)$ with frequencies $(16,4,2,1)$ and $(8,24)$ with $(12,2,1)$. Use the previous integrated assignment bound with the same Pascal option through depth seven. Allow every subset of labels to use an ordinary endpoint here, since labels in different groups can coincide. The two bounds are .149 and .091. The remaining cases cost below .056. In the mixed calculation extend the integrated or half-split comparison through preceding weight 512 where the order permits. This gives .091. The polynomial cost is below .314.

For the newest weights use the [normalized count](Rowland-normalized.md) with 32 subdivisions per doubling, exact cap through 64 gaps and eighths thereafter, slack $\lfloor i/18\rfloor$, and 22 doublings. For a nonempty starting profile $x\le(2^{23}+13)/2-1$ so the largest required lower log index is 704. Use upward binary64 counts. The log increment for a rational growth factor is computed after extracting powers of two, comparing the remaining mantissa to $\lceil 2^{60+j/32}\rceil/2^{60}$ by integers. This gives a lower increment. logs.py uses exact 32nd powers for the ceiling tests.

Record trailing single runs through eight, or the last repeated multiplicity capped at eight. At $d$ trailing singles allocate one slot at $(2/3)^j$ for $2\le j<d$ before the remaining chord at $\min(1/2,(2/3)^d)$. For a repeated multiplicity $r$ use at most $m-r$ slots with initial fraction $1/(1+r)$. In each case round the remaining rank down in eighths and use its actual left rank within that bin. Indeed apply convexity to the complete positional suffix list augmented by the fictitious last unit gap. After $a$ single slots the next cut is at least $a+2$, or at least $r+1$ for the repeated case, so the remaining chord denominator is at most the number of slots used in tight.cpp. For a new multiplicity at least eight just use half. Use exact multiplicities through 31 and eighths of doublings thereafter. The check gives .169 per negative degree and 52 at the smaller targets starting at $2^{19}$, using also the previous bounds. Thus reserve .021 for $13\cdot52 c(16)$ and the earlier short empty-parent terms.

## Accounting

The additional empty-ancestor allowance from 23 is below .058 by tally.py with $Y=2^{20}+100$. Use $2^{40}P_6$ as before, covering the single branches through depth six as well. The two special medium terms have at most four marks and seven lifts. Together with the special long terms and the previous two period-eight pairs they fit $2^{18}P_8$. In these additional branches the ancestor has only the zero mark, with at most nine endpoint choices per label. The whole shell mark through four steps from zero also fits the first allowance.

The odd sum is 9.752. At even indices the extra costs are .046, .152, .080 and .107, giving 10.137. These are below 10.107 and 13.686 respectively. Subject to the earlier dependencies this leaves $2020\le n<2^{22}$. The all-length statement remains open.
