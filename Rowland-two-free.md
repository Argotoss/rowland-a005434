# A positive part of the second difference by initial unit runs

For any nonempty profile $G$ in construction order whose first gap is at least two, let $h(G)$ be the minimum of its first gap and all common excesses of linked ordinary steps. An ordinary step at current length $t$ has gap $t+u$ with positive excess $u$. Two successive ordinary steps are linked if only repetitions of the first ordinary gap intervene. Use the [insertion rule](Rowland-insertion.md). Exactly $0,\ldots,h(G)-1$ initial unit gaps can precede $G$. Pure units are separate. Hence with $A(z)=\sum_{n\ge0}a(n)z^n$,
$$
 (1-z)A(z)=1+\sum_G z^{|G|}(1-z^{h(G)}).
$$
Write $A_t$ for the number of such $G$ at length $t$, and $B_t$ for the subset with $h\ge2$. Use zero at negative indices and at zero.

Consider just the summands for which $G$ consists of a nonempty profile $H$ starting at gap at least two followed by two ordinary steps. Multiply these summands by $1-z^{12}$. At degree $N=n+13$ assume $a(s)\ge a(s-1)$ through $s\le N/4$. The contribution from this family is at least
$$
 \sum_{i\in\{5,7,11,13\}} A_{(N-i)/4}
 +\sum_{i\in\{6,12,16\}} B_{(N-i)/4}
$$
where nonintegral indices contribute zero. For a first failure of the conjecture the induction assumption follows by writing $d(k)=a(k+1)-a(k)$. Directly $d(0)=0$ and $d(1),\ldots,d(12)>0$. For $14\le s\le N/4$, earlier comparisons give $d(s-1)>d(s-13)$.

## Coefficients and end losses

Write $t=|H|$, $h=h(H)$ and $e$ for the excess at the start of the final run of $H$ if it began ordinarily with excess below $h$, or zero otherwise. For successive ordinary excesses $u,w$ the new cap drops from $h$ to $u$ only if $u<h$ and either $u=e$ or $u=w$. Thus the polynomial multiplying $z^{4t}$ is
$$
 P_{h,e}=\left(\sum_{i=0}^5z^{3+2i}\right)\sum_{k=0}^{h-1}z^k
 -(1-z^{12})\sum_{i=1}^{h-1}(z^{4i}-z^{h+3i})
 -[e>0]\left(\sum_{j=1}^{12}(z^{3e+j}-z^{2e+h+j})
 -(1-z^{12})(z^{4e}-z^{3e+h})\right).
$$
Reserve one unit of each coefficient at $3,5,7,9,11,13$ and when $h\ge2$ also at $6,10,12,14,16$. All are available. At each of $4h+3,4h+6,4h+9$ set aside a loss of at most one if the remaining coefficient is negative. The coefficient assertions are checked below.

At any $s$ the number of $H$ with $t+h=s$ is $A_s-(a(s)-a(s-1))$ for $s\ge1$, so at most $A_s$ in the relevant range. The losses at $4s+3,4s+9$ therefore use the reserved offsets $3,9$ at length $s$. For $4s+6$ use $A_s\le B_{s-1}+B_{s-2}$ for $s>2$, and the offsets $10,14$. There is no such loss at $s\le2$. To see the inequality, shorten a first gap $p\ge3$ by one. This remains a profile since every later strict selection reaching the first gap becomes ordinary, all other strict selections stay internal, and a repetition immediately following the first gap becomes ordinary. The original second gap was at least $p$. Restoring one unit before the shortened profile is legal by splitting $p$ into $1,p-1$. Indeed the first repetition of $p$ now selects the entire length and is not divisible by $p-1$, and subsequent choices are unchanged. Thus the shortened profile has cap at least two. For $p=2$ remove the first gap. Every later excess increases by two and there could not have been excess $-1$ since one was not a mark. Hence the stripped profile has cap at least two. The two maps are injective on their respective classes.

## Remaining losses

Every remaining negative unit at offset $j$ has $h\ge6$, $4\le e<h$, $16<j<4(h+e)$. Write $H=U,q^v$ where $s=|U|$, $q=s+e$. Then $U$ is nonempty, $h(U)=h\le s$. Let $r<j$ be a positive offset congruent to $j$ modulo four. Put $w=(j-r)/4$, so $0<w<q$.

For $v\ge3$ take $9\le r\le12$. Put $k=\lfloor(v-1)/2\rfloor$ and replace $H$ by
$$
 H'=U,q^k,\ (v-k)q+w.
$$
The new final gap is ordinary with excess $(v-2k)q+w-s>e$. The cap stays $h$ and the new final parameter is zero or at least five. Since $4|H'|+r=N$, reserve at $r$ as many additional credits as the largest multiplicity of a remaining negative offset for that cap. At fixed $N$ the source profile and offset are recoverable. The preceding run recovers $q,k,U$, and the final gap divided by $q$ recovers $v-k$ and $w$. The degree determines $j$. Multiplicity matters. At $h=25,e=13,j=64$ there are two negative units, seen for instance with $U=(25)$ and $v=3$. The single-credit version fails here.

For $v=1,2$ group by $U,N$. Each such loss requires
$$ N=4(v+1)s+4ve+j. $$
For any eligible offset $r$ below the least possible $j$ in its residue class, a candidate is $H'=U,vq+w$. Its final gap is $(N-r)/4-s$, independent of the loss within that group. Its excess exceeds $e$, hence is at least five. Discard the one possible choice of $r$ at which its excess would equal the final ordinary excess of $U$. Then its cap stays $h$. Different $U$ cannot use the same profile since the last gap is a singleton. For this part use only credits remaining after the preceding reservations including those for $v\ge3$.

## Local verification

For $1\le h\le50$ the elementary integer check fin3.py expands the defining sum over $u,w$ through degree $4h+30$ (the formula above has no higher degree). It performs the reservations and checks the negative offsets. For $v=1,2$ it counts losses by $4ve+j$. An entry at $i$ for $v=1$ can coincide only with an entry at $i-4s$ for $v=2$, with $s\ge h$. Take the maximum combined multiplicity per residue, allowing either alone. Compare with the sum of available positive multiplicities over offsets in that residue below every possible loss there, taking the minimum over final parameters zero or at least five. Subtract the largest available multiplicity for the one forbidden offset.

For $h>50$, telescope the two diagonal progressions. The only possible negative monomials outside $4h+3,4h+6,4h+9$ subtract at $4,8,12$ and, for $e>0$, at $3e+1$ through $3e+12$, $4e+12$, $3e+h$. The initial positive term at offsets 3 through $h+2$ has multiplicity $\min(6,\lfloor(j-1)/2\rfloor)$, so the stated reservations there hold (at 4 the subtraction for $e=1$ is compensated by $z^{4e}$). For $1\le e\le3$ the subtraction at $3e+h$ cancels against the positive diagonal. Thus a remaining loss has $j\ge h+3$, $e\ge4$, $j<4(h+e)$. A loss at an end offset cannot be doubled since $3e+12\le3h+9$, $4e+12$ is a multiple of four and $3e+h<4h$. For each of $v=1,2$ there are at most two solutions from the interval of twelve since $4v+3\ge7$, and one each from the other two monomials. Eight credits suffice. At a fixed offset the interval of twelve cannot meet $4e+12$, so multiplicity is at most two. At parameters zero or at least five the offsets 9 through 12 have at least two additional credits apiece after the initial reservations. At offsets 17 through 48 every coefficient has at least four credits before the one forbidden offset is discarded. There are eight such offsets per residue.

This proves only a partial inequality for a designated family. The other suffixes have not been bounded.
