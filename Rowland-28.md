# A proposed cutoff of $2^{28}$

This is an informal computer-assisted continuation of [the preceding draft](Rowland-30.md). Retain its assumptions, $N=n+13$, $X=\lfloor(n-1)/8\rfloor$, $C_0=C(X)$, $l=\lfloor\log_2 n\rfloor$. Here $28\le l\le29$. The main terms are at least 4.713 and 6.45 in units of $C_0$ for odd and even indices respectively. Files are in [the verification archive](Rowland-28-verification.zip).

## A shorter transport calculation

Use the [earlier upper-count argument](Rowland-uniform-prefix.md) starting directly at $T=2000$. The input has one row for each gap count $m$ and the number of trailing ordinary steps capped at five, after summing out the signed statistic. Include the empty root once. Propagate only runs whose final length exceeds $T$ at the first crossing. As before a profile can occur as a parent regardless of its last run. Descendants begin with a new run, so an extension of an existing run is counted from its beginning.

In compact2.cpp, grid points $X_i$ start at 2000, 2016, 2032 and continue at 2048 with 64 equal cells per doubling through $2^{30}$. Cells include their left endpoint. Track an upper count and the weight $V(P)=\sum_{b\in P} b/t$ at length $t$, zero at the root. Use $2+(m+1)/2^d$ initially for $d$ known ordinary steps. Update per child by $V\mapsto v+kV/(k+v)$ on a run of multiplicity $v$, taking $k=1$ for free and $k=2$ for strict. These inequalities follow by length growth. The first six columns bound the direct cumulative births of constrained endings above $T$, weighted by $(m+1)^j$, $0\le j\le5$. Column 6 in zero-based indexing weights by $V$. Column 9 weights by $m+1$ except that strict singles and free doubles are omitted.

Gap caps through 32 are exact. Larger keys use four subdivisions per doubling, with a decoded cap given by adding $\lfloor2i/64\rfloor$ at cell $i$. At the first cell of a birth round up after subtracting this offset, with key at least 33 in this case. Later points on a ramp have at least the same decoded cap. For $1\le v\le7$ use the same upper ramps, endpoint interpolation for free rows and left-endpoint atoms for strict rows as in the earlier transfer. In particular at integer threshold $Y$ the number of free choices is at most
$$
 (Y-\max(T,(v+1)t))_+/v + [v>1,\ (v+1)t<T,\ Y>T].
$$
There is no parity splitting. Nonseed parents have $t\ge T$ in the transport, so the ramp is convex decreasing in their length. Split a uniform source cell equally between its ends for this ramp, and split the outgoing start by linear interpolation. This upper comparison works for each source before merging, since its gap cap holds on both pieces and its history label does not change between them.

History 0 gives no information. Labels 1 through 7 give a lower bound on consecutive single runs and 8 through 12 give one through five consecutive ordinary steps. Labels 13 and 14 mean a pure run and at least eight final equal gaps respectively. Suppress strict edges from pure runs, including the single pure row member at seed $m\ge2$ when $m\mid t$ and $d=0$. A strict choice has suffix $b<t/2$, and with $q$ known final equal gaps has $b<t/(q+1)$. In fact $b$ is less than the last gap, which is present at least $q$ times before the suffix. Allow $m-q$ slots, with $q=8$ at label 14 and one otherwise. If $r$ recent single runs are known, after $i$ cuts use $(2/3)^{\min(i,r)}t$ as an upper suffix bound, changing $2/3$ to $1/2$ when ordinary. Take the smaller of this and the first bound. Starting at cut $\max(2,r)$ group the remaining slots by eighths of the chord to zero as in [the earlier low calculation](Rowland-cumulative.md). For seeds also take the chord from the first qualifying slot with bound $\lfloor((v+1)t-T-1)/v\rfloor$. Missing slots, including excluded multiples, may only move actual suffixes down this ordered list. The code rounds suffix lengths upward.

For $v\ge8$ use blocks $[a,a+w)$ given by halving each dyadic interval of multiplicities. At a target cell of integer width $L$ ending at integer $y$, the parent satisfies $t\le 2y/(2+a)$. Use the existing cumulative table through the cell containing this upper argument. For each parent count at most
$$
 \min\left(w(1+\lfloor(L-1)/a\rfloor),\quad
 G+(L-1)(1+\lfloor\log_2 G\rfloor)\right),\qquad G=\lfloor y/a\rfloor
$$
choices when $G\ge1$. The first bound sums over multiplicities. The second sums over gaps $1\le p\le G$, allowing $1+(L-1)/p$ choices and grouping the reciprocal sum by powers of two. This includes both free and strict possibilities. The child cap is at most $y$ and at most the parent cap (also bounded by the parent length budget) plus $a+w-1$. Use cap plus one for $V$. Assign label 13 to the empty parent's children and 14 to the others. All these counts use only finished cells. All transfers round upward with the same arithmetic assumptions as before.

## Derived bounds

The program compactgrid.py extends the same grid back to 64 and uses the exact input through $T$. To get the constrained part $R_j$ of each cumulative raw moment remove the ordinary contribution at every positive length by the Pascal rule. For $V$ count only constrained endings at lengths above 64 and use $V\le(m+1)/2$ through $T$ by convexity of successive suffix lengths. Include the entire cell's births at its left endpoint. Divide by the exact $C$ there. For each ordinary lift combine these ratios by the previous averaging rule with lag 64 cells. Below 64 the restricted $V$ count is zero. For other moments at each lift add $A_j C(\min(y,128))$ to the numerator to cover the low inputs. All ratios in this calculation round up in units of $10^{-14}$.

The Pascal bound in shell28.py starts at $T$ with the exact maximum normalized moments through $T$. At each doubling take their binomial transform and add the maximum constrained ratio in that interval. Through arguments strictly below $2000\cdot2^{17}$ use
$$
 A=(17,490,16500,950000,2^{29},2^{40},2^{54},2^{67}).
$$
The last two bounds are inherited. Below $2000\cdot2^{10}$ one can use $B=(17,365,9800,631000)$ for the first four entries. For $2^{23}\le y<2000\cdot2^{17}$, checkextra.py repeats the proof of the bounds 44 and 1600 on the two all-profile length weights from the preceding draft. Keep its $c_d$ with the present $l$, using $l=28$ uniformly when $d\ge8$. Since $28-\log_2(520)>18.97$, the derivative of $K$ still exceeds .9 and a shift of 100 costs less than the 1.01 allowance. Use the maximum of each required grid ratio from the indicated dyadic exponent onward.

For the modulus-five statistic $J$ of [the border-length draft](Rowland-40.md) use $|J(y)|\le92 C(y)$ over the needed range. The fixed-border table from marks.cpp through 512 counts proper marks on constrained endings by [the two-increment enumeration](Rowland-projection.md). Add the ordinary births and whole marks as in signed28.py. The checks compare with the earlier signed data and raw first moment and give $12 C$ for every translate through 512. From 513 through $T$ add to the bound at 512 the sum of the inherited bounds at $\lfloor(t-1)/2\rfloor$, the increase in $R_1$ and $34 C(\lfloor(y-1)/2\rfloor)$ for the ordinary endpoints by periodic cancellation for each parent. Continue from $T$ by the same rule with the constrained upper counts above $T$. The program uses the previous ratio averaging for the inherited term. These steps give a maximum ratio below 91.989.

## Signed shells and periodic term

Keep the previous calculations with small-mark threshold 512. At a constrained ending $t=4r+2u-q$ in a shell, handle the whole mark as follows.

* When $q=r$ and $r$ ends ordinarily, fix $u$. The sign alternates with $r$ in an interval, the ordinary counts increase, and $21r\le n+7$. Use $20N'c_{42}$ with $N'=2^{l+1}+20$.
* For $q=r$ and a constrained parent integrate the constrained count as in the earlier two-increment proof since $21r+14u\le n+7$. Use its first lift with $c_{10.5}$.
* For proper $q$ and an ordinary parent use $24.5r+14u\le n+7$, costing at most $.875 A_1 c_{12.25}$. For a constrained parent apply the same bound as at $q=r$, with the first moment in place of the count. The empty parent is covered by the empty-profile allowance.

For other constrained marks keep the earlier charges. For ordinary endings and marks at most 512 use width $528/8$. For inherited constrained marks and the earlier modulus-five correction use the new $V$ data. Use depths through $l-11$ since $2^h512<t\le(n+7)/7$ in the shells, with the smaller bound $t\le n/16$ in the modulus-five part. The factor 1.05 covers the shell width correction $1+16/512$ and rounding as before.

For free marks use the following estimate without an additive shift. Define $F(v)=B(\lfloor(v-1)/2\rfloor)$ if the argument is positive, zero otherwise. Then
$$
 \sum_{2p<v}F(p)\le2F(v)
$$
by $2\lfloor(p-1)/2\rfloor<\lfloor(v-1)/2\rfloor$ and at most two preimages. For a proper free mark at the first subsequent ordinary length $v$, alternation costs at most $17C(\lfloor(v-3)/4\rfloor)=17F(v)$ for $v\ge3$. At depth $h\ge1$ this gives $17\cdot2^{h-1}F(t)$ at the last length $t$. For $Y=\lfloor(n+7)/(8-2^{-h})\rfloor$ the possible $t$ in a shell number at most $Y2^{-h}/8+15/8$, at most $1.05Y2^{-h}/8$ when nonempty since the mark exceeds 512. Use $Y\le N'/7.5$, $F(t)\le C_0 c_{30}$ and at most 20 depths. For the weighted modulus-five correction sum instead through $Y=\lfloor n/18\rfloor$ using $\sum_{t\le Y}F(t)\le2C(\lfloor Y/2\rfloor)$ and the earlier factor $.8Y2^{-h}$. This costs at most $20N'c_{36}$ per depth. Whole free marks use the earlier argument. The shell28.py totals are below 1.64 for the three shells together and 1.16 for the modulus-five family.

## Two-increment kernels

Retain the calculations from the preceding draft, including the six special families, through preceding weight eight. For $x=7,8$ the progressions at recently created free marks cost at most $2(2+12/x)<8$. At a constrained ancestor of length $t$ and gap count $m$ the increasing border list satisfies $b_i\le it/m$ for $0\le i\le m$. For an increasing charge replace the whole mark by an atom at $t$ and the remaining marks by mass $m$ uniformly distributed on $[0,t]$, rounded up to twelfths of $t$. This works by coupling $i/m$ with the uniform point in $[i/m,(i+1)/m]$. Apply to each mark independently. With $k$ later ordinary steps and $u$ the sum of frequencies times these rounded fractions, the integrated coefficient is $(4x-u2^{-k})/2$. For $j$ non-atomic choices use the order $j$ mark bound. After six ordinary steps the ancestor length is strictly below $2000\cdot2^{10}$, so $B$ suffices for the surviving marks.

For odd $n$ only, improve the charges as follows. In $(x,y)=(2,6),(4,6)$ let $q=3,1$ respectively and $v=2,1$. For the starting length $s$ and mark $b$ subtract
$$
 v(-1)^b [12s\le n-10].
$$
The total subtracted is nonnegative by the plus prefix. The kernel argument is $N-x-y-12s+qb$. In the indicated range its coefficient is exactly the subtracted quantity. Outside that range charge at most $v$ per mark. At a recently created free mark keep the alternating bound 40, restricting to the complementary interval. For marks surviving six ordinary steps put $d=12-2^{-6}q$. Use the bound
$$
 v B_1 c_d\big(1-(d/12-.00001)^{28}\big).
$$
Indeed at the final ordinary length the count is bounded by $B_1 B(s)$ from the previous steps. Sum this over $(n-10)/12<s\le N/d$. The lower-to-upper ratio of the floored endpoints is at least $d/12-.00001$. Apply the upper logarithmic derivative bound 28 on this interval.

In $(2,8)$ with frequencies $(4,1)$ at an ordinary ending $s$, charge both proper marks by $2T_1(11;4,1)$ and the first proper, second whole case by $2T_1(11;4)$. If both are whole the kernel has slope $-11$ and costs at most $40\cdot17 c_{22}$. For the first whole and second proper mark $b$ subtract $1.5(-1)^b[12s\le n-10]$. At each $s$ the signed sum over these proper marks is the plus prefix through $\lfloor(s-1)/2\rfloor$, nonnegative also at small arguments by signed28.py. From degree eight the kernel repeats $(2,-2,2,-2,1,-1,1,-1)$. The argument is $n+3-12s+b$, so the residual inside the indicated interval has magnitude $.5$. Outside, charge at most two. At a freely created proper mark the original kernel sums with step one and the subtracted term alternates, giving a combined absolute bound of 40. For the six-step survivors use the preceding difference charge with $q=1,v=2$ plus $.5 B_1 c_d$. At constrained endings keep the old charge.

The short28.py calculations give costs below 1.42 for odd and 1.95 for even indices. The coarser estimates at preceding weights nine to fifteen cost below .001. The single weights nine through 63 cost below .061 plus .001 for long runs by longgrid.py. The even-only weight-one calculation costs below .62 and the polynomial terms below .033, before the omitted large weights.

## The remaining weights

In lite.cpp use the normalized count of [the preceding-weight estimate](Rowland-32.md) with log index at most $31\cdot16$, four subdivisions per doubling of the key range from 8, and four equal blocks per doubling of multiplicities starting at 16. The additional lower log increments on the four blocks are $0,5,9,12$ in sixteenths. The existing growth tests with this change are in litecheck.py.

The program mixed.py uses 32 cells per doubling, $b$ equal to the next grid point plus 12 and the comparison count at the left endpoint. For newest weight $x\ge64$ the old test gives cost below .03 at each negative degree. At the smaller targets $t\ge2^{25}$ of the polynomial or weight-one terms use $10 C(\lfloor(t-1)/8\rfloor)$, so even $130 c_{16}$ suffices for those tails.

For $2\le x\le8$ and preceding weight at least 16 let $h$ denote the lower weight bound in each normalized state, using the earlier ceiling rule. Put $j=\lfloor\log_2 x\rfloor$, let $f$ be the state's free count and let $p$ bound the number of new borders by the state's gap cap plus one. Write $M_i(w)$ for the raw cumulative sum of $(m+1)^i$ through $w$ in the earlier M16 table, using the next available upper endpoint. Treat the empty profile separately.

* At $x\mid12$ use the bounded kernel and take $w=\lfloor b/((x+1)(h+1))\rfloor$. Charge $(12/x)\sum_{k=0}^j\binom jk p^{j-k} M_{f+k}(w)$ per state member and newest family.
* For $x=5,7,8$ take the same frequency lists as in the preceding draft. Select a subset of $k$ new marks with total frequency $r$. Put $y_0=(2x-r)h$, $e=x+1+y_0$, $w=\lfloor b/e\rfloor$. Since $y\ge y_0$, and each earlier increment allows at most one negative degree, the initial length $s$ has charge at most $(b-es)_+/y_0$ per assignment. Summation over thresholds costs at most $(e/y_0)\sum_{i=0}^w M^{\rm true}_{f+j-k}(i)$ times $p^k$. This is at most $p^k M_{f+j-k}(2w+2)$, since $e/y_0\le2$ and an ordinary extension to length $2i+1$ or $2i+2$ preserves all old marks.

Sum by the four marked columns of lite.cpp. At $s=0$ the earlier alphabet has just one symbol. Allow $b$ choices each for the preceding weight and its increment and $(b+1)^3$ choices for the newest marks, per newest family and negative degree. The combined cost is below .18. The other short empty cases and the smaller-target tails together cost below .001 by the previous polynomial allowance and the same comparison bounds.

Adding gives less than 4.56 for odd lengths and 5.71 for even lengths, against 4.713 and 6.45. This would leave $2020\le n<2^{28}$ open under the earlier assumptions. Neither these estimates nor the original statement have been certified in Lean.
