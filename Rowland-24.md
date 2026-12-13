# A proposed cutoff of $2^{24}$

This is an informal computer-assisted continuation of [the preceding draft](Rowland-25.md) for $2^{24}\le n<2^{25}$. Keep its hypotheses and notation. The [calculation files](Rowland-24-verification.zip) use a completed 25 calculation as the argument to run.sh. The estimates still rely on the earlier combinatorics, enumerations and numerical arithmetic. In particular the real-valued scalar comparisons here have slack but are not certified interval calculations.

## Main terms

Keep the grouping at depth zero in the 25 calculation and the restriction on omitted direct losses to classes 2 through 5. For plus at depth $1\le h\le8$, replace the uniform worst-case advance for proper marks by the chord bound $q_i\le it/m$ for $0\le i<m$, rounding the fraction up over eighths. Thus for each $u=1/8,2/8,\ldots,1$ take one eighth of the proper charge with $Z=(Y-\lfloor (D-u)t\rfloor)_+$. The increasing rank bound follows by coupling $i/m$ with a uniform variable on $[i/m,(i+1)/m]$. The sum of the $m$ proper-mark errors at a profile is bounded this way separately in the count and negative-part channels.

In the notation of the 25 draft use $AZ^r+r(D-2)M_* Z^{r-1}$ for that numerator, with $M_*$ the sum of $m$ over eligible constrained parents through depth seven, bounded by the full $M$ at depth eight. The whole-mark term uses $u=1$ and numerator $r((D-2)c+2(M+c)) Z^{r-1}$ since each odd terminal base costs at most $m+2$. Use zero at $Z=0$. The averaging calculation in xb.py and xplus.py gives a lower bound 3.122 for plus. Keep 4.562 for minus.

## Shells and modulus five

Use the previous convex comparisons for $C(n/d+100)$ and $(n+20)C(n/d+100)$ with 64 subdivisions. For the lifted moment ratios take the maximum on all intersecting cells, including the cell just before $2^{24}/d$ and reaching $(2^{25}+13)/d+4$. One may enlarge a threshold to $\lceil (n+13)/d\rceil+2$ before applying this comparison. The first-derivative allowance is 19 up to $(n+7)/7+2$. The guards on $V$ and $(m+1)V$ for all profiles are 46 and 1650 starting at $2^{19}$ by guard.py.

For the strict single ending from a constrained parent of length $r$ with $m\ge2$ gaps and largest gap $a$, order the admissible suffixes $q_k$ decreasingly. The first is less than $a$. It is also at most $(r-a)(m-2)/(m-1)$ by the chord on older gaps, since the latest cut would repeat $a$. Maximizing the smaller bound gives $q_1\le r(m-2)/(2m-3)$. By convexity from this first cut down to zero, skipping forbidden choices,
$$
 q_k\le r(m-1-k)/(2m-3),\qquad 1\le k\le m-1.
$$
Write $D=2m-3$, $x=((n+7)/r-10.5)/3.5$. For a whole child mark one needs $7(2r-q_k)\le n+7$, hence $2k-1\le Dx$. Every proper child mark is at most $r$, hence requires $2k-1\le D(7x-1)/8$. These bounds allow at most $(m+1)^2x$ choices with marks for $0\le x\le1$. Indeed the whole count alone is at most $Dx$. Once $x\ge(1+8/D)/7$, compare
$$
 (1+Dx)/2+(m+1)(1+D(7x-1)/8)/2
$$
with $(m+1)^2x$ at that threshold and at one, when the threshold is at most one. For $x>1$ just use $(m-1)(m+2)$. This justifies charging the second moment uniformly over coefficients from 10.5 to 14, rounded down in twelfths in shell3.py.

For ordinary endings charge all inherited marks at the first ten integer terminal lengths above $X$, using 490 for the first moment at the parent. Whole free marks stay in the alternating term. The cost per shell of these ten slots is at most $1.02\cdot19\cdot80\cdot490/2^{24}$ by the adjacent bound. Outside them only marks $b>64$ can occur and the remaining number of slots is at most $b/8$. Use depths through 16 by $2^h64<(n+7)/7$. For removed marks and free alternation take the entire interval with the earlier width factor replaced by 1.25. For the length-weighted bound without removals or alternation count only the remaining slots. Equivalently for the alternated families take the signed sum on the entire interval and omit them from the initial absolute charge, retaining its upper budget.

Use the 25 cancellation from lengths 65 onward for the intermediate and eligible whole marks. Through 666 use the exact constrained proper mark table plus whole marks. From 667 through 2000 use $(m+1)/2$ for the full weight. In both ranges subtract only guaranteed contributions at $s=3t+2u$ from $q=t$, namely at least one half for the intermediate mark and one for the whole mark when $t$ ends ordinarily. Above 2000 use the existing vest calculation.

In the [modulus-five correction](Rowland-40.md) take small marks through 128. For a mark at a constrained ancestor of length $t>0$ with $h$ ordinary steps to $s$, put $d=20-4/2^h$. Convexity yields
$$
 (n-20s+4b)_+-(n-20s)_+\le (b/t)(n-ds)_+ .
$$
Thus the correction with divisor ten costs at most a further ordinary lift of the relative weight with coefficient $d/2$ and factor $d/20\le1$ by the binary recurrence. Take the smaller of this and the old width estimate at each depth. The totals are below 2.766 for the three shells and 2.039 for modulus five.

## Counting assignments

For $j$ ordered marks at a profile of length $t$ use the split at half in [the 26 calculation](Rowland-26.md). For constrained endings cpow.cpp keeps the mixed moments of $m+1$ and the upper count of marks above half, while vm.cpp keeps the weighted sums $V(m+1)^{j-1}$. On all births allp.cpp keeps both kinds through order eleven. Seed bounds through 2000 use the raw moment of the combined order. The transfers are those of the earlier compact grid.

If all marks are at or below half, put $\beta=\sum_i q_i b_i/(t\sum_i q_i)$ for positive frequencies $q_i$, setting it to zero at the root. Either use half for every mark or split at any $0<u<1/2$. For $\beta\le u$ use the total deficiency $(1-u)t\sum_i q_i$ and the full moment of order $j$. For $\beta>u$ keep the half deficiency and charge $V(m+1)^{j-1}/u$. Indeed summing $\beta$ over all unrestricted assignments gives exactly $V(m+1)^{j-1}$ for $t>0$. This also works with lower bounds for the frequencies, using the same lower bounds in the criterion and the charge, since each deficiency is nonnegative.

For a constrained ancestor $k$ ordinary steps before $s$ use $t\le 2^{-k}s$. A baseline coefficient $d$ on $s$ with mark deficiencies gains $(1-2^{-k})\sum_i q_i$ before applying these bounds, and the remaining gains are scaled by $2^{-k}$. In short.py take the smaller of the ordinary raw bound, the chord estimate in eighths and the half split with $u=.1,.2,.3$ through order five. Apply $k$ ordinary lifts plus one for integrated bounds. Use thresholds at most $n/d'+1.625$ before integration and $n/d'+3.625$ after it, with $d'$ the final coefficient, enlarging to at least $\lfloor n/d'\rfloor$ if needed. The short grid searches allow ten extra units. In the previous $c_d$ take $l=24$ and replace $d>112$ by 112 only in the comparison count. The lowest logarithmic argument is above 17.19, so the 1.01 allowance and derivative slope .9 still apply. For the polynomial terms use the actual divisors and the convex comparison on 32 intervals.

After six ordinary steps the remaining ancestor length is below $2000\cdot 2^7$. The Pascal bounds through seven doublings in pas.py are
$$
 (16,310,7600,493000,211000000,367000000000).
$$
Keep the earlier sixth and fifth doubling bounds 300 and 6100 at the smaller arguments. For even indices in $(2,6),(4,6)$ use the exact alternating pattern on $12s\le n-10$ with the absolute cumulative signed sum at most $17C$. This follows from the earlier two signs and the raw count for arguments from 1000, and the direct check below. Keep the same difference estimate outside as for odd indices.

## The two long kernels

At $(7,14)$ with both marks surviving six steps, put $R=N-28s$, $w=4b+2c$. The signed coefficient has the sign at residue $R+w$ in the list $(1,-1,0,0,0,-1,1)$, with magnitude $(1+\lfloor (R+w-21-j)/14\rfloor)_+$ for the matching shift $j=0,1,12,13$ and zero for no match. Use the same sign times $(R-14)_+/14$ as principal term. The error is at most $2+w/14$, since the residual constant shift after removing 14 lies between 7 and 20 and the positive-part map is nonexpanding. It is supported on $ds\le N$ for $d=28-6/64$.

For each translate of this sign function bound the absolute cumulative signed sum over the two ordered marks. At ordinary births inherited terms propagate by the binary recurrence. Terms involving the new endpoint have stride 2, 4 or 6 modulo seven. All interval sums have magnitude at most two, giving twice the count plus four times the first moment at the half argument. At constrained births charge the second raw moment. The exact low recurrence followed by the upper grid averaging in pairbound.py gives $2700 C$ through 20000, checking every cell. The largest needed ancestor argument is at most $(2^{25}+13)/(64d)<18800$. The principal term thus costs $2700c_{14}$ by six ordinary lifts and integration. The remaining cost for survivors is at most
$$
 6100(2c_d+(6/64)(10/14)c_{d/2})
$$
by $Y C(Y)\le10 C(2Y)$ at the upper budget. Use the preceding constrained charge and the 26 integrated recent-mark argument with slope 14 for the other terms. This gives less than .400.

At $(8,16)$ for constrained ancestors at depth $k<8$ keep the 25 principal term. Bound the floor error by three after keeping the displacement $w=4b+2c+b'$ inside the positive part. Put $d=32-7/2^k$. For $t>0$ the difference of positive parts is bounded by
$$
 \frac{w}{7t}(N-ds)_+
$$
by the same convexity argument. It vanishes at the root. Summing the fraction over assignments gives $V(m+1)^2$. Integrate by a further lift at coefficient $d/2$ with factor $d/32$. At each depth take the smaller of this and the old displacement bound. At depth eight the ancestor is below $2000\cdot 2^2$, so use 146000 and 20300 from the earlier Pascal calculation. Here again the doubling multiplier can be taken as ten by $U$. The total is below 1.116.

## Remaining weights

Use 64 equal cells, $b$ the next grid point plus 12, and the denominator at the left endpoint. Apply the all-birth rule above with $u=1/3,1/5,1/10$ and the earlier integrated sum over integer thresholds in big.py. Use exact lists for $x=8$ with $8\mid y$ at preceding weights two through eight and for all $2\le x\le8$ at preceding weights nine through fifteen. Their combined cost is below .261 in medium.py.

For preceding weights at least 16 let $\alpha=2x-r$ for $x=5,7,8$ and $\alpha=x+1$ for divisors of twelve, as in the 25 argument. For $x=5$ an extra old slot may be filled with the whole mark. With $d=x+1+\alpha h$ and nonempty initial profile the two increments require
$$
 s\le \lfloor (b-x-\alpha h)/d\rfloor,\qquad
 u_{\rm old}\le \lfloor(b-x-d)/(\alpha h)\rfloor .
$$
For the nondivisors there is at most one negative shift for each fixed older increment. Use the old bound with this restriction and take the smaller integrated estimate at $h\le128$ and order at most eleven. Use the bounded kernel at the divisors. Include $16b^2(b+1)^3$ for empty profiles. The result is below .057.

The newest-weight tail is below .022 per negative degree. At smaller targets from $2^{21}$ use 15 by tail.py and the earlier estimates. The earlier polynomial and empty-profile remainder is therefore covered by $195c_{16}+2^{50}N/C_0<.004$.

## Totals and limitations

The other short charges are below 1.892 and 2.942, the singles below .378 plus .005 for long runs, the polynomial contribution below .149 and the extra even contribution below 1.587. The combined upper bounds are 9.111 and 11.748 against 9.366 and 13.686. Subject to the earlier arguments and the computational assumptions, this would leave $2020\le n<2^{24}$ open. The original statement has no completed Lean proof here.
