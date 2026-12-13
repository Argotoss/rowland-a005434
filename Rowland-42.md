# Boundary estimates starting at 688128

Continue the [preceding calculation](Rowland-45.md) down to $42\cdot2^{14}$. This is an informal computer-assisted calculation. The high grid, sign comparisons and earlier numerical dependencies are still required. Use $688128\le n<737280$, $N=n+13$, $X=\lfloor(n-1)/8\rfloor$ and normalize by $C(X)$. Lower ratios for plus and minus are 4.284 and 4.929 respectively. For plus take the minimum over cells 39 to 51 using the previous gain on whole marks. At divisor twelve the older table gives a factor above 4.337 on arguments 57343 to 61439 and the comparison of the two normalization values exceeds .00522. At divisor ten the earlier joint bound 17.94 still works by checking $12.46 C(t-10)\ge12.43 C(t)$ from 68000 to 74000.

## Earlier endpoints

At modulus $x=5,7,8$ the relevant frequencies are $(4),(4,2),(4,2,1)$, with $j$ entries and sum $w=x-1$. Consider the last selected mark created by an ordinary step in the recent ordinary suffix, with another $k$ ordinary steps after that mark. Let $t$ be the length before that step, $M$ its number of marks. Write $b=2t+u$, $s=2^k b+\sum_{i=0}^{k-1}2^i v_i$, $h=4x$, $D=h2^k-w$. The assignment count is $(M+1)^j-M^j$. The signed displacement before division by $2x$ is a periodic sign times
$$
 (R-hs+W)_+-(R-hs)_+,
$$
where $W$ is the sum of the selected positions with their frequencies and $R=N$ or $n$. As a function of $u$ the nonnegative factor has interval superlevel sets, since $W$ is increasing and $R-hs+W$ decreasing. Its height is at most $wN/(h2^k)$ by $W\le wb$ and the crossing at $b=N/(h2^k)$. The cyclic sign has interval discrepancy at most two on every nonempty subset sum of the frequencies. Keep all choices of the other positive increments satisfying $2Dt+h\sum 2^i v_i\le N$. Their number is bounded by
$$
 U_k=\frac{(N-2Dt)_+^k}{k!h^k2^{k(k-1)/2}},
$$
using the indicator at zero. Thus per assignment the displacement costs at most $U_k w N/(x h 2^k)$. At seven and eight the rounding loss costs at most $3 U_k (N-2Dt)_+/((k+1)D)$ by integrating also the positive $u$. At five keep the previous separate rounding allowance. A mark created before the selected ordinary suffix remains in the previous constrained or survivor term.

Use the [direct cumulative moments](Rowland-boundary.md) and sum over $0\le k<8$ at seven and eight, through 17 at five. This covers all ordinary depths at five since $s\ge2^k$ and $16s\le N$. Evaluate on cells of 128 integers with the upper numerator and lower denominator. The new costs are below .02712, .02118 and .11579. In all three comparisons the cumulative upper moments act against nonnegative nonincreasing weights.

## Constrained endings and the initial two slots

In the [three shells](Rowland-boundary.md) keep only residual constrained endings here, since the weight-two births have their own treatment. Split the residual grid by the [number of leading positions](Rowland-distinct.md) $q$. At lengths $s$ in the grid, set $r=\max(0,8-(n+7)/s)$. For $2\le q\le8$ the count of eligible positions is bounded by
$$
 \sum_{i=0}^{q-1}[r\le1-i/(q+1)]+(M-q)(1-(q+1)r/2)_+ .
$$
Indeed the remaining $M-q$ positions lie strictly before the last leading position and obey the gap chord ending there. Their ordered fractions are bounded by $2i/((M-q)(q+1))$ for $0\le i<M-q$. Use the previous full chord for the bucket $q\ge9$. The comparison with a whole plus the full chord may be taken separately for each bucket. The new grid agrees with the previous strict grid in its first 74 columns. The cost is below .141 per shell.

For the initial two ordinary slots at $s=X+j$, the inherited contribution covers $b\ge l=8j-(n+7-8X)+4i$, $0\le i<3$. The full signed sum on parent profiles is nonnegative for plus. Thus charge only the number of missing even positions per parent. For minus the full sum with reversed sign is at least minus one per parent, so charge one and the missing odd positions. The six-slot maxima are 24 and 25, and the total charges below .0492 and .0513.

For a one-position strip $hs-wb\le N$ at a constrained ending, use the whole and full chord for residuals. On weight-two births $s=4R+2u-q_0$ cover the whole and intermediate marks at divisors $h-w,h-2w/3$, and all the remaining marks at $h-w/3$ by $R\le s/3$. These are columns 68 and 69 of the residual grid. The strip already lies above 2000. Use only the first two costs printed after the parameters in strip.py. The alternative using an integral in that program is unused. Multipliers at $(h,w)=(12,1),(12,2),(12,3),(14,2),(14,4)$ are $1,2,2,1,1$. The extra terms of period eight do not contain the constrained terminal cost.

At even indices the negative terms for the weight-four predecessor have $n/2+2-8s+2b+c\equiv2\pmod4$. Thus the parity of $c$ and then that of $b$ are forced. Apply the previous simplex estimate with both restrictions in the six constrained terms. Keep the principal, recent and survivor charges. The saving exceeds .2466.

## Empty starts

At a mixed empty start with preceding weight $h$ the old alphabet is a singleton. The earlier increment $u$ satisfies $hu\le N$. There are at most $20N$ pairs by grouping $h$ in dyadic intervals below $2^{20}$. Replace $16N^2(N+1)^3$ by $320N(N+1)^3$, retaining the same comparison on each cell.

In the crude empty estimates for six ordinary steps keep the actual divisor $x+y+1$ per pair and $\max(8,x+1)$ per single in place of eight. Each increment count is a decreasing function of that lower length coefficient. This saves more than .1868. Keep the prior smaller-depth allowances. A proposed change to the eight-step allowance in faster.py was excluded because its original justification identified the wrong families.

The [snapshot](Rowland-42.zip) uses the working directory layout of the previous estimates. The older diagnostic ceiling .300 for an even contribution was exceeded. The recomputation in other.py with ceiling .314 matched the printed values, and the actual cost .313251 rounded up fits the updated total. Static review corrected a reversed parity in the initial slots and an overcredit on two of the one-mark estimates. The total ratios are below 12.78 and 14.69 versus 12.852 and 14.787, respectively, subject to the preceding arithmetic and analytical dependencies. This is not a formal certificate of the comparison. The gap above the exact range still starts at 2676.
