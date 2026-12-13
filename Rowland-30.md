# A proposed cutoff of $2^{30}$

Keep the notation and hypotheses of [the preceding argument](Rowland-32.md) and take $30\le L=\log_2 n<32$. Again the available main contributions are 4.713 for odd indices and 6.45 for even ones. The verification code for this informal continuation is in [the accompanying archive](Rowland-30-verification.zip).

## General changes

Use the preceding $c_d$ with $l=\lfloor L\rfloor$, through $d=520$. The logarithmic arguments are above 20, so the same derivative comparison works, including the 1.01 allowance for shifts up to 100. Use the same Pascal calculation through $2^{32}$ with
$$
 A=(17,580,23000,1952000,2^{31},2^{42},2^{54},2^{67}).
$$
Through $2^{26}$ the first four can be replaced by $B=(17,490,16500,1583000)$. The computation in guards30.py checks the Pascal bounds up to order five. The higher ones are the previous raw bounds. When computing short weights use $l=30$ uniformly above $d=8$ and take six ordinary steps in the recursive $T$ charge.

## A sharper signed shell

Put $H_0=2048$. The cumulative weights $V(P)$ and $(m+1)V(P)$ on **all** profiles through $2^{25}\le y<2^{32}$ are bounded by $44C(y)$ and $1600 C(y)$ respectively. To see this, each ordinary step replaces $V$ by at most $1+V/2$. After at least six such steps keep $2+(m+1)/64$, using the current gap count. After $k<6$ steps from a constrained ancestor with $m'$ gaps keep $2+(m'+1)/2^k$. For shorter all-ordinary paths the constant two suffices. For the weighted case the current mark factor is $m'+1+k$. Thus for $j=0,1$ use
$$
 2A_j+A_{j+1}/64+\sum_{k=0}^5 2^{-k}(U_{j+1,k}+jk U_{j,k}),
$$
where $U_{j,k}$ is the maximum of the earlier constrained ratio at order $j$ lifted $k$ times over this range. The results are below 43.50 and 1553.

At a constrained ending $t$ in the shell keep the earlier charge $B_*(l-3)c_7$ for all but a free double and a strict single. For a strict single from a constrained parent of length $r$, we have $t>1.5r$. If that parent has $m$ gaps, the strict choices times new mark count are bounded by $m(m+2)\le(m+1)^2$. Thus use $B_2(l-4)c_{10.5}$.

The remaining cases are precisely of the form $t=4r+2u-q$, with $q$ a border at $r$. Charge the whole mark by $B_0(l-3)c_7$. For the intermediate mark $2r+u$ alternate in $u$ on its eligible interval, giving $580c_{21}$ since $7t\le n+7$ and $t\ge3r$. For old marks $b\le r$ at most $1+(b+7)/16$ positive increments are possible since $n\le 8t\le n+7+b$ and $8t$ has stride sixteen. Thus for each $q$ the cost per earlier profile is at most $23(m+1)/16+rV(P)/16$. At $q=r$ use $23r\le n+7$. With proper $q$ and an ordinary ending at $r$, use $27r\le n+7$ since $q\le r/2$. For the remaining constrained endings at $r$ use $23r\le n+7$ and bound $V\le m+1$. The charge is at most
$$
 (23(A_2+A_1)/16+N'(44+B_2(l-5))/(16\cdot23))c_{23}
 +(23A_2/16+1600N'/(16\cdot27))c_{27},\qquad N'=2^{l+1}+20.
$$

At ordinary endings keep the earlier argument with $h\le l-13$. For $b>H_0$ the factor from $b+16$ is at most 1.008. The earlier 1.02 width allowance still suffices, using 1.02 also for small marks. In the free alternation bound the width factor is also 1.02, since when nonempty $Y 2^{-h}/8>256$ and the endpoint loss is at most three. The shift overhead is below two since $8\cdot 2^{h-1}/(Y/4)\le 1/64$ and $l+3\le34$. For the modulus-five free alternation $h\le l-15$ since $2^h H_0<s\le n/16$ there, so the earlier factor three also suffices. The periodic calculation uses 1.04 in place of 1.02 for the constrained part and otherwise the previous comparisons. The three shells cost below 1.39 in total. The modulus-five family costs below 1.74, by guards30.py.

## Alternation at a recent marked length

For the two-increment argument of [the previous draft](Rowland-40.md), write $a=x+y+1$, $j=|q|$ and $d_i=a+(1-2^{-i})\sum q$. Treat separately the six lists
$$
 (x,y;q)=(2,6;3),(2,7;4),(3,6;2),(4,6;1),(7,14;4,2),(8,16;4,2,1).
$$
For the last two take all assignments with equality allowed, which gives each word once by its displayed positions, including constant words. They are the all-old assignments at preceding weight one. For the first four there is just one mark. Write $z=1$ for the first four and $z=2$ for the others, using integration for the latter. Let $v$ be the earlier maximum negative kernel cost for the first four, and one for the other two.

Follow up to six ordinary ancestors of the starting profile at $s$. If all marks are at or before a constrained ancestor after $i<6$ ordinary steps, charge $v$ times the earlier constrained term at depth $i$, coefficient $d_i/z$ and order $j$ (with the extra lift for $z=2$). If all are at least six generations old, charge $v B_j c_{d_6/z}$. Indeed the marked ancestor is below $2^{26}$ and its mark bound propagates through the six ordinary steps.

Otherwise the most recent mark was created freely with $i<6$ later ordinary steps. Select the nonempty subset of marks created at that stage and vary just its length $b$, fixing all later lengths, all preceding data and the other marks. The admissible lengths form an interval. For the first four cases the kernel argument has slope $-a$ if $i=0$ and $q_1$ otherwise. The sum of the kernel on such a progression has magnitude below 40. For $(2,6)$ and $(4,6)$ the eventual kernel alternates, on odd slopes here. For $(2,7)$ the eventual pattern has period seven and zero sum, on slopes prime to seven. For $(3,6)$ it has period three and zero sum, on slopes prime to three. Each follows by the same coefficient test as before, with the initial segment of degrees below 13 bounded by two per term. Starting at degree 13 the four cases in the displayed order have repeating blocks $(-2,2),(1,0,0,0,0,0,-1),(-2,0,2),(-1,1)$. The negative degrees of the kernel are zero.

For $x=7,8$ first fix the older increment $u$. After the final increment is determined, each degree gives a congruence with an interval cutoff. The slope in $b$ is the sum of the selected frequencies for $i>0$, or this sum minus $4x$ for $i=0$. Its gcd with $x$ divides 12. Thus each pair of degrees at distance 12 cancels up to a bounded number of terms. Indeed the progressions have the same modulus after division by the gcd and both occur or both are absent. Their cutoffs differ by at most $12/|\text{slope}|$, giving at most $2+12/x$ in absolute difference by counting lattice points. The constant 40 more than suffices for both pairs. At most $N'/(2x)$ older increments can occur.

Before the marked stage charge at most $A_{j-1}$ times the comparison count since there are at most $j-1$ remaining marks. At $i=0$ this count has argument at most $N/(2d_i)$. At $i\ge1$ the first following length $w$ gives argument at most $w/4$, then cumulative propagation through all $i$ ordinary steps costs $2^i C(N/(2d_i)+8\cdot 2^i)$. The factor 1.01 in $c_{2d_i}$ covers this last shift of at most 256 since $2d_i\le64$. The total of these recent-mark charges is bounded by
$$
 40(2^j-1) A_{j-1}\left(\frac{N'}{2x}\right)^{z-1}
 \sum_{i=0}^5 2^i c_{2d_i}.
$$
The products with $N'$ decrease from $l=30$ by their exponents. Combining these cases with the other earlier kernel charges for $2\le x\le8$, $1\le h\le7$ gives a total below 1.30 in checknew30.py.

## Other cases

For $8\le h\le63$ retain the preceding canonical expansion. At $x=5,7,8$ use frequency lists $(4),(4,2),(4,2,1)$ allowing equality, and split according to the subset $I$ assigned to new borders. With $f$ letters in the earlier canonical word and $p$ palindromic prefixes, the charge for this choice is at most
$$
 p^{|I|} A_{f+j-|I|} c_{(x+1+(2x-\sum_{i\in I}q_i)h)/2}.
$$
Indeed the slope lost from $2xh$ is at most $h\sum_{i\in I}q_i$, and at most one degree is possible at each earlier increment. The lower coefficient on $s$ before integration never exceeds twice the actual slope. For order eight, needed only at $x=8$ with no new letters and $h\ge32$, use $2^{91}$ since the length before integration is at least $521s$, so $m+1\le2^{24}$. Combined with the unchanged rule at $x\mid12$ this costs below .037. For $h\ge64$ use the marked joint calculation with 32 cells per doubling, for a combined cost below .044.

For a single weight $9\le x\le63$ use the canonical words as before, allowing two negative degrees only at 11. At an ordinary ending with only old marks take $T_1(x+1;q)$. If one symbol of frequency $r$ marks the whole length, the preceding ordinary increment has slope $2x-r$. Use the bounded kernel and $T_0(3x+1-r;q\setminus r)$ if $\gcd(x,r)\mid12$. Otherwise use $T_1(x+1;q\setminus r)$. These are upper charges even if injectivity rules exclude some assignments.

For a constrained ending whose last run has multiplicity below 16 there are at most 16 marks above half the length. For a strict single only the whole length and the immediate predecessor can be above half, since earlier proper marks are below the new gap. For higher multiplicities the length before the run is below half, by growth at the first gap. Take the smaller of the old constrained term and the sum over subsets of marks at or below half, charging 16 choices for each remaining mark. Use the same constrained bounds at the number of smaller marks with the length coefficient $x+1$ increased by half their total frequencies. The calculation of these cases together with the ordinary ones gives less than .0151.

At multiplicities $v$ in $[m,2m)$ with $m$ a power of two at least 16, put $Y=\lfloor N/(x+1)\rfloor$. The parent has length at most $2Y/m$. There are at most $2Y$ choices of multiplicity and positive gap together. With $f$ marks charge
$$
 2Y C(\lfloor 2Y/m\rfloor)\sum_{i=0}^f\binom fi A_i(2m)^{f-i}
$$
per canonical word and degree. Using eight cells per doubling in longgrid.py and the exact binary comparison at opposite endpoints gives a total below .000001. All single weights 9 to 63 cost below .016.

The even-only weight-one term through 63 costs below .381. The two polynomial kernels at $(2,3)$ and $(3,4)$ after removing their initial shifts have coefficients of absolute value at most one and degrees 8 and 6 respectively. The old length has slope six or eight. Thus eight copies of the previous pointwise count suffice, costing below .016 for its short weights. For the omitted large weights in these terms use $18C(\lfloor(t-1)/8\rfloor)$ at the target $t\ge2^{27}$ by the normalized check extended in guards30.py. At the two original negative degrees use $2\cdot2^{-8}$. Together with the earlier empty-profile allowance these omitted costs are below .009.

The combined adverse estimate for odd lengths is below 4.56, against 4.713. For even lengths the extra .381 is covered by the larger main term. Subject to the earlier hypotheses this would establish the inequality on the stated range, leaving $2020\le n<2^{30}$ and the original formal proof unresolved.
