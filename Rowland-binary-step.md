# A binary proof of the profile extension rule

This argument concerns the autocorrelation sets in the original statement. Define the spectrum of a word to be the set of its periods strictly smaller than its length, including zero for nonempty words. A period $p$ means that positions $i$ and $i+p$ agree whenever both positions lie in the word. The full length is always a period.

Let $B$ be the spectrum of a binary word $U$ of length $t$. To make an extension whose least positive period is $p>0$ and whose length is $t+p$, the new spectrum must be
$$
 \{0\}\cup\{p+b:b\in B\}.
$$
Indeed, once period $p$ is present, positions $i$ and $i+p+b$ agree exactly when positions $i$ and $i+b$ in the prefix agree. Here $0\le i<t-b$. The least period is recovered as the least positive spectrum element, including the full length as a candidate. The original spectrum can then be read back uniquely by subtraction.

## Free step

Suppose $p=t+k$ with $k>0$. If $t=0$, a one followed by zeros has no shorter positive period. Otherwise consider both words
$$
 U0^kU,\qquad U1^kU .
$$
Each has period $t+k$. I claim at least one has no shorter positive period.

Suppose they both have shorter positive periods. Denote the words by $W_x,W_y$ where $x\ne y$ are the respective central bits, arranging their shorter periods as $d\ge e$. If $d<k$, position $t-1$ would have to equal both central bits after shifting by $d$ and $e$ in the respective words. If $e>t$, position zero would have to equal both central bits. Hence $d\ge k$ and $e\le t$.

Take $i=t+k-1$, the last position in the middle block. Then $i-d$ lies in the shared prefix and $i+e$ in the shared suffix. Thus
$$
 W_y(i-d+e)=W_y(i-d)=W_x(i-d)=x
$$
and
$$
 W_x(i-d+e)=W_x(i+e)=W_y(i+e)=y.
$$
No position has this reversed pair of colors. This proves the claim directly for the binary alphabet.

## Overlapping step

Suppose $p\le t$. The exact condition is
$$
 (p=t\text{ or }p\in B),\qquad
 \text{there is no }0<q<p\text{ with }q,p-q\in B.
$$
The first condition permits the periodic extension. Copy position $i-p$ at each new position $i\ge t$. In any such extension, a period $q<p$ implies both periods $q$ and $p-q$ of the prefix. For the latter compare $i$ with $i+p$ and then with $i+p-q$. Conversely assume both prefix periods. To test $i$ against $i+q$, use the old $q$ if both are in the prefix. If just the first is in the prefix, compare $i$ with $i+q-p$ by the old period $p-q$ and then shift forward by $p$. If neither is in the prefix, subtract $p$ at both ends and apply the old period $q$. All these indices lie in range since $p\le t$.

Together these two cases give a positive recursion with each resulting spectrum counted exactly once. In particular $a(n)\ge\sum_{2t<n}a(t)$. No inequality between the two successive differences has been assumed or proved here.

The [Lean verification](RowlandFree.lean) gives the equivalence in exact_step, the lower bound in ordinary_lower and the exact sum in count_step. The three axiom checks report only propext, Classical.choice and Quot.sound.
