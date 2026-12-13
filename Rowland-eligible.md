# Positive recursion with one distinguished period

Let $A$ be the set of positive periods including the full length $t$. Write $E$ for the subset of $p\in A$ with $2p>t$ and no decomposition into a sum of two elements of $A$. At the empty root both sets are empty.

There are exactly two disjoint types of nonempty profiles.

* Start at $t$ and add $t+u$ with $u\ge1$. Then $A'=E'=t+u+(\{0\}\cup A)$.
* Select $p\in E$ and $v\ge1$. Add $v$ gaps $p$. Then $A'=\{p,2p,\ldots,vp\}\cup(vp+A)$ and $E'=vp+(A\setminus\{p\})$.

Indeed $h=\min A>t-p$ for $p\in E$. Otherwise $h<p$ and the periods $h,p$ with $h+p\le t$ imply period $p-h$ by shifting each comparison either forward by $h$ or backward by $h$. Thus $p$ would split. In the new set the first multiple is too short and each subsequent multiple splits. Every $vp+a$ exceeds half the new length, since $p+a>t$. Two upper translates sum to at least $2vp+2h>vp+t$, and a translate plus a multiple exceeds $vp+t$ as well. Two multiples give just $a=p$. Each repeated extension is allowed by the [binary rule](Rowland-binary-step.md).

For uniqueness, for least period $p\le n/2$ undo $v=\lfloor n/p\rfloor-1$ copies. Indeed every prefix of length at least $2p$ has least period $p$, since any smaller period of its initial two blocks would give a cyclic symmetry of the block, contradicting minimality in the entire word. The residual length $t=p+(n\bmod p)$ satisfies $p\le t<2p$, and the first undone extension was admissible, so $p\in E$. For larger least periods use the ordinary case.

For integers $d\ge1,e\ge0$ and a tuple $Q$ of positive integers, form the series $F(d,e,Q)$ over all profiles, weighting each by $z^{dt}$ and selecting distinct members of $A$. If $e>0$ the distinguished selection must be in $E$. Each other coordinate selects a member of $A$ with its own weight in $Q$. Multiply by $z$ raised to the weighted sum of the selected periods. Distinct slots stay labelled even at equal weights. Then $F(1,0,())$ is the generating series sought.

Put $W=d+e+\sum Q$. The empty term is one exactly for $e=0$ and $Q=()$. For the ordinary branch put the positive weights $e,Q$ in a list. Drop none or one of its entries, leaving $Q'$. The contribution for each deletion choice is
$$
 \frac{z^W}{1-z^W} F(d+W,0,Q').
$$
For each multiplicity $v$ independently choose a subset of slots of $Q$ and assign them injectively to $j=1,\ldots,v$. Write $R$ for the remaining slots. Among $R$ choose none or one to equal the old distinguished period $p$, of weight $r$ or zero if none. The contribution for each choice is
$$
 F\left(d, v(d+e+\sum R)+\sum_{i\notin R} j_i Q_i+r,\quad
   (R\text{ with the chosen slot removed})\cup\{e\text{ if positive}\}\right).
$$
All coefficients are nonnegative. Every newly created distinguished weight is at least $W$. Every transition increases $W$ by at least $d$ and the new sum $d'+e'$ is at least $W$. More precisely the constrained increase is at least $d+e$, since $e$ is retained and every old label has multiplier at least one. For the ordinary increase this also holds when the omitted weight is at most $W-d-e$. Even without that last condition, in the ordinary branch $W'\ge W+d$ with $d'=W+d$, so a second step at least doubles the starting weight. In the constrained branch a second step increases the weight by at least $d'+e'$ if constrained. If ordinary, $W''\ge W'+d'$ and this time $d''\ge W'$, so the third step suffices. Thus along any path weights at least double every three steps.

With $k=|Q|$ and weights decreasing, the minimum exponent for $e=0$ is at least $kd+\sum_{i=1}^k i Q_i$. For $e>0$ use $(2k+1)d+(k+1)e+\sum 2i Q_i$. Indeed there must be $m\ge k+1$ positive periods. A profile of all unit gaps has no eligible period for $m>1$. Any other profile has length at least $2m-1$, and its first $j<m$ gaps sum to at least $2j$. If the unit run has $r$ gaps at the short end, each preceding gap is at least $r+1$ because the first growth from unit gaps must be ordinary. This gives the inequalities immediately. Since $E$ consists of periods larger than half the length, its selected member is at least $k+1$.


## Verification

The Lean file RowlandRuns.lean includes the previous RowlandFree.lean declarations. Use it alone in a project containing the original OMA statement. It establishes both directions of the least-period decomposition in fiber_runs, the eligibility formulas in eligible_ordinary and eligible_runs, and the equality of the two cardinalities in count_runs. The generating functions and pruning estimates above are informal.

For the exact coefficient prototype use `python3 state.py 15 32 64 96 128 192 256` in the extracted directory. With 256 as the upper degree, all coefficients matched the independent enumeration. The recursion visited 42,992 distinct states and processed 445,941 edges. This growth rules out naive expansion to the proposed cutoff.

For an independent check of the weight expansion use `python3 weights.py 256`. Starting at $(1,0,())$, use just the constrained branches. At each resulting state the next ordinary factor has weight $x=1+e+\sum Q$. The positive entries $e,Q$ are the frequencies of distinct selected periods, now allowed to include zero at the step before this ordinary factor. Their list is strictly superincreasing in reverse, since the distinguished entry exceeds the sum of those retained. The frequency counts including multiplicity agreed with the independent palindrome generator in compose.py through 80. Through 256 the calculation found 199,278 distinct lists representing 1,497,203 shapes. The upper endpoint alone has 6,405 lists representing 43,283 shapes.
