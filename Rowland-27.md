# A proposed cutoff of $2^{27}$

This is an informal computer-assisted continuation of [the preceding draft](Rowland-28.md), assuming the earlier enumerations, estimates and arithmetic. Use $2^{27}\le n<2^{28}$ and the same normalization. The [reproduction files](Rowland-27-verification.zip) use three absolute directory arguments as specified in run.sh. The histogram directory must include the original heavy2000 output before the additional propagation in heavy.py.

## A signed sum at newest weight two

Use $T=2000,H=65536$, $z_b=(-1)^b$, sign $e=\pm1$, $\delta=(1-e)/2$, $j=\delta+e\sum_{b\in P}z_b$, and $S$ the cumulative sum of $j$. Write $A$ for the cumulative profile count. We improve both signs in the [uniform prefix proof](Rowland-uniform-prefix.md).

Retain the exact values through $T$. For $T<Y\le H$ use the lower comparison
$$
 S(Y)\ge S(T)+\sum_{T<t\le Y}S(\lfloor(t-1)/2\rfloor)+W_2(Y)-W_2(T)-L(Y).
$$
Here $W_2$ is the signed cumulative sum for a free double or a strict single immediately following an ordinary step. The other direct losses $L$ include the new endpoint term of ordinary steps. Every profile belongs to a unique last run. In other2.cpp keep the previous direct losses and propagation with the following changes.

* Omit direct charges and seed credits for free doubles. Omit strict single losses on ordinary parents in light classes 1–5, 10, 11, 13 and broad classes 1–5, 10, 11. Unidentified ordinary parents can still incur an extra loss. The direct credits for strict children of seed parents remain for multiplicities at least two and for strict singles from classes 7 and 12. The second strict credit from the previous calculation remains for every eligible seed since its own parent ends with a strict step. Omit refund(), whose last step follows an ordinary parent.
* Accumulate the resulting loss with credits negative and rounding upward throughout. Free-run credit slopes in rises apply only at multiplicity at least three. In the minus case the ordinary endpoint error above $T$ starts with a positive contribution for each parent, so needs no loss allowance. The light and broad upper transport still includes the removed families.

To evaluate $W_2$, start from a profile at $r$, take an ordinary child at $2r+u$, then append the endpoint $4r+2u-q$ for a mark $q$ of the starting profile. The case $q=r$ is exactly the repetition. All other marks give strict cuts since the previous gap exceeds $r$. The two new signs are $z_u,z_q$.

If the chosen mark was born ordinarily with only ordinary steps since, start at that length $b=q$. Otherwise start at the last constrained length $b$ before or at $r$, allowing zero as the root, and take any mark $q$ there. In either case let $h$ count the intervening ordinary steps from $b$ to $r$. For $D=4\cdot2^h$ and positive increments indexed in reverse order the final length and statistic are
$$
 Db-q+\sum_{i=1}^{h+1}2^i u_i,\qquad j_b+ez_q+e\sum_{i=1}^{h+1} z_{u_i}.
$$
For each increment the alternating sum over its admissible initial interval is zero or minus one. Its magnitude is bounded by the number of tuples with that increment fixed at one. Use the geometric factors $1/(1-Z^{2^i})$ with offset $D-2$. In an exact alternating term multiply additionally by $1-2/(1+Z^{2^i})$. For an upper bound on the magnitude remove the corresponding geometric factor.

The four cases in dual.py are as follows.

1. For a chosen ordinary mark take $k=\lfloor(b-1)/2\rfloor$. The base term before increment signs sums to $S(k)+2ez_b A(k)$. Use exact data for $k\le T$. Thereafter use the earlier lower bounds $1.797C,3.905C$ for the respective signs. We have $A(k)\le16C(k)$ through $H/6$, checked from the previous upper cells in checkdual.py. For the plus sign use this upper count for alternating increments, since their cumulative contributions are nonpositive. For the minus sign drop them in this range. The alternating term in $b$ beyond $2T+2$ starts odd, with equal counts in successive odd-even pairs. For the minus sign discard this nonnegative prefix. For plus, a lower prefix is $-32C(k)$, realized by charging its first differences starting from zero. These prefix inequalities are preserved by summing over the other increments.
2. At constrained $b\le T$ with $q=b$ use the exact count and signed sum, including the root once. For more than 36 gaps the heavy proper signed data give the exact difference. The program checks the whole constrained count and statistic by subtracting ordinary children from the original data.
3. At constrained $b\le T$ with $m$ proper marks their combined base term is $(m+1)j_b-\delta-ez_b$. Enter this at $Db$. For each mark the time advance affects only the strip from $Db-q$ through $Db-1$ before the increments. Charge at most $1+(-j_b)_+$ there for a lower bound, or $1+(j_b)_+$ for an upper bound. The heavy data bound both parts by the proper positive and negative sums with the endpoint correction, using $(j_b)_+=j_b+(-j_b)_+$. For increasing rank $i=0,\ldots,m-1$ use $q_i\le ib/m$ rounded up in sixteenths of $b$, then floored to an integer. Bound alternating increments by fixing one increment at one and using $q=b$ for all marks when this term is adverse, and zero otherwise.
4. For constrained $b>T$ no subtraction at $T$ is needed. Use the two earlier transferred channels for count and negative part from dn4plus or dn4, omitting only known ordinary classes. Use $1+(-j_b)_+$ as loss for every mark and charge alternating increments as in case 3. Use the whole mark separately and the same chord for proper marks. In classes 7–9 the greatest proper mark is at most $2b/3$, so also use the chord from zero to $2b/3$ at rank $m-1$. Increasing the gap cap from $m_0$ to $m$ permits matching each actual proper rank $i$ to $i+m-m_0$, increasing both rank fractions. Moving the length down increases the charge because $Db-\lfloor\alpha b\rfloor$ increases with $b$ for $0\le\alpha\le1$. These are nonnegative prefix charges on each channel separately.

Subtract the upper cumulative sum at $T$ from the lower one at each $Y$. Propagate the comparisons linearly through the ordinary inheritance term using integer arithmetic. The tests on $[H/2,H]$ give $3.180C$ and $5.280C$. From $H$ to $2^{47}$ the earlier [high plus damage](Rowland-positive.md) is below $.971C$, and the original high minus damage is below $1.659C$. The high credits only use the original retained families and the unchanged transport. Thus the main contributions are at least $6.627$ and $10.863$ in the two parities.

## Pairing marks at weights eight and sixteen

Use the preceding short calculation at $l=27$. Only change its bound for the three marks surviving six ordinary steps in the $(8,16)$ kernel. Their frequencies are $4,2,1$ in the unrestricted representation $abacaba$ of the newest palindrome. The letters may agree. At ordinary length $s$ their common ancestor has length less than $s/64$. Write
$$
 d=32-7/64,\quad Y=\lfloor (n+13)/d\rfloor.
$$
Only $s\le Y$ occurs. The ancestor length is below $2000\cdot2^7$.

At the ancestor put $J=\sum_b z_b$. For all profiles through length $t<2000\cdot2^7$ the cumulative sums of $(m+1)^3$ and $|J|(m+1)^2$ are bounded by $493000 C(t)$ and $112600 C(t)$ respectively. In jgrid.cpp keep the preceding compact upper grid for the counts and replace the length weight by $|J|$. A run of multiplicity $v$ increases this by at most $v$, and the long blocks allow the full child cap plus one. For each seed use the exact statistic for $m\le36$ and the two proper-part bounds plus one per count otherwise. For the strict processing of a seed class with its pure member removed keep the full weight. In jsum.py start at the exact maximum of the seed bounds. In each doubling apply the earlier Pascal update for the raw moments and the same update to the sum of the signed absolute and raw bounds for the absolute moments, adding the corresponding direct constrained births. Indeed an ordinary child replaces $m+1$ by $m+2$ and has absolute signed sum at most $|J|+1$. The ratio of all inherited contributions, including the value at the start of the doubling, is bounded by the maximum of the transformed ratios. The first six raw columns are also checked against the earlier transfer. Each of the two bounds propagates through the six ordinary steps while retaining its ancestor statistic.

Fix the two marks of frequencies two and one. Pair opposite-parity choices of the remaining mark arbitrarily, leaving $|J|$ unpaired. The kernel is the coefficient of
$$
 (1-Z)(1-Z^{12})/((1-Z^8)(1-Z^{16})).
$$
The undifferenced coefficients on nonnegative multiples of eight are $1+\lfloor r/16\rfloor$ and zero elsewhere. The two arguments differ by four modulo eight. Each negative residue is paired with a positive residue, or both contributions vanish. The kernel shifts in the paired coefficients differ by 12, and the degree change is at most $4s/64$. Thus each pair costs at most $2+s/256$ even when one side is truncated at zero. There are at most $(m+1)^3$ pairs including the two other choices. Use the original integrated estimate for the unpaired choices. Since $Y C(Y)\le30C(2Y+2)$ by the doubling bound, the replacement cost is
$$
 112600c_{d/2}+493000(2c_d+(30/256)c_{d/2})
$$
in place of $631000c_{d/2}$. The saving exceeds .60.

## Remaining checks

Retain the constants of the preceding draft. For $d\le520$ the minimum logarithmic argument is above 17.97, so the slope of $K$ exceeds .9 and the 1.01 factor covers the additive shift by the upper derivative estimate. For the all-profile length weights start the comparison at $2^{22}$. The three shells cost below 2.435, the modulus-five family below 1.507. Before the saving the short calculation gives less than 2.698 and 3.477 for odd and even indices. The other costs are below .002 for preceding weights nine through fifteen, .134 and .001 for single weights through 63 including the long runs, .871 for the extra even contribution, and .048 for the two polynomial terms.

For the normalized estimate modify the strict slot bounds of [the earlier construction](Rowland-normalized.md). After the first $R=3\max(d-1,0)$ slots in the recent run argument let $K$ be the cut position of the next eligible choice if one exists. Then $K\ge R+2$. In the list of **all** successive cuts append a fictitious final unit gap, giving zero at position $m+1$ for the remaining suffix length plus one. This list is convex. The choice of relative rank $r$ starting at zero is at or after $K+r$. Its residual length plus one is at most
$$
 \beta_d Y'\left(1-\frac{r}{m+1-K}\right)
$$
where $Y'$ is the old normalized length plus one. Use the upper denominator $M-1-R+1$ with $M$ the gap cap. Round the rank fraction down to sixteenths and count $M-1-R$ slots in total. The growth checks in chordcheck.py use exact sixteenth powers. All other normalized transitions are unchanged.

Use 64 cells per doubling in mixed27.py. The preceding weight tail costs below .061, and the newest weight tail at each negative degree below .133. For the smaller targets at or above $2^{24}$ the corresponding factor is at most 37 by this calculation and the preceding one. Thus $13\cdot37c_{16}$ suffices for the additional tails. They and the short empty cases cost less than .002.

Summing gives less than 6.56 for odd lengths and 8.21 for even lengths, against 6.627 and 10.863. This leaves $2020\le n<2^{27}$ open under the earlier assumptions. Neither this calculation nor the original statement has been certified in Lean.
