# A proposed cutoff of $2^{48}$

Use the [pointwise decomposition](Rowland-64.md) with its definitions of $n,N,L,X,C_0,x,h,s,t,u,v$. This note covers $48\le L<64$. The proof is informal and assumes the earlier computer-assisted bounds. Keep the main terms with lower bound $.861 C_0$. All costs are in units of $C_0$.

## Comparisons

Use the [smaller marked counts](Rowland-constrained.md), including $A_j,W_j,P_j,R_j$, and [the differential comparison](Rowland-differential.md). For $8\le d\le1152$ let
$$
 c_d=1.01(8/d)^{K(L-\log_2 d)-.01}.
$$
This bounds $C(\lfloor n/d+100\rfloor)/C_0$. If the numerator argument exceeds $X$ use the adjacent bound directly. The rounding factor from the shifts is below 1.001, so one can also absorb a shift up to $64\cdot2^{21}$ in place of 100 when $d\le24$, by the adjacent bound. Put
$$
 s_{jd}=\sum_{(u,g)\in P_j}u c_{dg},\qquad
 \delta_j(l)=\sum_{(u,g)\in P_j}u g^{-K(l-\log_2 g)+.011}.
$$
Use $s_{jd}$ to charge marked constrained counts at $n/d+10$, only where $dg\ge8$. For $l\ge35$, $\delta_j(l)$ bounds $S_j(y)/C(y)$ at $y\ge2^l$ through $2^{64}$ by the differential comparison, absorbing the shift of 16 by the extra .001 in the exponent.

For an old profile at $s$ with $j$ independent marks at borders $b_i$, the length condition
$$
 ds+\sum_i q_i(s-b_i)\le N
$$
allows a charge
$$
 T(d;q_1,\ldots,q_j)=s_{jd}+\sum_{I\subseteq[1,j]} A_{|I|}c_{d+\sum_{i\in I}q_i/2}.
$$
For a free ending at $s$ take $I$ to be the proper marks. For a constrained ending charge all. We use $j\le3$. The empty profile can be charged separately. When integrating a decreasing affine factor as in the earlier proof, apply the rule to each summand, with the appropriate length factor. For a constrained summand this uses $\sum_{i\le Y}C(i/g+16)\le(g/2) C(2Y/g+40)$, from integration and the binary recurrence. Thus allow three times the constrained component in an integrated charge, as well as a negligible initial segment below $2^{24}$. All powers with $d>8$ decrease from 48. Products with $N$ or $2^L$ below use $d\ge32$, so these too decrease.

## Signed shell

For each of the three errors use $H=\lceil n/2^{24}\rceil$. At constrained endings the same split as before costs
$$
 2s_{0,7}+s_{1,7.5}+(6W_2+15W_1)c_{14}<.006.
$$
Free endings with marks below $H$ cost at most $1.01 (L+2) A_1/2^{24}<.007$ by the adjacent comparison as before. Whole free marks cost at most $A_0c_{14}$ by alternation.

For a remaining mark already present at the last constrained step let $h'$ count the subsequent free steps. Then $1\le h'\le21$ and $t\le Y=n/(8-2^{-h'})+2$ since $b<t/2^{h'}$. The constrained length is at least $H\ge2^{24}$. For each term $(u,g)\in P_1$ its cumulative cost through that initial length budget $y$ is bounded by $uC(y/g+16)$, valid also below $H$ by the restriction. Use the ordinary propagation rule in the smaller marked count note. After $h'$ steps the cumulative bound through $Y$ is
$$
 u g^{h'} C(Y/g+20\cdot 2^{h'}).
$$
At a single length $t\le Y$ the bound instead is $u g^{h'-1} C(Y/(2g)+20\cdot2^{h'-1})$ by the final free step. By the doubling bound this latter $C$ is at most $(L+2)g/Y$ times the former $C$, allowing a shift by two in the former argument. The number of lengths is at most $Y-X\le1.001 Y\,2^{-h'}/8$. Thus the charge is at most
$$
 \sum_{h'=1}^{21}\sum_{(u,g)\in P_1}
 1.05 u g^{h'} c_{(8-2^{-h'})g}\min(1,(L+2)2^{-h'}/8)<.017 .
$$
Each term decreases with $L$, including the linear factor, by $K'>.94$ on the relevant arguments. For a mark created freely with all subsequent steps free, fix the first following length $v'$ and all later lengths through $t$. As before the eligible marks form an interval and alternation costs at most $A_0C(v'/4)$. This is bounded by the same first ordinary propagation from a fictitious cumulative input $A_0C(y/2+16)$. The same display with just $(20,2)$ costs below .00001. Hence all three shell costs together are below .091.

## Previous weight at least 128

For $x=2,3,4,5,6,8$ use the stripping argument of the earlier proof with $j=\lfloor\log_2 x\rfloor$, $k=\min(7,8-j)$. Improve the cost by distinguishing the strict choices using the 256-piece convex chord at $\beta=1/2$ with one extra atom. The result per newest shape and degree is at most
$$
 c_{(x+1)1.5^k} W_{j+k}(1.01\cdot.142^k+2^{-54})
 +4c_{(x+1)1.5^7}\sum_{r<k} W_{j+r} .33^r 1.5^{12(7-r)}.
$$

Write $g_i$ for the chord growth assigned to the first gap of strict run $i$, either 1.5 or $1.5+a/512$ for $0\le a<256$. The full growth is at least $(1+v_i/2)g_i/1.5$ for multiplicity $v_i$. The old proof's product of marking and choice bounds can charge a fraction $1/64$ of one current shifted gap count to the extra atom and $1/256$ to each chord bin. For a given future growth budget, induct backwards over the remaining fixed multiplicities. At each step the remaining upper count increases with the current gap count and the remaining budget. A choice at smaller growth therefore has the larger upper cost. The product bound follows by $m+64+\sum v_i\le (m+64)\prod(1+v_i/64)$.

Write $D=N/((x+1)1.5^k)$ when $r=k$ and $D=N/((x+1)1.5^7)$ otherwise. In the shorter case the product of the multiplicity growth factors alone is at least $1.5^7$ from $h\ge128$, including any extra repetitions of the last free gap. Normalize total growth by the corresponding $1.5^k$ or $1.5^7$ to get $R\ge1$. Stripping leaves at least the last free step, hence a nonempty profile. Consequently $R>D$ cannot contribute. We have $D>2^{40}$. For $1\le R\le D$ use $C(\lfloor D/R\rfloor)/C(\lfloor D\rfloor)\le2R^{-12}$, and for $r=k$ also
$$
 C(\lfloor D/R\rfloor)/C(\lfloor D\rfloor)\le1.01 R^{-29}+2^{-54} R^{-12}.
$$
For $R\le16$ the latter follows by the differential comparison since $D/16>2^{36}$. Above 16 first take the reduction by 16, then use exponent 12 for the rest. The exponent 12 bound from any starting argument $D'\ge2^{36}$ follows for reductions up to four by differential comparison and thereafter by $u=\lfloor\log_2 R\rfloor$ doublings. Indeed $u(36-\log_2 36-.1-(u-1)/2)\ge12(u+1)$ for $2\le u\le36$. For larger starting logs check both endpoints in $u$ in the same way. Floors can use $\lfloor D'/2^u\rfloor=\lfloor\lfloor D'\rfloor/2^u\rfloor$.

The factors per strict run at powers $p=12,29$ are bounded respectively by $.33,.142$, using
$$
 \left(\frac1{64}+\frac1{256}\sum_{a=0}^{255}(1.5/(1.5+a/512))^p\right)
 \sum_{v\ge1}(1+v/64)^8(1.5/(1+v/2))^p .
$$
Use the first 64 terms and the same integral tail as before. The extra repetition sum still costs at most two. This yields the displayed charge. At weights four and eight use a single shape with equality allowed, elsewhere $a(x-1)$. Charging only the two negative degrees now costs less than .008 combined.

## Short pairs and single weights

Here are details of the remaining budget. The finite arithmetic at $L=48$ is recorded in table48.py in the [normalized count archive](Rowland-normalized-verification.zip), as a convenience for checking the inequalities. The margins below round outward. Put $j_x=\lfloor\log_2 x\rfloor$ and let $b_x=a(x-1)$ except $b_8=1$. The last convention uses the entire shape $abacaba$ allowing letters to coincide.

For $x=2,3,4,5,6,8$ take in order $h_0=4,3,2,5,2,3$. For $h_0\le h\le63$, put $d=(x+1)(h+1)$. Use
$$
 b_x a(h-1)\sum_{p=0}^{j_x}\binom{j_x}p h^{j_x-p} A_{p+j_h}
 \begin{cases}
 (12/x)c_d & x\mid12,\\
 d c_{d/2}/((x+1)h)&x=5,8 .
 \end{cases}
$$
This expands the number of mark choices $(m+1+h)^{j_x}$ at the newest step. In the second line the two negative degrees cost at most $2(N-ds)_+/((x+1)h)$ by the range of the preceding increment. For $64\le h\le127$ replace the sum by $2^{j_x} A_{\min(8,j_x+j_h)} (N/d+1)^{(j_x+j_h-8)_+}$, since $m+1+h\le2(m+64)$ and $m+1\le s+1$. Here an extra ninth power, when needed, is taken from the old letters before bounding the newer choices. The six totals combined cost below .038. For $x=5,8$ at $h\ge64$, use $W$ in place of $A$ for the shifted powers, and likewise for the other four weights. All relevant orders in this range are at least four.

The [normalized tail estimate](Rowland-normalized.md) handles $x\ge64$ at the four original degrees, and single large weights in the polynomial and weight-one terms below. When applied to a fixed target $t$ in the latter terms, it suffices to take $n'=t$ as the reference length. All such $t$ are within ten of $n/6,n/8$ or $n/2$, so lie above $2^{39}$ and their comparison counts are at most $C_0$.

* At $x=1$ the ordinary part and the translations by divisors of six work as before. Use $2(T(10;4,2)+A_1 c_{12}+\sum_{i=7}^{63}a(i-1)A_{j_i}c_{2(i+1)})<.019$ for the remaining short terms.
* For $x=2,3$ with $h=1$ the polynomial cases cost less than .001, using $128(A_0c_{12}+\sum_{i=2}^{63}a(i-1)A_{j_i} c_{6(i+1)})$. The old letter for weight two gives the main signed expression as before. For weight three charge $4T(10;2)<.033$.
* For $(x,h)=(2,2)$ use the same three options for $b$ as in the earlier proof. The total is bounded by
$$
 2(s_{0,9}+A_0c_{18}+A_1c_{10.5}+s_{1,9}+T(10;4)+T(11;4,1))<.074.
$$
* At $(2,3)$ and $(3,2)$ the earlier palindrome has one independent letter. If the newest letter is a newly created border there are at most $h$ options. Otherwise a second old letter is marked. In the affine length each old letter has a positive integer coefficient on its complementary period, since the total length is $2x$ times the preceding length minus at most $x-1$ prefix contributions. Setting all old letters equal to $s$ gives a lower bound $12s$ before increments. Thus the costs together are at most $26T(12;1)+10T(12;1,1)<.009$.
* For $x=4,6$ at $h=1$ use $3(A_0c_{10}+T(11;1)+T(12;2)+T(13;1,2))+2a(5)A_2c_{14}<.013$ by separating the letters equal to $t$.

## Weight five

For $h=2,3,4$ the same estimate as in the previous proof gives less than .001. The letters $t$ and $s$ for $h=1$, all old letters below $s<n/32$ and the constrained case at $s\ge n/32$ together cost less than .001, using the earlier display with the new $\delta_1$. For the remaining free endings split proper letters as follows.

* For $b\le s/256$, the length is at least $(20-4/256)s+10u+5v$. The cost is below $A_1 c_{10-2/256}<.228$ by integration.
* For larger marks, any last constrained step at or after the marked stage is above $n/8192$ and has at most seven subsequent ordinary steps. Thus these marks cost at most $7\delta_1(L-13)c_9<.003$ by the same propagation as in the earlier proof.
* For marks created freely and followed only by ordinary steps, there is at most one per profile in each interval $(s/2^{r+1},s/2^r]$. With $2\le r\le7$, use $\sum_{r=2}^7(1-.2/2^r)A_0 c_{10-2/2^r}<.044$.
* In the first interval $(s/4,s/2]$ the mark must be the immediate predecessor, since two ordinary steps would make it smaller. For fixed $s$ sum over that predecessor $b$, whose number of free endings $F(b)$ is nondecreasing. At degree $j$ the count of positive solutions of $20s+10u+5v-4b=j$ is
$$
 [b\equiv j\pmod 5]\,(n-20s+4b)_+/10+O(1)
$$
with error at most four, supported on $s\le N/18$. Replacing $j$ by $n$ only in the positive part costs at most $13/10$ and the remaining rounding error is below two. Over four degrees the errors cost at most $16 A_0 c_{18}$ by counting immediate predecessors. The coefficients on the positive part have period five, sum zero and partial sums bounded by four. Since $F(b)(n-20s+4b)_+$ is nondecreasing, summation by parts costs at most $4N A_0 C(s/4)$ before normalization at each $s$. Summing through $N/18$ by the binary recurrence gives at most $8N A_0 c_{36}$. Both costs together are below .00001.

## Weights seven and higher

For $x=7$ and constrained $t$ use $s_{2,8}$. For $x=7,8$ and $t=2s+u$ with at least one new letter retain the earlier coprime or gcd bound. If all letters are old, apply the integrated rule to the shape with frequencies $q=(4,2)$ or $(4,2,1)$. The length before increments is $(3x+1)s+\sum q_i(s-b_i)$. The four degrees are distinct modulo $x$ and $u$ has slope $2x$. Each integrated prefactor is at most one, since even after splitting the proper marks the length factor is at most $4x$. Writing $T^*$ for $T$ with its constrained component tripled, these charges are
$$
 s_{2,8}+12A_1 c_{16}+T^*(11;2,1)<.028,\qquad
 28A_2 c_{18}+T^*(12.5;2,1,.5)<.003 .
$$

At $x=8,h=2$ the preceding slope $y$ in the final length lies between 18 and 32. For $8\nmid y$ use four times the number of patterns and $d=27$. If $y=32$ all letters are old, yielding length at least $41s+32u+8v$. If $y=24$ at least one letter is new, leaving at most two old assignments besides the letter in the preceding step. The length is at least $33s+24u+8v$. Indeed when all old letters equal $s$ every newly created border of slope $r$ in $u$ equals $(r+1)s+ru$, giving length $(y+9)s+yu+8v$ before allowing any proper old letters. In both divisible cases only one degree is possible and integration costs at most one times the appropriate moment and comparison count. The total charge is at most
$$
 4c_{27}\sum_{p=0}^3\binom3p2^{3-p}A_{1+p}+26 A_3c_{16.5}+A_4c_{20.5}<.001.
$$

At $9\le x\le31$ use the same canonical enumeration as in the preceding draft. Each string with frequency list $q$ of length $f$ costs $2T(x+1;q)$ through weight 12 and $2A_f c_{x+1}$ thereafter. Use $2a(x-1)A_{j_x} c_{x+1}$ for weights 32 through 63. These three ranges together cost less than .041.

The newest weight tail, large single weights in the polynomial and weight-one terms, and all short cases with empty initial profiles or the initial segment below $2^{24}$ in the integrated constrained comparison fit in .0001 together. For the latter two allowances even $2^{60}N A_3 C(2^{24})/C_0$ suffices as an upper charge, by the size of the short lists and the earlier empty-profile estimate. This is below $10^{-6}$ by differential comparison at $2^{24}$. The sum of the above costs is below .70. Subject to the earlier hypotheses this proves the required inequality in the stated interval. It does not settle the smaller lengths.
