# An exact algorithm using reverse coefficients of gap runs

The objective here is to compute the entire sequence of counts of distinct binary autocorrelations through length $N$. Put $L=\log_2(N+1)$. The following algorithm uses at most
$$
 2^{O(L^{3/2})}
$$
bit operations. This is a count of the work in the algorithm, not a proof of the sign conjecture or a practical runtime guarantee. It avoids enumerating all profiles or all normalized profiles. The argument uses the [binary extension rule](Rowland-binary-step.md) and its [gap formulation](Rowland-paired-margins.md).

## Data recorded for a run

Read the gaps in construction order, starting with the smallest. There are $l$ runs. Run $i$ consists of $v_i\ge1$ copies of gap $g_i$ and starts at length $t_{i-1}=\sum_{b<i}v_b g_b$. There are two possibilities.

* An ordinary run has $k_i=0$ and $g_i=t_{i-1}+u_i$ for an arbitrary positive integer $u_i$.
* Otherwise, choose $1\le k_i\le i-2$ and $1\le r_i\le v_{k_i}$. Its gap is
$$
 g_i=\sum_{k_i<b<i}v_b g_b+r_i g_{k_i}.
$$

The single additional condition on ranks is
$$
 k_i=k_{i-1}>0\quad\Longrightarrow\quad r_i\ne r_{i-1}.
$$
Indeed, a strict constrained increase must be a suffix sum extending beyond the preceding run. A shorter sum is a multiple of the preceding gap. For a suffix extending beyond that run, the amount taken from the older runs is positive and at most $t_{i-2}<2g_{i-1}$. The strict inequality holds at every legal start of a run by the gap rule. Thus the only possible forbidden multiple occurs when this older amount equals $g_{i-1}$. This is impossible for a preceding ordinary run. Otherwise uniqueness of a suffix sum of positive gaps gives exactly the excluded equality. Repetitions within a run are always possible. This proves both that the data are sufficient, by induction, and that each profile gives just one choice.

## Reverse calculation

Fix $l,(v_i),(k_i)$ for now. Expand the final length $t_l$ in reverse order, substituting for $g_l,g_{l-1},\ldots$. Just before substituting for $g_i$ its coefficient is
$$
 D_i=v_i\left(1+\sum_{j>i,\ k_j<i}D_j\right)
       +\sum_{j>i,\ k_j=i} r_j D_j. \tag{1}
$$
In the first sum $k_j=0$ is included. This formula follows by adding the coefficients supplied by each later substitution to the original coefficient $v_i$. Every term at every stage is nonnegative. Hence $D_i>N$ rules out the entire branch, since $g_i\ge1$. At the end,
$$
 t_l=\sum_{k_i=0}D_i u_i.
$$

While processing $i$, every $D_j$ for $j>i$ is already determined, independently of the unchosen ranks with source $i$. Enumerate the possible **values** of the second sum in (1), with multiplicity. For the indices $j$ with $k_j=i$ in increasing order, keep a table keyed by partial sum and last rank. A new rank $r$ adds $rD_j$ to the sum. Exclude the last rank only if the two successive indices are consecutive integers. Discard sums beyond the budget. At the end of the list forget the last rank and combine equal sums. Every rank constraint was internal to exactly one such list. Once $D_i$ is fixed there is no further dependency on the individual ranks from this list, even if they had different assignments. Multiply the branch weight by their multiplicity.

For each completed branch add its multiplicity times
$$
 \prod_{k_i=0}\frac{z^{D_i}}{1-z^{D_i}}
$$
to the output through degree $N$. This only needs univariate progression sums. The empty branch adds one at zero. All choices of the positive ordinary increments are legal by the rank test. Thus the output is exactly $\sum_{n\le N}a(n)z^n$ modulo $z^{N+1}$.

## Bounding the tree

One may generate the run records by extending prefixes and pruning on the length using unit excesses and rank one everywhere, even where that rank assignment is forbidden. These choices give a lower bound because the forward recurrences have only nonnegative terms. This formal lower sequence still satisfies
$$
 g_i\ge v_{i-1}g_{i-1}+g_{i-2}\quad(i\ge3),\qquad
 g_2\ge v_1g_1+1.
$$
Consequently $l=O(L)$ by Fibonacci growth and $\prod v_i\le N$ for nonempty records by $v_l g_l\le N$. Encoding the bit lengths of the $v_i$ and the indices $k_i$ takes $O(L\log(L+2))$ bits, and the values of the multiplicities themselves need just $O(L)$ additional bits. So this many bits suffice to specify a record before ranks.

Let $n_i=\#\{j:k_j=i\}$ for $i>0$. At node $i$ there are at most $\min(N,v_i^{n_i})$ branches. Independently of which values have already been chosen, the logarithm of the product of these bounds is at most
$$
 \sum_i \min(L,n_i\log_2 v_i)
 \le \sqrt L\sum_i\sqrt{n_i\log_2 v_i}
 \le \sqrt{L\left(\sum_i n_i\right)\left(\sum_i\log_2 v_i\right)}
 =O(L^{3/2}).
$$
The total number of nodes is at most this product times $l+1$ per record. Each rank table has at most $N^2$ entries and at most $N$ possible transitions per entry. All counters have $O(L^2)$ bits, even before pruning, by counting at most $N$ choices at each of $O(L)$ ranks and increments per record. Polynomial factors in $N$ and the record count are absorbed in the claimed bound.

## Practical notes

The reverse formula implies $D_i\ge v_i(1+D_{i+1})+D_{i+2}$ whenever $i+2\le l$, since the source of $i+2$ is at most $i$. This can be used to prune a partially expanded record. The reference program uses just the simpler per-coefficient bound and checks the final weight sum.

At any initial sequence of exclusively ordinary runs one can instead carry out the final multiplications by a forward table. Suppose the indices through $c$ are ordinary and the coefficients above $c$ have been substituted. The remaining expression is a sum of $C_i g_i$ through $c$, in addition to the already emitted ordinary terms, where
$$
 C_i=v_i\left(1+\sum_{j>c,\ k_j<i}D_j\right)+\sum_{j>c,\ k_j=i}r_jD_j.
$$
The rank histograms for these $C_i$ are independent. In forward order keep the actual length $s$ and the partial weighted sum $w$. For each $g>s$ add $v_i g$ to $s$ and $C_i g$ to $w$, using the corresponding histogram multiplicity. Both values can be capped at $N$. The choice of this option depends on table sizes. The reference program uses reverse substitution throughout.

## A limitation of listing coefficient vectors

The exponent $3/2$ cannot be reduced in general by a method that explicitly lists all distinct vectors of ordinary coefficients. Fix $p\ge2$ and $m=2^p$. Start with $p$ ordinary runs, each of multiplicity $m$ and each with unit excess. The resulting length is $(m+1)^p-1$. Follow with $b$ strict runs of multiplicity one, with sources $1,2,\ldots,p,1,2,\ldots$ in that order. Every choice of the $b$ ranks in $\{1,\ldots,m\}$ is allowed. The first strict source satisfies $1\le p-1$, and consecutive sources are different. The final length is at most $2^b((m+1)^p-1)$.

For $j>p$ the reverse coefficient $D_j$ equals $2^{p+b-j}$. Now for each $i\le p$ subtract the first term of (1) from its ordinary coefficient, using the supplied ordinary vector and the known later coefficients. What is left is a sum of the ranks at that source times powers of two with exponents spaced exactly $p$ apart. Subtract the same sum with all ranks one and divide by the smallest power present. The base-$m$ digits recover the ranks minus one. Empty sums require no recovery. Hence all $m^b$ vectors differ.

Taking $b=p^2$ gives $2^{p^3}$ distinct vectors through $N=2^{2p^2+O(1)}$. Already at $p=3,b=11$ this yields $8^{11}=8,589,934,592$ vectors through length $728\cdot2048=1,490,944$. This is a lower bound for one particular explicit representation. It imposes no such bound on arbitrary algorithms. In this example the initial ordinary-run table above avoids materializing those vectors.

## Verification

Run graph.py with arguments 64 96 128 160 192. The program compares the full frequency-list histogram, preserving multiplicity, against normalized profiles generated by the no-split binary period criterion in balanced.py. It then checks all ordinary coefficients against the earlier table. At 192 it found 46,387 distinct vectors including the empty vector, representing 215,017 normalized profiles. The separate program strip.py with arguments 96 128 192 also checks each link pattern, finding 48,492 nonempty pairs of vectors and link patterns through 192. These programs are arithmetic checks. The complexity and bijection arguments are informal.
