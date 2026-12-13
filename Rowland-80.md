# Estimate on the interval starting at 1,310,720

This extends [the preceding comparison](Rowland-96.md) to $80\cdot2^{14}\le n<96\cdot2^{14}$. The [calculation archive](Rowland-80-calculation.zip) includes the relevant scripts, diagnostics, and a rational comparison of rounded allowances. The script joint20/run takes the completed 21, 22, 27, 96 and unit calculation directories as arguments. The programs were run separately. The reassembled package and floating-point margins still need certification. This is a working estimate.

Write $N=n+13$, $X=\lfloor(n-1)/8\rfloor$, $C_0=C(X)$, $m$ for the gap count, $M=m+1$ and $J$ for the sum of the signs $(-1)^b$ on all marks.

## Lower bound on the positive signed sum

In [the 21 calculation](Rowland-21.md) retain the weight-two estimates. For the other constrained births above $T=2000$ replace the former net loss from other1.out with the same upper loss before all credits, using light.cpp. The loss also includes an ordinary endpoint allowance of one per parent from $\max(T,2t)+1$ onward. For even upper endpoints the ordinary endpoint sum vanishes exactly since these lengths start odd and end even. At such endpoints remove only the allowance on the guaranteed parents through $\lfloor(y-1)/2\rfloor$. Use exact counts through $T$ followed only by ordinary inheritance.

For positive credits use weights $3\le x\le16$, parents at $1\le t\le T$ with $m\le36$ and the canonical palindrome decomposition. Partition the distinct symbols into even proper marks, odd proper marks and at most one whole mark. With proper sign $j$ the sizes of the two proper pools are $(m+j)/2,(m-j)/2$. Use falling factorials for labelled assignments. At each palindromic prefix of length $l$ the new mark is $(2l+2)t+(l+1)u$ minus the sum of its letters, where $u$ is the ordinary increment. Its sign for even $l$ is $(-1)^u$ and for odd $l$ is the sign of the central letter. This calculates $J_+$ on every child. If the whole letter has frequency $w$ in the full palindrome, delay the start of each parity progression to
$$
 \max(T+2x,(2x-w)t+xu),\qquad u=1,2.
$$
This suffices since the true start at this parity is no later, including the first term strictly above $T$. Accumulate with step $2x$. Reduce the computed credit by a factor $1-10^{-9}$ and round down. Propagate the changes through ordinary inheritance. The high comparison of x21.py then gives minima above 3.857 and 3.773 on the first two doublings above 65536, which cover the required $X$. Use 11.319 for odd and retain 13.686 for even.

## The principal term at five

Keep the adverse translates $G$ of the earlier weight-five sum through $T$ separately. Write $F_j(y)$ for the cumulative $m^j G$ and $Z_j$ for the cumulative $M^j$. Use $F_1\le Z_2-A_1-A_0-I_1$ with $A_j$ the lower cumulative $m^j$ and $I_1$ the earlier lower estimate for $m(M-G)$. For the constrained births with marks $2t+u,4t+2u-q$, initially set $q=t$ for the whole and $q=0$ for all other marks in the length test. At even endpoints $Y$ the additional inherited contributions over $T$ are bounded above by summing
$$
 F_0(\lfloor(s-2)/3\rfloor)+F_1(\lfloor(s-2)/4\rfloor)
$$
over even $T<s\le Y$. Each proper $q$ advances a progression by at most $\min(q,(Y-4t+q)_+)/2$ slots. This uses the even lattice at both cutoffs. The advance is nonnegative. Charge $M$ per extra inherited sum. For $q\le at$ bound twice the advance by a decreasing envelope of height $aY/4$ through $Y/4$, then $(Y-(4-a)t)_+$. Its integral against a cumulative upper bound $V$ costs at most
$$
 (4-a)\sum_{\lfloor Y/4\rfloor\le i\le\lfloor Y/(4-a)\rfloor} V(i).
$$
Charge the ancestor whole after each positive ordinary depth $i$ with $a=2^{-i}$, using the full first moment at the parent. The remaining marks are proper at the last constrained ancestor, including at depth zero. Use the ordered-gap chord with twenty upper rectangles or convexity and the relative sum, taking the smaller bound. These steps form disp in new5b.py. The new endpoints have cyclic discrepancy at most two each. For an odd upper endpoint use the next even one and allow the entire possible last slice of constrained weight-two births. Use the raw residual grid for all other constrained births. Ordinary inheritance always uses the actual endpoint. The five computed upper ratios through 216000 are below 25.77, 28.36, 16.14, 31.69, 42.20. With the earlier joint credit at $(4,5)$ the maximum is below 33.25.

## Other terms

Apply [initial-interval cancellation](Rowland-unit.md) at eight and sixteen. For the unrestricted group, each equality pattern on its symbols gives a complete canonical word class. Thus the group can be removed intact before bounding the remaining classes by absolute adverse costs. Counting a class again in those upper costs is harmless. The three exceptional medium keys have multiplicity one. In the displacement at eight add one twenty-fourth of the rounding allowance for paired positions. Retain the joint bound 7750 from 96. Apply the direct displacement estimate at five and seven for eight depths and retain all later charges. The derivative guard extends to 16000, with the added interval bounded by 12.

For empty starts keep the earlier general tally. In the special part the two short pairs at eight have at most two labels, and the zero ancestor at depths through eight has only its zero mark when no endpoints have been selected. The long displacement at the zero ancestor vanishes. Use $2^{14}P_8(10)$ for these cases and the even four case. The three exceptional medium terms have at most $7^5$ choices through six ordinary steps, and one additional integration. Use $1572864P_7(15)$ for them. The diagnostic is below .011 and the budget allows .015 including lower depths.

| Charge | Odd | Even |
|---|---:|---:|
| Three shells | 3.191 | 3.191 |
| Five | 2.084 | 2.084 |
| Other short pairs and polynomials | .828 | .828 |
| Short pairs at eight and recent terms | .628 | 1.992 |
| Principal pairs and corrections at seven and eight | 1.980 | 1.980 |
| One-mark widths | .725 | .923 |
| Singles | .948 | .948 |
| Medium | .396 | .396 |
| Mixed | .074 | .074 |
| Large weights | .314 | .314 |
| Empty starts | .015 | .015 |
| Remaining even terms | 0 | .703 |
| Total | 11.183 | 13.448 |

These comparisons depend on the earlier analysis and on numerical bounds. They are separate from the unconditional exact check through 2675. The conjecture remains unresolved.
