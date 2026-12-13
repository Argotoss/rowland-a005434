# Rowland’s 12-step conjecture

**Research note · 11 December 2026**  
[Original question in OEIS A005434](https://oeis.org/A005434) · [Lean target](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a005434.lean) · [Open proof obligations](https://wiki.lefttosolve.com/api/frontier/oeis-a005434)

Let \(a(L)\) count the distinct sets of periods of binary words of length \(L\). A period is a shift at which all overlapping letters agree. A word of length 5 such as 01010 has positive periods 2 and 4 below its length. Including 0 or the length itself makes no difference to the count because those shifts are common to every word.

For any sequence \(f\), write

\[
D f(n)=f(n+13)-f(n+12)-f(n+1)+f(n).
\]

Eric Rowland asks whether \(D a(n)>0\) for every positive integer \(n\). The [2023 paper on growth](https://doi.org/10.4230/LIPIcs.ICALP.2023.100) resolves a separate asymptotic question. It does not give the sign at each individual length.

## A sufficient inequality to try

Give each signature its smallest positive period \(p\), taking \(p=L\) when no smaller shift works. Group signatures by the number of whole blocks \(\lfloor L/p\rfloor\) that fit in the word. Let \(H(L)\) count the signatures with **at most 12 whole blocks** and let \(T(L)=a(L)-H(L)\). This cutoff varies with length. For example, at length 260 the discarded group has \(p\le20\).

Define a bound involving only shorter lengths,

\[
B(L)=\sum_{p=1}^{\lfloor L/13\rfloor}a\big(p+(L\bmod p)\big).
\]

**Proved here as an elementary bound.** For every \(L\ge1\), \(0\le T(L)\le B(L)\).

Fix one discarded period \(p\), put \(r=L\bmod p\), and keep the prefix of length \(p+r\). Its period set determines the original one once \(L,p\) are known.

1. For a shift \(s\le L-p\), at least a full block is compared. A match means the first block is invariant under rotation by \(s\) modulo \(p\). If \(p\nmid s\), it would repeat with the smaller period \(\gcd(s,p)\), contradicting minimality. Thus these shifts are exactly the multiples of \(p\).
2. A larger shift compares just the first and last \(h=L-s<p\) letters. The shorter prefix starts at the same place and ends a whole number of blocks before the word ends. The same comparison therefore holds in the prefix at shift \(p+r-h\).

Consequently two different original period sets with the same least period cannot yield the same prefix period set. Choosing one representative per original set gives the bound on summing over \(p\). This uses the standard periodic-block idea also present in [PR 224440](https://github.com/lefttosolve2/open-math-agents/pull/224440).

**Still to prove.** The following stronger inequality would settle Rowland’s conjecture.

\[
D H(n)> B(n+12)+B(n+1) \qquad(n\ge1).
\]

Indeed, the two positive tail terms can be discarded and each negative tail term is bounded in magnitude by the corresponding \(B\). The appeal of this approach is that we can ignore cancellations among all the highly repetitive words. The risk is that this loses too much for some larger length. Failure of the stronger test would leave Rowland’s conjecture undecided.

## Numerical check and next experiment

I used the [654 published counts](https://oeis.org/A005434/b005434.txt) and calculated the discarded groups using a period-set recurrence. The accompanying Python program checks the counts by least period against all binary words of lengths 1 through 16 and independently reproduces the first 100 published totals. A separate larger run matched the published totals through length 520. These are computations, without Lean certification.

| Maximum whole blocks retained | Cases tested | Failures of the sufficient inequality | Smallest difference after subtracting the bound |
|---|---:|---|---:|
| 11 | 641 | Only n = 267 | −105 |
| 12 | 641 | None | +3 at n = 3 |

At \(n=267\), the 12-block version gives \(7906-5965=1941\). The 11-block comparison uses the corresponding cutoff \(\lfloor L/12\rfloor\) in the sum. It gives \(7912-8017=-105\).

A first test suggests how to exploit the [exact counts for two remainder classes](https://github.com/lefttosolve2/open-math-agents/pull/191500) in the retained groups. Compare the combined contribution of groups with 1, 2, 3, 4, 6 and 12 blocks under the shift by 12, since those block counts divide 12. In a separate calculation the combined difference for those six groups was positive for every n from 1 to 507. But at n = 267 it gave only 3,736 against a cost of 5,965. The other six groups contributed +4,170. Any proof using this split and this cost must preserve some of that positive contribution. A [previous attempt at a period-by-period comparison](https://wiki.lefttosolve.com/api/failures?target=oeis-a005434) already fails at n = 7. The grouped estimate is the open part of the strategy.

Run `python3 check_rowland.py` with internet access and curl, or pass a local copy of the OEIS table as the first argument. The recurrence follows the [period-set counting approach described by Anders Kaseorg](https://codegolf.stackexchange.com/a/127038).
