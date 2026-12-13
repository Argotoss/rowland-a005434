# A parity-weighted lower estimate at period eight

For $g=(1,-1,0,0,-1,1,0,0)$ and fixed translate $a$, set
$$
 M=m+1,\quad J=\sum_{b\in P}(-1)^b,\quad
 X=\sum_{c,d\in P}g(a+2c+d).
$$
The signed triple is $JX$. Work with nonnegative $D=|J|M^2\pm JX$. Retain cumulative lower estimates on $D M^j$ for $0\le j\le2$, $|J|M^j$ through order four and $[J=0]M^j$ through order five.

At an ordinary birth with increment $u$, the sign becomes $J+(-1)^u$. Average over a block of eight consecutive increments. Its mean absolute value is $|J|+[J=0]$. Every pair involving the new endpoint has slope one, two or three, and both its mean and its alternating mean are zero. Thus per increment the new deficit averages
$$
 D+(2M+1)|J|+(M+1)^2[J=0].
$$

For a birth with two new marks $s=2t+u$ and $2s-q$ for any old mark $q$, the new sign is $B+(-1)^u$, $B=J+(-1)^q$. At the same block size all terms of the pair vanish in the signed average except old pairs and the two patterns $(c,d)=(2s-q,\text{old})$ or $(s,2s-q)$. These have slope four and their alternating terms cost at most $M+1$ per $q$. Summing over the $M$ choices of $q$ yields $\sum B=(M+1)J$. The sum of the mean absolute values is at least $(M+1)|J|+M[J=0]$. Hence the summed average new deficit is at least
$$
 (M+1)D+(M+1)(3M+4)|J|+M(M^2+3M+3)[J=0].
$$
For $J\ne0$ this absorbs the loss $M(M+1)$ into the coefficient of $|J|$. For $J=0$ it is the direct subtraction.

Use full blocks of eight increments as in [the general calculation](Rowland-cyclic-credit.md). In the case of two new marks the common count uses $4t$ as offset, so each choice of $q$ has the required number of blocks even if the blocks start at different residues. No sign estimate is necessary on the leftovers since the deficit is nonnegative. At both types of birth multiply by the corresponding new power of $M$. The sole absolute sign moment needs only blocks of two increments.

The program parity.py uses the complete upper charge $|J|M^2$ on constrained births. For its low deficit through 340, take that upper charge less the maximum absolute translated triple and subtract twice the entire heavy upper charge with more than 36 gaps. Allocate the nonnegative remainder greedily from low gap counts. This lower estimate uses only the light portion, whose absolute charge is exact. Use the same light entries for the zero-sign indicator. For the absolute sign lower estimate through 2000, use also the proper heavy absolute sum less the count, truncated below at zero. Restore ordinary births using complete pairs of increments, adding them at even endpoints only. The zero-sign indicator lower estimate need not restore ordinary births.

Use the earlier cumulative comparison with the absolute grid column 46. The exploratory maximum is below 10604, an improvement over 11000 but still a substantial loss. An earlier diagnostic omitted the even-endpoint restriction for the absolute sign lower estimate and is discarded.
