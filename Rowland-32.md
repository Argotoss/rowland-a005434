# A proposed cutoff of $2^{32}$

Use the notation of the [border-length argument](Rowland-40.md) on $32\le L=\log_2 n<40$, $l=\lfloor L\rfloor$. This note uses the same assumptions and [the improved plus estimate](Rowland-positive.md). On this interval $X=\lfloor(n-1)/8\rfloor$ is above $65536$ and below $2^{47}$. The available positive contribution in units of $C_0$ is therefore $4.713$ for odd indices and $6.45$ for even indices. All calculations are informal, with [verification files](Rowland-32-verification.zip).

## Tail with a marked preceding step

For $2\le x\le8$ the cost at the two negative degrees of all preceding weights $h\ge32$ is below .10. Use the same [normalized upper computation](Rowland-normalized.md), now retaining the gap cap for each state. In marked.cpp use the original transitions with $E=41\cdot16$ since $n+13<2^{41}$. For a terminal state with gap cap $M$ output four columns at each free count $f$, multiplying the state count by $(M+1)^u$ for $0\le u\le3$. These are upper counts for the powers of the number of new borders, which is the number of palindromic prefixes including the empty one, equal to one plus the normalized gap count. The scale and upward rounding stay as before.

At a fixed grid cell with endpoints $a,b$ as in the normalized calculation, set $Y=\lfloor b/(x+1)\rfloor$ and $j=\lfloor\log_2 x\rfloor$. Use mesh $2^l/64$ through $l=34$ and $2^l/16$ thereafter, adding 12 to the next grid point to obtain $b$. For each log index $i$ use $h_0=\max(32,\lceil 2^{i/16}\rceil)$ and $w=\lfloor(Y+1)/(h_0+1)\rfloor-1$. Skip $w<1$. Writing $Q_{i,f,u}$ for the output counts and $M_d(w)$ for the earlier raw sums, charge
$$
 \lfloor Y/h_0\rfloor\sum_f\sum_{k=0}^j \binom jk Q_{i,f,j-k}M_{f+k}(w).
$$
This bounds the earlier increment choices, preceding letter assignments, and $(m+1+M+1)^j$ newest assignments. The final increment is determined. Include $b^2(b+1)^3$ for the empty starting case per newest shape and degree. The maximum combined cost in units of $2^{-32} C(\lfloor(a-1)/8\rfloor)$ in jointgrid.py is 383556689.

The original single-weight estimate for $x\ge64$ at a target length $t$ also gives the loose bound $C(\lfloor(t-1)/8\rfloor)$ starting at $t=2^{29}$, by norm29.py and the earlier data.

## Moment and comparison changes

Use $c_d$ from the border-length argument but increase the lower exponent for $8\le d\le400$ by $.45\log_2(d/8)$. Indeed $K'>.9$ from $32-\log_2 400$ onwards. Integrating the line of slope .9 gives this improvement, and the factor 1.01 still absorbs shifts through 100 by the adjacent bound (the worst relative argument change is below $10^{-5}$). Keep the upper exponent at $d<8$.

Use
$$
 A=(17,700,32000,2510000,2^{31},2^{42},2^{54},2^{67})
$$
up to arguments strictly below $2^{39}$. For orders through five, start at $H=65536$ with the low raw bounds. At each doubling take their binomial transform and add the maximum normalized cumulative constrained birth count above $H$ in that doubling interval. Indeed ordinary inheritance at length $t>H$ uses all parents through $\lfloor(t-1)/2\rfloor$. Earlier mass through $H$ fits the same transformed bound there and the corresponding $C$ weights sum to the denominator. The check in bounds32.py uses 23 doublings. The two higher orders follow from the previous data.

Carry each constrained bound through $k$ ordinary steps using the averaging operation in the earlier proof. Include initial mass below the high grid. If the starting cumulative bound below $H$ is $u C$, this same bound holds there under ordinary propagation. At each lift include $u C(\min(y,2H))$ for the initial part of the sum in the numerator at $y$, in addition to the high-grid average. Its normalized maximum in each cell is at the left endpoint. This is extend in bounds32.py.

## Short weights

Use the earlier recursion $T_k$ through depth five. Instead of the constant $G_j$ at a constrained ancestor with $j$ marks, use the direct high-grid data through order five with the low raw bound included, lifting $k$ times as above. For higher orders use $A_j$. At an ordinary cost with final length coefficient $e$ use the maximum ratio over cells from $2^{\lfloor32-\log_2 e\rfloor}$ onwards times $c_e$. Always use the entire upper length argument $\lfloor n/e+100\rfloor$. For integrated costs, $e$ already includes the halving of the coefficient. Use one extra lift since
$$
 \sum_{t=0}^Y F(t)=\tfrac12\sum_{v=1}^{2Y+2}F(\lfloor(v-1)/2\rfloor).
$$
This treats the entire range of the ancestor without an initial omission.

In check32.py use the same exact slope table for $1\le h\le11$, $2\le x\le8$, with the same exclusions as before. The combined cost is below 1.21. For $12\le h\le31$, in the earlier crude bound sum separately over canonical words at weight $h$. Replace $\lfloor\log_2 h\rfloor$ by the actual number of symbols, and replace $h$ in the number of new border choices by the number of palindromic prefixes. The cost is below .0081. The previous-weight tail was treated above.

For $9\le x\le63$ the two negative degrees differ by 11, so at most one contributes unless $x=11$. Use the recursive estimate through 31 and $A_f c_{x+1}$ per canonical word with $f$ letters thereafter, allowing two negative degrees at 11. The combined cost is below .392. The weight-one terms cost below .224 on even indices only. The polynomial terms through 63 cost below .113. For the omitted single weights at the polynomial targets $t$ we have $n/8\le t\le n/6+5$ by the polynomial supports. At weight one the earlier test length is $n/2$. Thus use the single-weight tail at these targets, costing at most $130c_{16}$ together. At the original degrees use $4\cdot2^{-14}$. These tails and the short empty cases cost less than .001 together. The old $2^{50}N$ empty-profile allowance suffices by the same direct enumeration, and is negligible by the differential comparison or direct calculation of $C(2^{29}-1)$.

## Shell and modulus five

The lighter cutoff for small marks is $H_0=4096$, keeping the grid start at $H$. For this change use the following low calculation in g5.py.

* Through $T=2000$ the sum of $m+1$ is at most $140 C$, and its constrained part at most $21 C$. For the constrained part subtract the ordinary contribution at each positive length by the exact earlier histogram.
* Above $T$ through $H$ use the plus-sign low table, including the full cell at its left endpoint. Omit only codes 1 to 5, 10 and 11, which can occur only at ordinary endings in both light and broad tables. In particular retain code 13 because of its two meanings. The cumulative $m+1$ charge at constrained endings, including the constrained part through $T$, is below $26 C$. The sum of maxima for the contribution above $T$ alone in the six intervals $[2^i T,2^{i+1}T)$ truncated at $H$ is below 92. Include every cell intersecting each interval.
* Thus the earlier modulus-five prefix bound can use $248 C$. Use 140 through $T$, then add 92 through $H$ and 13.4 thereafter for constrained births. At ordinary births above each cutoff use the alternating-period bound $2A_0 C(y/2)$ and sum over doublings. The added cost is below one by the doubling inequality.

The earlier $V_0$ now includes all constrained lengths with their normalized weight, even those through $H$. Use the low cumulative constant 26 since $V(P)\le m+1$. Propagate as above. For $b>H_0$ we have $h\le l-14$ at both cutoffs. The width allowance $(b+16)/8$ fits the factor 1.02 in the propagated estimate. Use the previous formulas with this new depth, $H_0$ for the small marks, and the new $A_1$ and periodic prefix constants. In the alternation bounds a relative shift $8\cdot 2^{h-1}$ over $Y/4$ for the shell increases the comparison by a factor below two. At modulus five the corresponding $8\cdot 2^h$ over $Y/2$ costs below three. These follow from the adjacent comparisons using $h\le l-14$ and $Y\ge n/18-1$ (for the shell $Y\ge n/8$). Thus the shell's proper free alternation cost uses $30\cdot20\cdot2^{l+1} c_{30}/30$ and the period-five free alternation cost uses $20\cdot 2^{l+1}(c_{32}+90c_{36})$.

The maxima in bounds32.py give below 1.30 for the three shells together and below 1.11 for the period-five family. Adding all adverse estimates gives below 4.24 on odd indices, with another .224 on even indices. These are smaller than the available main contributions. This would leave the interval $2020\le n<2^{32}$ in this approach, with the original Lean statement still unproved.
