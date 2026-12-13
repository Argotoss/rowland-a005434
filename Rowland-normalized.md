# A finite range estimate for the newest weight tail

This is a computer-assisted bound on just one set of terms in [the pointwise analysis](Rowland-64.md). Retain $X=\lfloor(n-1)/8\rfloor$. For $2^{30}\le n<2^{64}$ and each $n\le j\le n+13$ the calculation gives
$$
 \sum_{x\ge64}a_x(j)\le 2^{-8} C(X).
$$
The factors improve to $2^{-14}$ from $2^{32}$, $2^{-31}$ from $2^{38}$ and $2^{-32}$ from $2^{39}$. No deduction about the whole margin is made in this note.

## Normalized profiles

By the [palindrome rule](Rowland-palindromes.md), for fixed $x$, a profile at $t$ with $m$ gaps, and a normalized chain of $f$ free steps ending at $x-1$, there are at most $(m+1)^f$ continuations at any single target length. Here normalized means each free increment equals one. This counts assignments of the free letters. For each assignment the increment of slope $x$ is fixed. With $j\le b$ the necessary length condition is $(x+1)(t+1)\le b+1$. Charge the case $t=0$ separately by $b$ since this alphabet has size one.

The program norm5.cpp gives upper counts of normalized chains. Its state has a lower length bound $2^{i/16}\le 1+|P|$, free count $f$, gap cap $M=\mathrm{cap}(k)+\lfloor i/7\rfloor$ at key $k$, and the number $d$ of consecutive runs with multiplicity at most three at the end, capped at eight. The empty chain starts at zero in all fields. Free runs of multiplicity $v$ multiply length plus one by $1+v$. Other runs start with a strict increase. Such a normalized increase uses a gap of at least $(1+|P|)/2$. It has at most $M-1$ choices, since a strict gap is chosen by a prefix of at least two gaps. The first run consists entirely of ones, so while $f\le1$ no strict increase is available.

For a strict choice let $B$ be the old remaining suffix length plus one, and $Y=1+|P|$. The growth factor is $1+v(1-B/Y)$. When $d=0$ and the profile is nonempty, its last run has multiplicity at least four. The remaining suffix after a strict cut is shorter than that preceding gap $p$ by the rule for strict increases. Thus $B\le p$, and also $Y\ge 4p+B$, giving $B/Y\le1/5$. For $d\ge1$ put $\beta_d=\min(1/2,(2/3)^d)$. Removing $r$ whole runs leaves at most $(2/3)^r Y$ in length plus one. The most recent run is always removed. For $r=1,\ldots,d-1$, at most three choices can cut inside the next run after exactly $r$ whole runs, including the cut removing that next run in this quota if desired. Concretely, allocate three slots at $\beta_r$ for each such $r$, up to exhaustion, and allocate the rest at $\beta_d$. This dominates the ordered list by rank since any cut which does not remove $r+1$ runs after removing $r$ must end inside the next run. Put $\beta_0=1/5$.

For $1\le v\le3$ add the integer lower bound on 16 times the logarithm of growth for the indicated class. Values are given in the code and checked by sixteenth powers in gridtest.py. They are at least $7v$, so no increase in $k$ is needed. For $4\le v<16$ use $1+v$ for free and $1+v/2$ for strict growth, rounding down the log as before. Raise $k$ as needed for the cap to accommodate $M+v$. For larger multiplicities use the two half-open subintervals of $[2^r,2^{r+1})$ cut at $3\cdot2^{r-1}$. Each contains $2^{r-1}$ choices. A lower log increment in sixteenths is $16r$ for free runs and $16(r-1)$ for strict runs, adding nine in the second subinterval. Round the cap up using the upper endpoint minus one. The key need never decrease. The code checks every inserted key is within the later loop's range. It tracks $f\le i/16$, since each free run adds at least 16. In particular every required path with $t\ge1$ fits in $i\le1024$ even when $b=2^{64}+12$.

Counts use upward binary64 arithmetic, scaled by $2^{-i+\lfloor i/4\rfloor}$. The change of scale is a power of two and each update is nonnegative. Subtractions of slots from the remaining upper count are exact for small counts and rounded up for larger counts. At $M>2^{53}$ we use the constant $2^{75}$ with a checked comparison. Output is hexadecimal. The Python checker converts exactly to a rational, undoes the scaling and rounds up.

## Combining the bounds

For $30\le l\le63$, partition the integers in $[2^l,2^{l+1})$ by steps of $2^{l-4}$. Let $a$ be a cell's left endpoint and $b$ the next endpoint plus 12. For each output state with lower log index $i$ and $f$ free steps take
$$
 h=\max(i,16r),\qquad x_0=\lceil 2^{h/16}\rceil,
 \qquad y=\lfloor (b+1)/(x_0+1)\rfloor-1,
$$
where $r=6,7,8$ for weight cutoffs $64,128,256$. Ignore $y<1$. Multiply the state's count by the cumulative sum of $(m+1)^f$ through length $y$. This is an upper bound even though the state can include chains falling below the weight cutoff. Every eligible chain is charged in a state with $x_0\le x$.

Through $2^{47}$ use smoment.py with the [existing transport](Rowland-uniform-prefix.md), as in [the raw moment calculation](Rowland-raw-moments.md), evaluating powers up to order 64 at the capped gap count plus one. The low bins include the entire cell at the right endpoint. High cells are sampled every fourth cell, including all mass through the sample cell. For each query use the first endpoint at least $y$. The original calculation provides the uniform prefix majorization for each gap bin, which permits the same upper count for any increasing function of $m$.

For $y>2^{47}$ use the raw-moment note at $n=2^{64}$ through order eight. At higher orders write $e=f-8$. The normalized bound on the moment is $2^{111+31e+\lceil e^2/4\rceil}$ by the exponential $R_8$ estimate there since $y\le(2^{64}+13)/65-1<2^{58}$, so $.58 Z(\log_2 y)+.5<31$. With $q_8=\log_2(m+64)-.5-.58 Z(\log_2 y)$, use $eq_8-(q_8)_+^2\le e^2/4$. For $C(y)$ start with $256 C(\lfloor(a-1)/8\rfloor)$, which dominates $C(\lfloor b/8\rfloor)$ by the adjacent comparison since $(17/16+10^{-10})^{66}<256$. Halve the argument $\lfloor h/16\rfloor-3$ times using the doubling bound with numerator 67. This still covers $y$.

The maximum totals over cells, rounded up in units of $2^{-32} C(\lfloor(a-1)/8\rfloor)$ for $r=6$, are 15132462 from $2^{30}$, 153854 from $2^{32}$, two from $2^{38}$ and one from $2^{39}$. The [reproduction files](Rowland-normalized-verification.zip) require the plus-sign data from the earlier uniform prefix reproduction. The calculations use the same gap representation and preliminary enumeration assumptions as that work.

## Joint estimate for a preceding large weight

For $2^{40}\le n<2^{49}$, weight $2\le x\le8$ and preceding weight $h\ge32$, the combined cost of both negative degrees is below $.00058 C(X)$. This supplementary estimate in joint.py uses the same cells $a,b$. The numbers of shape families needed for these seven values of $x$ are respectively $1,1,1,1,2,1,1$. Use $aba$ at four, $aabaa$ and $ababa$ at six, $abaaba$ at seven, and $abacaba$ at eight, allowing equality. These lists also follow by enumerating the normalized words in compose.py.

Put $j=\lfloor\log_2 x\rfloor$, $Y=\lfloor b/(x+1)\rfloor$. For $2^r\le h<2^{r+1}$, the older starting length $s$ satisfies $s\le w=\lfloor(Y+1)/(2^r+1)\rfloor-1$. There are at most $\lfloor Y/2^r\rfloor$ positive choices of the preceding increment, and its continuation adds at most $2^{r+1}$ borders. The final increment is then determined. For $s\ge1$ we may sum all normalized states with $i<16(r+1)$ for the preceding shape, since their length parameter is a lower bound. If their total at free count $f$ is $Q_f$, charge
$$
 \lfloor Y/2^r\rfloor\sum_f Q_f\sum_{k=0}^j \binom jk 2^{(r+1)(j-k)} M_{f+k}(w)
$$
per degree and newest family, with $M$ the cumulative raw bounds above. This expands $(m+1)^f(m+1+2^{r+1})^j$. The empty starting profile contributes at most $b^2(b+1)^3$ over all preceding weights per such family and degree. The maximum over the stated cells after rounding up in units of $2^{-32} C(\lfloor(a-1)/8\rfloor)$ is 2484752 for the cutoff 32, the middle column of costs in expected_joint. The first and last cost columns use cutoffs 16 and 64.
