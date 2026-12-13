# Signed boundary estimates for Rowland’s period-set problem

**Computer-assisted research draft, 12 December 2026.** This draft concerns sufficiently large indices. The quantitative extension below gives an extremely large explicit starting index. The proof and programs are subject to review. They have not been formalized in Lean.

Write $a(n)$ for the number of distinct autocorrelations of binary words of length $n$, $a(0)=1$. Let
$$
 D(n)=a(n+13)-a(n+12)-a(n+1)+a(n).
$$
Eric Rowland's [conjecture for OEIS A005434](https://oeis.org/A005434) asks for $D(n)>0$ for every $n\ge1$.

## How to read the calculation

The analytic ingredients are [Two successive differences](Rowland-paired-margins.md), especially (2)–(4) and (9), and [A one-parameter test](Rowland-renewal.md), especially (10), (12) and (13). These drafts give, with $m=\lfloor n/4\rfloor$,
$$
D(n)/(3B(m))=\begin{cases}U(x_m)+o(1)& n\text{ odd},\\V(x_m)+o(1)&n\text{ even} .\end{cases}
$$
Here $B(0)=1$, $B(n)=\sum_{t<n/2}B(t)$ at positive lengths. Each $x_m$ belongs to $[1,2]$. It suffices for eventual positivity to bound both functions away from zero uniformly, which requires controlling infinitely many terms. Finite truncations can be misleading because the successive signs are correlated.

The key is to follow a profile's descendants after its first crossing of length 2000. For a profile $P$ of length $t$, include both endpoints in the set of borders $\mathcal B(P)$. For $σ=1,-1$ define
$$
 j(P)=(1-σ)/2+σ\sum_{b\in\mathcal B(P)}(-1)^b .
$$
Thus the full signed total at positive lengths differs from the proper-border total by $σ(-1)^t$ per profile. Adding a single free gap preserves the previous sum and introduces one new parity. The harmonic identity $\sum_{u>2t}W_x(u)=W_x(t)$ cancels the inherited part exactly. The new parities alternate over the children in this row. All other children start an unequal larger gap and repeat it, or use a constrained larger gap one or more times. These edges must pay for their full signed statistic.

The document `work/referee/defect.md` in the verification archive proves that $U,V$ are exactly the sums of a finite baseline and the weighted increments crossing the cutoff, including the defect of every subsequent subtree. The finite baselines are bounded by integer comparisons in `baseline.py`. The crossing losses are bounded above in three families.

* For runs of one to eight copies use `work/renewal/proof/signed-proof.md`. This calculation includes the empty parent and allows arbitrarily long children.
* For nine or more copies ending below length 65536 use `work/referee/middle-proof.md`.
* For nine or more copies ending at or above 65536 use the upper bound on the absolute costs of all such lengths from `work/referee/high-proof.md`.

The last two families together cost less than 0.062854 for each sign. Absolute estimates suffice for those families. For the first family it matters that adding a strict gap $p=t-b$ produces length $2t-b$, with the same parity as the selected border $b$. The total number of unfavorable choices is therefore determined up to exclusions by the current signed statistic. The other useful constraint is convexity of the list of suffix lengths. If one long border occurs, the remaining ones cannot all stay close to its length. These two observations make a finite dynamic estimate possible.

## Input enumeration

Represent a profile by the consecutive gaps in its list of periods augmented by both endpoints. Prepends follow the gap rule proved in the first note. Let the initial run consist of $r$ copies of $h$, followed by a tail of length $s$. The next gap may repeat $h$, be freely chosen above the total length, or be a prefix sum greater than $h$ and not divisible by it. Inside the first run every prefix is a multiple of $h$. Beyond the run, if $h$ was free, then $s<h$ and no prefix is a multiple. If $h$ was strict then $h\le s<2h$, and exactly one prefix beyond the run is a multiple. Its index is $r$ plus the index in the tail that produced $h$. This index is recorded upon a strict increase. Thus all index choices are independent of the positive free increments. This gives a positive enumeration and can also replace the signed expansion of Section 5 in the first note.

The histogram first counts profiles ending with a constrained step. Profiles with just one free step have a single run and are counted separately. In all other cases vary the last two free increments starting at one. Once the indices and earlier profile are fixed, the resulting length is $l+A i+B j$, $i,j\ge0$, with positive integer slopes $A,B$. The signed statistic of the proper borders depends only on the two parities. The recursion at a prepend of length $2t-b$ doubles the old coefficients and subtracts those of $b$. For free steps the new coefficient is one. Four parity classes then give progressions of steps $2A,2B$. The histogram code either adds them directly or accumulates starting coefficients before taking prefix sums on these progressions. Only minimum lengths are used to prune. After the penultimate free step of length $s$, the next free step followed by at least one constrained step needs at least $3s+2$, so the earlier parent had length at most $(2000-5)/6$. If a step has just introduced gap $g$, every further gap is at least $g$. This also justifies the extra pruning in the heavy-profile calculation.

The script `hist.py` adds the missing single free steps in order of gap count. New proper borders are exactly the old full borders. It records the current length, gap count, and number of recent free steps capped at five. For at most 36 gaps it also records the exact signed proper sum. For larger counts, `heavy.cpp` accumulates both positive and negative parts on the constrained endings. The script `heavy.py` extends these upper bounds through free steps. For a row with count $C$, signed sum $S$ and individual absolute bound $m$, the positive part summed over the row is at most $(S+mC)/2$. An added $+1$ can raise it by at most $C$, while an added $-1$ cannot raise it. Retain the better bounds, deriving the negative-part bound by subtracting $S$. The two output bounds preserve the exact signed difference and stay below $mC$. The scripts check the total counts and signed differences against the independently tabulated inputs. The gap characterization is shared by the enumerators.

## Reproduction

The verification archive includes the notes, integer inputs, source files and a build script. From the extracted root run `bash reproduce.sh` with Clang supporting C++20, Python 3 and NumPy. Keep floating-point contraction disabled. The long enumeration is included and may take substantially longer than the analytic estimates. Tables generated in native binary format should be used in the same build environment. The elementary function bounds and extreme length estimates are detailed in `work/referee/large160.md`, `work/referee/coarse-proof.md` and `work/literature/envelope.md`. The C++ programs implement a mathematical inequality check using outward-rounded arithmetic. This leaves an independent obligation to inspect the analytic derivations and the correspondence of the code with the inequalities.

## Numerical inequalities and conclusion

The corrected run in `work/renewal/proof/output3` gives the following outward bounds, rounded up here. The first loss column includes the empty parent, the short profiles and the affine bounds on all other parents.

| Sign | Baseline lower bound | Loss for 1 to 8 copies | Loss for 9 or more copies | Resulting lower bound |
| --- | ---: | ---: | ---: | ---: |
| $U$ | 4.7832 | 3.724 | 0.062854 | 0.996346 |
| $V$ | 6.4314 | 3.207 | 0.062854 | 3.161546 |

In particular, subject to the foregoing proofs and computer certificates, the lower limit of $D(n)/(3B(\lfloor n/4\rfloor))$ is at least 0.996346. This would give $D(n)>0$ for every sufficiently large $n$. The archive's principal executable uses the looser cutoffs 4.71 and 6.36, which already suffice for strict positivity. The displayed stronger bounds use the printed subtotals.

The qualitative passage to the limit alone has no quantified remainder. Separate computation gives $D(n)>0$ at every $1\le n\le1987$. No argument yet joins the two ranges. The conditional Lean reduction in the earlier notes still requires its stated hypotheses. This is not a solution of the original all-index conjecture.

## Quantitative extension

An additional argument in the archive gives an explicit but impractical starting index. Its two components use different estimates.

1. For $m$ with $\log_2 m\ge 2^{200}$, the argument in `work/literature/finite_transfer.md` finds a common phase at which each of $(TJ)(m)/B(m)$ and $T(a-J)(m)/B(m)$ differs from its respective limiting function by less than 0.001. Here $J(t)=R(t)+(-1)^t a(t)$ and $(Tv)(m)=\sum_{t<m/2}v(t)$. The proof compares chain-counting simplices directly with the exponential weights and propagates the errors through the run estimates. This part uses `finite_bounds.py` and the same high table as the earlier certificate.
2. For $n\ge 2^{10^{42}}$ the estimates in `work/referee/effective-error.md` put the error of the local formula for $D(n)$ below $(n+13)^{-0.03} B(m)$ and the error on replacing either proper statistic by the corresponding free sum below $(n+13)^{-0.57} B(m)$. They use explicit entropy, fixed-scale and coefficient estimates.

Thus for $n\ge2^{2^{201}}$, both conditions hold with $m=\lfloor n/4\rfloor$. With $N=n+13$, the resulting lower bound is
$$
 D(n)/B(m)\ge 3(0.996346-0.001-N^{-0.57})-N^{-0.03}>0.
$$
This is an informal computer-assisted argument. The unresolved interval in this approach is $1988\le n<2^{2^{201}}$. Its size rules out checking the indices one at a time.
