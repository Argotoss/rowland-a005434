# Inserting an initial segment before an ordinary step

Use construction order for gap lists. Let $G$ be a nonempty profile of length $s$ with first gap $a$. Mark every ordinary step by its excess $u=h-t$, where $h$ is the new gap and $t$ is the length just before this step. Call two successive ordinary steps linked when the intervening gaps are all repetitions of the earlier gap. Put
$$
 H(G)=\min\big(\{a\}\cup\{u:\text{two linked steps have equal excess }u\}\big).
$$
For any profile $P$ of length $L<a$, the concatenation $PG$ is a profile precisely when the following conditions hold.
$$
 L<H(G),\qquad \{u:u\le L\}\subseteq A(P),
$$
where $A(P)$ consists of its positive periods, including $L$ when positive. This describes all cuts immediately before an ordinary step.

To prove this, use the [gap rule](Rowland-paired-margins.md). The first gap after the cut is ordinary by assumption. Any later repetition or constrained step in $G$ remains legal because the selected sum of previous gaps and the preceding gap are unchanged. At an ordinary step $h=t+u$ with $u\le L$, the sum must extend into $P$ by exactly $u$. This requires $u\in A(P)$. It remains to exclude multiples of the preceding gap.

Suppose the preceding run consists of $v$ gaps $q$, beginning at length $w$. If it was ordinary, write $w=q-u'$ with $u'>0$. Then $h=(v+1)q+u-u'$. Since $1\le u<a\le q$ and $1\le u'\le q$, the only forbidden case is $u=u'$. If it began by a strict constrained step, write $w=q+r$. The preceding gap $b$ at that step satisfies $r<b<q$ by the strict gap rule. Since $q$ is a sum starting with $b$ and including at least one more gap of size at least $a$, we have $q-r>a$. Thus $h=(v+1)q+r+u$ is never a multiple of $q$. This proves sufficiency and necessity. Conversely, stripping an actual segment just before an ordinary step preserves the remaining profile. A constrained sum formerly extending into the stripped part becomes ordinary, and all other tests remain unchanged.

## Exact divisor identity

Strip the whole first run of $d$ identical gaps $p$ when there is more than one run. The next gap must be ordinary because every positive period of a pure profile is a multiple of $p$. With $L=dp$ the period test reduces to divisibility by $p$. Consequently for $n>0$
$$
 a(n)=\tau(n)+
 \sum_{\substack{G\ne\emptyset,\ s=|G|<n\\L=n-s<H(G)}}
 \tau\!\left(\gcd(\{L\}\cup\{u:u\le L\})\right).
$$
Here $\tau$ counts positive divisors. No equal-excess restriction is imposed when the common excess exceeds $L$. Dropping the linked condition entirely would, for instance, permit prepending one unit to gaps $(2,3,6)$, whose last extension would be an illegal multiple.

The program lift.py with argument 60 independently constructs gap lists by the no-split binary extension test. It checks all first-run reconstructions as lists and the count formula against the existing table. There are 60,270 lists including the empty list and 60,008 reconstructions with more than one run. This identity does not give the needed sign by itself.
