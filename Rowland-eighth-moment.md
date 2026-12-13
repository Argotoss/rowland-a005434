# An eighth moment for marked profiles

Use the notation of the cumulative moment note and its initial bound $F_0\le563000$. The following loose constant is chosen for error estimates involving up to eight marks. With $L=\log_2 X$ and $X\ge1$ I get
$$
 \sum_{t\le X,P}(m(P)+1024)^8\le 2^{480+.012 L} C(X).
$$

Keep the same history and replace $M^2$ by $(m+1024)^8$ in the moment, retaining $M=m+64$ in the logarithm. Replace $q$ by $q+.006(L-68)_+$, using no correction at zero. Denote the resulting normalized sum by $R_8$. Through $2^{68}$ we have $R_8\le 2^{433}$, since the old maximum is at most $563000\cdot1.16^{21}<2^{24}$. The factor $(m+1024)^8/(m+64)^2$ is at most $2^{409}$ in this range by checking the endpoints (the unique stationary point is a minimum).

At $L\ge68$ the same comparison of extensions applies. The derivative of the subtracted part of the logarithm on $[43,\infty)$ remains at least $.56$, using $.58(1-1/(68\ln 2))-.006>.56$ from 68 onwards. Thus the same slope tests apply. Each polynomial factor for $1\le v\le7$ is bounded by the previous numerical allowance since $(1+v/1024)^8\le(1+v/64)^2$. The new ordinary ratio is at most $1.008$. For regular strict singles the coefficient is now at most $.104\cdot2^{-.006(L-68)}$ by using the tightened bound for $m$ in the original calculation. Exceptional choices, short strict repeats and short free repeats retain their bounds of $.00001$ each.

For long runs with $2^h\le M$ replace 9 in the estimate by $3^8$, still giving a bound below $.00001$ from $L=68$. For $2^h>M$ use $m+v+1024\le 2^{p+4}$ with $p=\min(h+1.585,L+.01)$ and $h\ge7$. Each parent contributes at least $2^{80}$. Thus the log coefficient plus $L/2$ is at most
$$
 8(p+4)+w^2+1.2w+1.5L-80-.91uL+u(u-1)/2+.1u,\qquad
 w=(p+2.5+.006L-.58\cdot .91 L)_+,
$$
where $u=h-1$ and $Z(L)\ge.91L$. This is convex in $h$ on the two intervals split at $L-1.575$. At the three endpoints the expressions at 68 are less than $-232,-67,-61$ respectively, with negative derivatives and nonpositive second derivatives thereafter. This gives another $.00001$ allowance.

For the $k$th doubling above $2^{68}$ the price is therefore at most
$$
 \frac{1.008}{.9999-.104\cdot2^{-.006(k-1)}} .
$$
Here $1.008/.9999<2^{.012}$. The extra log cost summed over all doublings is below 41 using $-\ln(1-z)\le z/(1-z)$ and $.104/(.895\ln(2)(1-2^{-.006}))<41$. This proves the claimed bound.
