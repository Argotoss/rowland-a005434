# Interpolated marked counts

Retain the history, logarithms, $M=m+64$ and $q$ of the uniform moment note. The following bounds improve the earlier eighth moment for use at shorter lengths. With $L=\log_2 X\ge0$, let
$$
 p=31+.031(L-53)_+,\qquad p_j=p+28(j-2)_+-8(2-j)_+ .
$$
For each integer $0\le j\le8$,
$$
 \sum_{t\le X,P}(m+256)^j\le 2^{p_j} C(X).
$$

For $k=2,8$ replace the original polynomial by $(m+128k)^k$, the argument of the exponential by $q_k=q-(k-2)/2$, and multiply the weight by $c_d$ from the following lists indexed by the original history $d$,
$$
 c^{(2)}=(64,64,4,1,1,1,1),\qquad c^{(8)}=(16384,16384,128,4,1,1,1).
$$
Call the normalized sums $R_k$. The empty profile is assigned history six. Through $2^{54}$ the original maximum is below $2^{20.61}$ since $563000\cdot1.16^7<2^{20.61}$. Thus $R_2<2^{31}$ using the extra factor $16\cdot64$. For $k=8$ and $M<2^{16}$ the polynomial ratio is below $2^{130}$ by the endpoints. Otherwise $(m+1024)^8/M^8\le(1+960/65536)^8<2^{.18}$. Put $b=.58 Z(54)-2.5$. The remaining ratio has log at most
$$
 6\log M+(q-3)_+^2-q_+^2\le6b+9<162
$$
by $\log M\le q+b$. Thus $R_8<2^{197}$ including the history factor $2^{14}$.

Apply the original moment proof from $L=54$. Ordinary factors are at most $1.008$ and polynomial changes for $v\le7$ obey the old bounds. The multiplicative history factor cannot increase on these steps. On the regular strict slots the previous 64-piece formula at $Z(54)$ is multiplied term by term by $2^{(k-2)/2} c_{\min(6,d+1)}/c_d$ since $m\le2^{q_k+.58Z(L)-2.5+(k-2)/2}$. The resulting sums are below $.0084$ and $.0094$ respectively. For checking these two finite sums it suffices to use the prefactor $1.24$ in place of $(65/64)^2\cdot1.2$. The exceptional, short strict and short free coefficients are each below $.00001$ at $k=2$ and $.00008$ at $k=8$, allowing the same shift.

Long runs permit the history cost to rise by 64 and 16384 respectively. In the case $2^h\le M$ use $3^k$ for the polynomial ratio, so the two coefficients are bounded by
$$
 c_0\,3^k L\,2^{L-2Z(L)+1.2},
$$
below $.00001$ and $.0022$. In the case $2^h>M$, use $u=h-1$, $p'=\min(h+1.585,L+.01)$ and $Z(L)\ge.89L$. We have $m+v+128k\le2^{p'+2}$ since $h\ge7$. With $w=(p'+2.5-(k-2)/2-.58\cdot.89L)_+$, the coefficient per block has log at most
$$
 \log c_0+k(p'+2)+w^2+1.2w+L-k\log(128k)-.89uL+u(u-1)/2+.1u.
$$
This is convex on the two intervals in $h$ cut at $L-1.575$. At $7,L-1.575,L$ it is at most $-L/2$ by substitution at 54 and comparison of the resulting quadratic or linear functions thereafter. Thus the sum of these coefficients is below $.00001$.

The total nonordinary coefficients are below $.009,.013$ respectively. Taking maxima over successive doublings from $2^{54}$ gives ratios at most $1.008/.991,1.008/.987$, both below $2^{.031}$. This proves the claimed bounds for $j=2,8$ with room for rounding $L$ upward. Apply Hölder for the intermediate powers and $m+256\ge256$ for powers zero and one.
