# Counting by the weights of the latest free steps

This is working mathematics on Rowland's conjecture. The evidence below is finite. We use the gap rule from the adjacent-margin note and the palindrome correspondence in palindromes.md. The latter is included in the verification package.

## A positive recursion by runs

Start at a profile whose newest gap $h$ has so far appeared once in its run. Write $A$ for the set of positive periods including the length and $h=\min A$. If that run began with a strict increase by a constrained gap, put $f=2h$. Otherwise leave $f$ absent. Indeed, if the old length was $s$, in the first case $h\le s<2h$ and $h$ is a period of that tail, so $2h$ is in $A$. In the second case $s<h$.

Count continuations using only constrained steps by their added length. There is a stop, or one can add $m\ge1$ copies of any $a\in A$ other than $f$, and stop. If another distinct gap follows the $m$ copies, it must have the form $p=ma+b$ with $b\in A$, $b\ne a$. When $a=h$ also exclude $b=f$. The total added length to this point is $L=2ma+b$. Continue from the new list
$$
 A'=\{L-ja:0\le j\le m\}\cup\{L+c:c\in A\}
$$
with forbidden value $2p=L+b$.

To check the rule, the periods after adding the copies are the multiples $a,\ldots,ma$ and the translates $ma+c$ for $c\in A$. A strict step must avoid multiples of $a$. If $a>h$ then the original length is less than $2a$ by strict growth, leaving only $b=a$ to exclude. For $a=h$ the list may contain $2h$ as well. After the new gap, translate the list by $p$ and include $p$ itself. This proves the claimed recursion and its uniqueness. Ignoring the second exclusion can count two paths instead of one at added length 20 from $A=\{5,8,10\}$. The comparison in palette.py checks 9,694 continuations, including stops, from 337 states.

## Projection onto border sums

For a profile $P$ of length $t$, include 0 and $t$ in its border set $B_P$. Write
$$
 G(a,D)=\sum_{t,P} z^{at}\prod_{d\in D}\sum_{b\in B_P}z^{-db}.
$$
Each entry of $D$ marks a border independently. We use $a>\sum D$. For a fixed latest weight $x$, take all abundant palindromes of length $x-1$ up to renaming symbols. Assign their distinct symbols injectively to $B_P$. If the letter frequencies are $d_1,\ldots,d_f$, the exponent before adding $xu$ is $2xt-\sum_i d_i b_i$. Convert the injective sum into ordinary products by first allowing the first letter to be arbitrary with the others distinct, then subtracting each case of equality with one later symbol by merging the corresponding two frequencies. This gives a linear combination of $G(2x,D)$ multiplied by $z^x/(1-z^x)$.

For two latest free increments $u,v$ in chronological order, let $s$ be the older palindrome of length $h-1$. Its new border at a palindromic prefix of length $i$ is $L_i=(i+1)(2t+u)-\sum_{j\le i}s_j$ after assigning its letters actual lengths. Each distinct symbol in the newer palindrome (frequencies $g_j$, length $x-1$) is assigned either one of these new borders, injectively, or an old border. The older symbols and the newer symbols assigned old borders are injective separately, with equality allowed between groups. Write $I$ for the assignments of newer symbols to new borders. The final length is
$$
 2yt+yu+xv-\sum_c d_c b_c-\sum_{j\notin I}g_j b'_j,
 \qquad y=2xh-\sum_{j\in I}g_j(i_j+1),
$$
where $d_c$ is $2x$ times the multiplicity of $c$ in $s$ minus the sum of $g_j$ times its multiplicity in the first $i_j$ positions over $j\in I$. Thus $y\ge(x+1)h$ and the remaining mark weights sum to $y-x-1$. Use the preceding conversion twice. The pair series is a linear combination of $G(2y,D)$ times $z^{x+y}/((1-z^x)(1-z^y))$. At $x=1$ the projection before this last factor simply doubles every exponent of the single projection at weight $y/2$.

Code in compose.py generates canonical words by extending each palindrome to its next palindromic prefix. The two possible extensions overlap at an earlier palindromic prefix or introduce one middle symbol. Reject any extension having an intermediate palindromic prefix. To compute $G$, project.cpp handles selections of a whole border by inclusion and exclusion. Each whole mark of weight $d$ subtracts $d$ from $a$. For proper selections the profiles ending freely give $z^aG(2a,D)/(1-z^a)$. For the constrained endings the program sums progressions in the last two free increments, with a separate bounded coin calculation for pure runs. Positive progressions are valid because the proper marks have slopes at most the slopes of the entire length. For one mark it uses a table of fixed-border counts.

One further identity shortens this table. At length $t$ with a required border $b\ge t/2$, $b<t$, put $p=t-b$ and $r=t\bmod p$. Profiles with that border correspond bijectively to profiles at length $p+r$ with required border $r$. Indeed both are restrictions of the infinite repetition of a block of length $p$. Borders shorter than $p$ are identical since the endpoints have the same phase. At length $t$, a border at least $p$ means a cyclic symmetry of that block. A shift by $s$ is a cyclic symmetry precisely when the shifts by $s$ and $p-s$ both match on the block, for $0<s<p$. Equivalently, writing $q=\gcd(s,p)$, all letters agree in each residue class modulo $q$. 
That last condition is visible as period $q$ of the prefix of length $p+r$. Conversely all its borders of length at least $p$ are cyclic symmetries, visible at length $t$ by the same shift. Thus each profile determines the other. Extending an actual representative periodically realizes the correspondence, including at $r=0$.

## Finite test and a stronger target

Write $c_{64}(n)$ for the number with newest weight $x\ge64$, with the empty profile excluded. The gap-index traversal in slope.cpp starts just before the last free step, takes the minimum free increment and tracks the slope of each border in that increment. Restoring the excess increment yields a progression of step $x$. To attain $x\ge64$ at length at most $N$ requires $65t+64\le N$. If the next strict gap is $p$ from current length $l$ and $l+2p>N$, the child cannot have any continuation in range. Such terminal children can be added directly in blocks. The empty initial profile gives divisor counts.

The positive traversal agreed with subtraction of the projected contributions from $a(n)$ through 1792. The combined counts agree with the older independent enumeration through 2000, and extend through 2032. For the finite range $1\le n\le2019$ the calculation gives
$$
 D(n)-c_{64}(n+13)-c_{64}(n)>3B(\lfloor n/4\rfloor),
$$
where $B(0)=1$ and $B(n)=\sum_{2t<n}B(t)$ at positive indices. This even discards both positive terms from the entire tail. The smallest ratio on the left divided by $B$ occurs at $n=603$ and exceeds 3.09. In the new range from 1988 through 2019 the minimum of the unmodified $D$ is 171,172,990 at $n=2003$. The full sequence and the tail are in counts2032.tsv. This is a finite computational test, with no uniform bound yet on the omitted terms. In particular no extrapolation of the observed minimum is justified.

## Reproduction

Run `bash recreate.sh` in the extracted source directory with a C++20 compiler supporting signed overflow traps and Python 3. Use a single machine for the native binary intermediates. The input file d2000 is the earlier signed enumeration. Only the counts at lengths through 1015 enter the new counts, while the remainder of the old table checks the output through 2000. For the special projection at $x=2$, $4t-b\le2030$ with $t>580$ implies $p=t-b\le287<t/2$, so the shortened prefix has length less than 580. The script compares the result with expected.tsv. The release includes the more direct single-weight computation, which matched the two-weight method where both apply. As with the preceding drafts these programs have not been formally verified.
