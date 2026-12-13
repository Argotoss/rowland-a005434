# Multiplicity moments at a prescribed border

For a fixed proper border $b$ of a constrained profile at $t\le666$ count the first and second moments of the gap count $m$ on the profiles containing $b$. Use the [two-increment enumeration](Rowland-26.md) with full strides since these weights have no parity restriction. Sum the first column over proper marks and obtain the second moment over constrained profiles, and similarly the second column gives the third moment. These checks passed at every length against the earlier inputs. For whole marks use the raw profile moments, and for ordinary children lift the proper mark array by the binomial shift $m\mapsto m+1$. The sum through 666 over all marks, including the empty profile, gives 771703315942, 8569733990674 and 133561779386854 at orders zero, one and two.

For any nonnegative weight on a marked profile the moments $M_0,M_1,M_2$ give a useful lower estimate at higher orders. Put $j=\lfloor M_2/M_1\rfloor$ if $M_1>0$. In the measure weighted also by $m$, the support is on positive integers. A function $f$ with nondecreasing first differences there satisfies
$$
 \sum m f(m)\,d\mu\ge ((j+1)M_1-M_2)f(j)+(M_2-jM_1)f(j+1).
$$
Indeed the line between the consecutive abscissae lies below the function at every integer. This covers $m^k$ and the falling factorial $(m)_k$ by dividing them by $m$ first. For the latter, $(m-1)_{k-1}$ has nonnegative second differences starting at one. Use zero for the higher moments if $M_1=0$.

Apply this to $1+g$ at period five in the [earlier paired estimate](Rowland-paired.md), where the translate is the one used for each adverse direction. Replace the assigned lower $m$ moment at the weight-two births and take the better lower moments separately for the other deficit terms. With the new strict upper grid the five trial constants through 80000 are below 11.76, 14.46, 1.22, 18.08 and 29.57. The last was previously 35.78. The [snapshot](Rowland-marked-moments.zip) includes the marked data and the generation and comparison scripts. This is a numerical research trial. In particular no new cutoff uses these constants.
