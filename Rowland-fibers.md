# A product formula for the fibers of prepending one unit

This follows the [same-length cancellation](Rowland-prepending.md). Use construction order and the [gap rule](Rowland-paired-margins.md). Take $n\ge1$ throughout, and use only nonempty profiles. For each profile $G$, form $F(G)$ by scanning its gaps. Keep the first gap. At a later gap $g$ with current length $T$ and previous output gap $h$, if $g\le T+1$ and $h\mid g$, write $g/h$ copies of $h$. Otherwise retain $g$. Length is unchanged. The output $H$ is again a profile. Its marks include every original mark, so retained constrained selections are available. The preceding output gap is no larger than the preceding input gap. Hence the retained gaps are at least the last output gap, and strict ones are not its multiples. A replacement just repeats the preceding gap.

The image consists exactly of profiles $H$ to which one may prepend a unit. At every change of gap in $H$ of size at most $T+1$, the new gap is not divisible by the preceding gap. These are precisely the changes that need the divisibility test after prepending the unit, with the case $g=T+1$ now selecting the whole length. The other changes stay ordinary. Conversely every such $H$ is fixed by the scan.

## Local choices

Fix such an $H=F(H)$. Call a run $h^v$ of $H$ starting at length $T$ special if $h=T+1$. Within each such run list the ranks $1\le i<v$ for which the mark $T+ih$ is used as the overlap of a later strict increase. In other words, the later gap is the length preceding it minus $T+ih$. Call the rank set $B$. Write $b(v,B)$ for the number of profiles of length $v$ with all ordinary excesses equal to one, containing $B$ among their marks. The constant unit profile always qualifies.

Then
$$
 \# F^{-1}(H)=\prod_{\text{special runs}} b(v,B).
$$
Indeed, a run of $H$ originates from a list of multiples of $h$, starting with $h$. If any multiple is larger, consider the first, following $j$ copies of $h$. It was an ordinary increase in $G$ since a strict one could not be a multiple. The scan requires this gap to equal $T+jh+1$. Hence $h\mid T+1$. At every legal run start, $T+1<2h$: the ordinary case is immediate, and at a strict constrained start $T<h+h_{\rm prev}\le 2h-1$. Thus $h=T+1$.

In a special run divide the original gaps by $h$. After a divided prefix of length $r$ the old total is $(r+1)h-1$. A following multiple of $h$ that was ordinary and flattens must have divided size $r+1$. A constrained increase with divided size at most $r$ of size $k$ has overlap $T+(r-k)h$, selects a suffix within that run, and has exactly the divided divisibility test. Repetitions correspond. This proves normalization. Every requested mark must be present.

Conversely, replace each special run by any of the indicated profiles multiplied by $h$. A boundary with the next run preserves its availability by the requested marks. Its new preceding gap is a multiple of the old one, so divisibility cannot newly arise at a strict boundary. For order, if the final divided gap is $d$, the next boundary gap, when present, exceeds $(v+1)h-1-h=vh-1$ by the strict inequality on adjacent changes. It is at least $vh$, whereas the last substituted gap is at most $vh$, with equality requiring $d=v$ and hence $v=1$. The original boundary was strict. Thus every substitution is legal and the scan recovers $H$.

## The signed weight

Define $e(H)$ to be zero if a gap equals the preceding total outside the first run of units, and otherwise one, subject to one more test. When $H$ starts with a unit run of length $v$, require $v$ and all the requested ranks for this run to be odd. If the requirement fails set $e(H)=0$.

Then
$$
 a(n+1)-a(n)=\sum_{\substack{|H|=n\\F(H)=H}}
 \left(1+e(H)-\prod b(v,B)\right).
$$
There is one possible prepending of a unit per fiber. For an increase of the first gap by one, the same-length test forbids every zero excess and every linked pair of unit excesses starting outside the initial run. A nonconstant normalized decoration always starts with units and its first larger gap has excess one. Hence such a decoration is excluded outside the initial unit run. Two adjacent special runs in the fixed point are impossible since the second would start at gap $(v+1)h$ and flatten. The initial unit run, when present, admits just the list $1,2,2,\ldots,2$ if the odd-rank test passes. Indeed an increase of its first gap must leave a profile starting at gap two with no further ordinary increases, which forces every gap to equal two. Conversely the indicated list has no zero excess and no forbidden later linked pair. After this initial decoration a distinct boundary cannot have excess one since the original unit run would then have been flattened. This proves the claimed weight, including when there was no initial unit run.

The formula gives no pointwise sign on its own. In particular a long unit run with no later requirements can have many decorations. For example $H=(1^5)$ has three decorations, $e=1$ and weight $-1$, whereas $(5)$ has weight $+1$.

Independent static review checked the two formulas for nonempty fixed points. Run python3 center/fiber.py 65 from the unpacked [check](Rowland-fibers.zip). It checked all 87225 nonempty profiles in 62579 groups through length 65, including the predicted count of first-gap increases in each group. The resulting first difference at 65 was 332.
