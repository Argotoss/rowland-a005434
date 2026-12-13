# Palindromic continuation of a gap profile

A profile is the set of all border lengths, including the empty and whole borders. Write $a(n)$ for the number of such sets on words of length $n$, with $a(0)=1$. This number is independent of alphabet size at least two by Guibas and Odlyzko. A step takes a word of length $t$ to a word whose longest proper border has length $t$ and whose total length is $s$. Call the step free if $s>2t$. The proper borders of the new word are exactly the borders of that longest proper border.

For a finite palindrome $w$, say that its palindromic prefixes are abundant when their consecutive lengths $i<j$, including $0$ and $|w|$, satisfy $j\le 2i+1$. This is the finite version of [Fischler’s terminology](https://www.imo.universite-paris-saclay.fr/~stephane.fischler/palindromes.pdf).

**Theorem.** A positive-length profile is specified uniquely by

* a profile $T$ of some length $t\ge0$,
* an increment $u\ge1$,
* a finite palindrome $w$ with abundant palindromic prefixes, on the alphabet $T$ of integers.

The last free step goes from $t$ to $2t+u$. The entire profile consists of the borders in $T$, together with the lengths
$$
L(v)=(|v|+1)(2t+u)-\sum_{b\text{ in }v} b
$$
for all palindromic prefixes $v$ of $w$, including the empty word and $w$. Repetitions count in the sum.

**Proof.** The case $t=0$ has a one-letter alphabet and gives exactly the profiles $0,u,2u,\ldots,xu$. Indeed, immediately after the first free step only the gap $u$ can repeat without a free step, and this remains true at each subsequent stage.

For $t>0$, fix a word $U$ realizing $T$ and use a fresh letter $\#$. For $b\in T$, let $V_b$ be two copies of $U$ overlapped by $b$ letters, of length $2t-b$. For the sequence $w=b_1\cdots b_{x-1}$, use
$$
W(w)=U\#^u V_{b_1}\#^u V_{b_2}\#^u\cdots V_{b_{x-1}}\#^u U,
\qquad W(\varepsilon)=U\#^u U.
$$
This has length $L(w)$. Its borders of length at most $t$ are exactly $T$. Every longer border contains a positive number of full runs of $\#$, since as a prefix it contains $\#$ but ends in a letter of $U$, and as a suffix it begins in a letter of $U$. In comparing prefix and suffix with $k$ runs, the start and end strings of length $t$ always agree. Agreement of the $k-1$ internal separators is equivalent to agreement of their lengths, hence to $w$ having a border of length $k-1$. Because $w$ is a palindrome this is equivalent to its prefix of that length being palindromic.

For consecutive palindromic prefixes $v,v'$ of lengths $i,j$ with $j\le 2i+1$, either $v'=v b v$ and $L(v')=2L(v)-b$, or $v'$ is the union of two overlapping copies of $v$ overlapping by a palindromic prefix $z$ of length $2i-j$ (possibly zero). In this case $L(v')=2L(v)-L(z)$. Thus each further step is constrained.

Conversely, reading the borders of a profile from small to large recovers $T$ and $u$ uniquely by finding the last free step. In reconstructing the palindrome after that step, suppose we have so far built $W(v)$ of length $s$ and the next length is $s'\le2s$. The desired overlap $r=2s-s'$ is a border already known. If $r\in T$, extend to $v r v$. If $r=L(z)$ for an earlier palindromic prefix $z$, overlap two copies of $v$ at $z$. In either case the resulting $W(v')$ is the overlap of two copies of $W(v)$ by $r$ letters. This word has longest proper border $s$. Indeed its period $p=s'-s$ is minimal by the standard gap extension rule, since the current profile and the proposed step are admissible. To see the independence of the representative directly, the $p$-periodic extension has period $p$ minimal iff its first $p$ letters form a primitive block, as $s'\ge2p$. This fails iff the old profile has a positive period $d$ properly dividing $p$: a smaller period together with $p$ on length $s'\ge2p$ yields their gcd as a period by Fine–Wilf, and conversely $d\mid p$ propagates to the extension. Therefore no intermediate palindromic prefix has been inserted. This argument also shows uniqueness, since the overlap identifies the new palindrome in either case.

**Consequences.** Write $x=|w|+1$. At fixed $T,x$ each continuation contributes an arithmetic progression in $u$ of common difference $x$. Its least member is at least $(x+1)t+x$. The number of progressions is at most
$$
a(x-1) |T|^{\lfloor\log_2 x\rfloor}.
$$
Indeed, the palindromic prefixes of a palindrome equal its border set in lengths. This allows at most $a(x-1)$ chains, and for each chain the only free symbol choices occur at jumps $i\to2i+1$, which double $i+1$.

If $x$ is odd, $L(w)\equiv u\pmod2$. If $x$ is even, $L(w)$ has the parity of the central symbol of $w$. For fixed $T,x$ and even $x$, unweighted counts have uniform center by permutation symmetry. For the weighted case, a reflection or permutation of alphabet symbols transforms each length according to their multiplicities.

The first possibilities, where each symbol ranges over all $T$, are

| $x$ | $w$ |
|---|---|
|1| empty |
|2| $a$ |
|3| $aa$ |
|4| $aba$ |
|5| $aaaa$ |
|6| $aabaa$, $ababa$ (constant strings counted once) |
|7| $abaaba$ |
|8| $abacaba$ |

This gives a direct formula for the terms of small weight. It does not settle the pointwise signs in Rowland’s conjecture.

**Exact number of progressions.** Let $\mathcal Q_x$ be profiles of length $x-1$ with every free increment equal to 1. For $Q\in\mathcal Q_x$ let $f(Q)$ count free steps and $r(Q)$ count the free steps $i\to2i+1$ with $i>0$ such that the least period $h$ at stage $i$ divides $i+1$. Then, with $M=|T|$,
$$
C_x(M)=\sum_{Q\in\mathcal Q_x} M^{f(Q)-r(Q)}(M-1)^{r(Q)}
$$
counts all progressions exactly. Indeed each constrained step is forced by the prescribed overlap, and succeeds for every representative. At a free step of a palindrome $v$ of length $i$ the new palindrome $v b v$ has period $i+1$. If there is a smaller one then the gcd $d$ with $i+1$ is a period by Fine–Wilf. Hence $h\le d\le(i+1)/2$; applying Fine–Wilf at length $i$ gives $h\mid d$. In particular $h\mid i+1$. In that case the extra letter $b$ needed to make $v b$ a power of its first $h$ letters is uniquely determined, and precisely that choice is disallowed. If $i=0$ all symbols are allowed.
