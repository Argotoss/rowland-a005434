# A proposed cutoff of $2^{23}$

This continues the [24 draft](Rowland-24.md) for $2^{23}\le n<2^{24}$. The assumptions and notation are unchanged. The [calculation files](Rowland-23-verification.zip) use a completed 25 calculation as the argument to run.sh in a fresh directory. This is a working mathematical argument using computer estimates. It depends on all earlier enumerations, the correctness of the upper transfers, and arithmetic including non-certified scalar comparisons.

## Upper comparisons

For the short sums use the midpoint supporting line and chord comparison on 96 intervals in real.py. For an interval $[a,b]$ take the lower supporting line of the convex interpolation of $C$ at $\lfloor(a+b)/16\rfloor-1$, with the backward slope, at arguments $n/8-1$. Rounding down the endpoint arguments only lowers the chord of this line. Use upper values at $\lceil(n+13)/d\rceil+5$ at the endpoints. Write $c(d)$ for the resulting ratio bound with denominator $C_0$. For shells and polynomial costs keep the previous shift of 100 on 64 and 32 subdivisions respectively. Write $nc(d)$ for the comparison with the extra numerator factor $n+20$. Use 18 for the upper logarithmic derivative at the large budgets through $(n+7)/7+2$ by the earlier comparison.

Use the 25 constrained calculation with the following refinements. Keep the cap exact through 64 gaps and in eighths of each doubling after that, with slack $\lfloor2i/64\rfloor$ at cell $i$. Use 24 chord subdivisions. For seeds with $m$ gaps and $d$ trailing ordinary steps the sum of relative proper lengths is bounded by the smaller of
$$
 (m-1)/2,\qquad 1+2^{-d}((m+1-d)/2-2).
$$
This follows by the chord and iteration of $w'\le(1+w)/2$, also valid for an initial ordinary step from zero. The exceptional subtraction for a seed consisting of one repeated run applies to strict transfers only. Retain the full signed upper weight on the other profiles when making this subtraction.

For multiplicity $v\ge8$ separate the new gap $p\le96$. Count empty parents directly. For a nonempty parent of length $t$ one has $t\le\min(2p-2,y-8p)$ at the last value $y$ in the cell. Indeed a strict overlap is below the previous gap, itself below $p$. At most the cell width divided by $p$, rounded up, many multiplicities are possible per parent. For $p\ge97$ split $v$ into eighths of doublings $[a,b]$, capping $b$ by $\lfloor y/97\rfloor$. Use $t\le\min(2y/(2+a),y-97a)$ with the previous multiplicity estimate. At the child use the proper chord and $|J|\le m+1$ with its new gap cap, and at most $v+1$ marks above half.

The constrained program grid.cpp gives the removed-mark column through $2^{22}-1$. The second program multi.cpp through $2^{21}-1$ uses the earlier columns 0 through 9 and adds mixed powers through order six in columns 10 through 37. Columns 38 through 43 use the full relative weight $V$ times $(m+1)^j$, $0\le j\le5$. Columns 44 through 49 use $|J|$ in its place, transporting the earlier absolute bound with an increase of $v$. The all-birth calculation all.cpp goes through $2^{20}-1$. The first Pascal doubling gives a raw second moment below $2610 C$ through 3999. Below $2000\cdot2^{10}$ retain the earlier 365 and 9800 for the first two moments. The all-profile sum of $V$ is below $60C$ through $2^{21}-1$ since the constrained ratio is below 11 by safety.py, and a new ordinary endpoint contributes at most one plus half the old weight. Sum the geometric bound $2(17+11)$.

## Joint periodic costs

At residue $r=n\bmod 5$ the sign on $b$ in the [earlier calculation](Rowland-40.md) is $g_r(b)=(1,-1,-1,1,0)_{r-2-b\bmod5}$. Track an upper bound on the cumulative sum of **minus** this sign separately for each residue. For absolute estimates also allow either sign. Keep the exact computation through 666 and the uniform constrained credit through 2000 from the [25 calculation](Rowland-25.md). For the additional credit use $X=\sum_b(1-g(b))$ for either signed translate. Let $A_j$ and $I_j$ be cumulative sums of $m^j$ and $m^jX$, respectively, for $0\le j\le5$. Initialize $A$ exactly through 2000. For $I_0$ subtract the absolute signed upper bound from the first raw mark moment and take the positive part. For $j>0$ first allow two units at the empty profile. Allocate the remaining lower mass to smallest $m$ with capacity $2(m+1)$ per profile, stopping at 36 and using 37 for the entire remainder. Take running maxima of lower bounds.

Extend through $H=65536$. Ordinary births at $y$ inherit both arrays at $\lfloor(y-1)/2\rfloor$ with binomial shift $m\mapsto m+1$. For the new mark add to $I$ the corresponding shifted count two steps late, beginning at 2003. This is a cumulative bound since over any interval of $w$ choices the deficit is at least $(w-2)_+$. For the constrained children $4t+2u-q$ use only even upper endpoints $y>2000$. The old statistics from $q=t$ and all proper $q$ give at least the following cumulative increments before the binomial shift $m\mapsto m+2$ for either array $L$,
$$
 L_j(\lfloor(y-2)/3\rfloor)+L_{j+1}(\lfloor(y-2)/4\rfloor).
$$
Omit the last term above order five. This follows by counting positive increments between two even endpoints as in the 25 argument. For proper marks the minimum occurs at zero. Add twice the shifted count for the two new marks four steps late, beginning at 2006, by the deficit $(2w-4)_+$. For odd upper endpoints keep the preceding even constrained credit. Above $H$ extend the four needed ratios from $[H/2,H]$ by ordinary inheritance alone. Use the complete blocks of the 25 calculation. The check mod5.py compares the credited sums with the direct cumulative recurrence through $H-1$ and gives upper ratios
$$
 (44,46,35,49,58)
$$
in residue order, including all small arguments. The high grid uses the credit at the left endpoint divided by the right denominator and includes 650 cells, enough for $(2^{24}+13)/10+5$.

For $(x,y)=(4,5)$ the extra coefficient at $n+4-10s$ is that of $(1-z)(1+z^4+z^8)/(1-z^5)$. Negativity occurs only for $r=2$, costing at most $17C(n/10+5)$. For $r=4$ it is positive through $s\le(n-4)/10$ and nonnegative elsewhere. This gives credit at least $6C(n/10+5)$ by the earlier count lower bound $10C$ from 1000 onward and the adjacent comparison. The count bound follows from the exact ratios on 1000 through 2000 and ordinary inheritance. Thus the joint upper allowance is 52 in units of $C(n/10+5)$. Remove the previous separate charge above .451 from short.py and save at least .16 from the 58 in shell.py.

## Shells

For the ordinary terminals keep the 24 calculation through depth 15, using the new removed-mark data in the second alternative. For the final free alternation separate depth one from depths two through fifteen, giving
$$
 17c(14)+17\frac{1.25}{16}\big(nc(30)/7.5+14nc(31)/7.75\big).
$$
For the modulus-five correction use the full weight in column 38. The last free term is bounded by $.85nc(32)+14(17\cdot .8/18)nc(36)$. Indeed at the whole mark the difference of the two positive parts divided by ten has interval superlevel sets with height at most $.4Y$ for $Y=n/16$. The periodic partial sum costs at most two and ordinary counts are increasing, giving $.8Y\cdot17C(Y/2)$. At proper marks take $Y=n/18$ and use the shift-free propagation in the [28 calculation](Rowland-28.md).

At a constrained shell terminal $s=4r+2u-q$ retain the charge for the intermediate mark. For an old mark $b$ use $n\le8s\le n+7+b$. If $b=r$ was just created ordinarily, fix $u$, the preceding profile, and $q$ there or $q=r$. Alternation over an interval in $r$ costs at most $507nc(46)/16$ in total, since $23r\le n+7$, $16u\le n+7$ and $490+17=507$.

If $b$ was created freely $k=1,\ldots,5$ ordinary steps before $r$, fix the next length $v$, all later lengths, and $u$. For $q$ earlier than $b$ use 490, and for $q=b$ or later use $17(k+1)$. In each case the restrictions on $b$ give an interval. Alternation thus costs at most the corresponding factor times $B(\lfloor(v-1)/2\rfloor)$. Summation through $r\le Y=(n+7)/23$ costs at most $2^k C(Y/2)$ before that factor by shift-free propagation. For the fixed lengths the union of possible $u$ has size at most $(9Y2^{-k}+23)/16\le10Y2^{-k}/16$, allowing also for $q=b$ varying with the mark. This gives the quantity $E$ in shell.py.

Otherwise use the width $(b+23)/16$ for each assignment. For the linear part use the constrained relative weight $V$ times $(m+1)^j$, lifted through $k$ ordinary steps and taken at divisor $d$, denoting its ratio bound by $U_{j,k}(d)$. At depth zero all choices of $q$ use divisor 23. At positive depths use 23 for $q=r$ and 27 for the $m+k$ proper choices. For six surviving steps use $V\le(m+1)/2$ on the nonempty ancestor. Thus the terms multiplied by $nc(23)/(16\cdot23)$ and $nc(27)/(16\cdot27)$ are respectively
$$
 U_{1,0}(23)+\sum_{k=1}^5 2^{-k}U_{0,k}(23)+365/128,
$$
$$
 \sum_{k=1}^5 2^{-k}(U_{1,k}(27)+(k-1)U_{0,k}(27))+(9800+5\cdot365)/128 .
$$
For the constant part retain the previous raw moments.

For the whole shell mark the sign is $(-1)^q$. Trace $q$ back up to five ordinary steps. Write $d_k=14-3.5\cdot2^{-k}$ and $D=2d_5$. At a constrained ancestor use the first raw mark moment lifted $k+1$ times with the last lift for the integration, at divisor $d_k$ and multiplier $d_k/14$, since $7s\le n+7$. At a freely created mark fix $u$ and alternate as before, giving
$$
 17nc(42)/14+\sum_{k=1}^4 17\cdot2^k nc(4d_k)/14.
$$
For five surviving steps let $X$ be the lower shell cutoff and $Y=\lfloor(n+7-4i)/7\rfloor$. Replace the count of $u$ by $((Y-4r)_+-(X-4r)_+)/2$. This nonincreasing weight costs at most $17c(14)$ by the absolute signed prefix estimate, ordinary inheritance and integration. The error is at most $1+q/2$ on $r\le(n+7)/D$, with $q\le r/32$. Use $V\le(m+1)/2$ at the ancestor as above. The three shells cost below 2.587 and the modulus-five estimate before the joint saving costs below 2.044.

## Odd indices at period eight

For $(x,y)=(2,8),(4,8)$ use marks $b,c$ with frequencies $h,1$ for $h=4,2$, respectively. At $x=4$ the constant and two-letter shapes together permit equal letters. The arguments are $n+3-16s+hb+c$ and $n+1-16s+hb+c$. The full kernel periods are
$$
 (2,-2,2,-2,1,-1,1,-1),\qquad (2,-2,0,0,1,-1,0,0).
$$
Trace through nine ordinary steps. If a constrained ancestor is met before either mark is created, charge twice the old assignment bound. With both marks surviving use 2610 for the second raw moment. Otherwise vary the latest selected freely created length, fixing the next and all subsequent lengths when present. When the frequency-one mark was created there the slope is odd, so the complete-period mean is zero, including the case of equal marks.

When only $b$ was created there, use $16s-hb\le n-12$ first. The means for odd $n$ are $1.5(-1)^c$ and $.75(-1)^c$. Their total is nonnegative by the earlier signed prefix bound through $\lfloor(b-1)/2\rfloor$, since this restriction is independent of the old profile and $c$. On these progressions the remaining interval error costs at most 40 per assignment, including the short initial segment where applicable. Propagate as before. If $i$ ordinary steps separate the new mark from $s$, use divisor $2(16-(h+1)2^{-i})$ with factor $2^i$, and the parent moments 365 and 17.

The remaining strip for the latter case has at most $4+c/(16-h)$ terminal lengths if $i=0$ and $4+c/16$ otherwise. The length $r$ before creating $b$ satisfies $r\le2^{-i-1}s$. Sum the linear width using $rV$ at $r$, and the constant part by the first moment. Writing $g=16-(h+1/2)2^{-i}$, the charge including the kernel maximum is at most
$$
 2\left(\frac{18\cdot2^{-i-1}\cdot60}{16-h\mathbf1_{i=0}} c(g)+4\cdot365c(2g)\right)
$$
by the upper derivative comparison at the terminal budget. The odd bounds become .449 and .182, replacing charges exceeding .790 and .624.

## Boundary allowances and totals

The cumulative constrained table starts at one, so explicitly allow for a possible empty ancestor in the short estimates here and in the preceding calculations using this convention. For $k$ ordinary steps starting at zero, including an extra lift when used for integration, the unit-box bound is $P_k(Y)=Y^k/(k!2^{k(k-1)/2})$. Take $Y=2^{21}+100$. For at most five ordinary steps and one integration use $2^{40}P_6(Y)$. There are 5638 short pair and 5744 single patterns before exclusions. Even allowing six labels, at most six choices per label, a kernel cost of twelve and factors of two for duplicate charges and single variants fits this allowance. For the longer special cases use $2^{18}P_8(Y)$ since the only extra constrained depths are through eight for the two pairs with two marks and through seven with integration for the triple. Their multipliers are at most a few units per assignment. A survivor ending in a raw all-profile bound already includes zero. A zero ancestor has only the zero mark and gives zero relative weight. These two allowances together are below $.001 C_0$ by tally.py and decrease at the larger exponents by the earlier lower growth comparison. The separate earlier empty-parent allowance remains in force.

For $(7,14)$ and $(8,16)$ use the 24 method with the new grids. In the latter calculation the surviving ancestor is below 4000, so use 79000 and 12500 from the first doubling. The charges are below .618 and .834. The other short pairs before replacements cost below 2.861 and 4.273. Singles cost below .561 plus .030 for long runs, polynomial terms .207 and the other even terms 2.095. The two preceding-weight calculations cost below .255 and .358. Use .115 for the two negative degrees of the newest-weight tail and .016 for the rest, using 56 at the smaller arguments from $2^{20}$ and the earlier bounds.

After all replacements the totals including the empty-ancestor allowance are below 9.093 and 13.383 against 9.366 and 13.686. Subject to the earlier dependencies this leaves $2020\le n<2^{23}$. The original statement remains unproved.
