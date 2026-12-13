# Consecutive initial marks and exact cancellation

The [calculation files](Rowland-unit.zip) measure the initial interval of marks without enumerating all profiles. The census uses integer arithmetic. The high grid and period-eight application are exploratory. Use the [insertion rule](Rowland-insertion.md) and [list recurrence](Rowland-list-recurrence.md).

## Restricted enumeration

Fix the exact number $d\ge D\ge1$ of initial gaps equal to one, followed by $m$ other gaps. The case $m=0$ gives precisely one profile at length $d$. Otherwise strip the first $d$ gaps and use a normalized profile for the suffix. Let the ordinary weights be $w_1,\ldots,w_f$ and let $a=w_1$. The first excess of the suffix is strictly greater than $d$. All other excesses are arbitrary positive integers, except that two linked neighboring excesses cannot be equal at a value at most $d$. This follows from insertion since every length from one to $d$ is a period of the pure initial run.

Use inclusion and exclusion on subsets $E$ of linked edges beyond the first slot. Connected blocks, including singletons and the first slot, have weights $b_i$ obtained by summing those of their members. Let $I$ be the set of blocks with at least two members. For fixed $d$ the contribution is
$$
 (-1)^{|E|} z^{d(1+a)}\prod_i\frac{z^{b_i}}{1-z^{b_i}}\prod_{i\in I}(1-z^{d b_i}).
$$
A joined block has one common choice in $[1,d]$. Expand the last product over $J\subseteq I$. Store only the sorted denominator list, $1+a+\sum_{j\in J}b_j$, and $m$. Equal records can be combined before choosing $d$.

For total length at most $N$, the head satisfies $a\le K=\lfloor(N-D)/(D+1)\rfloor$. Generate normalized suffixes in increasing head order with their gap counts and link masks. Since $\sum w_i<2a$, this bounds all required suffix lengths. At $(N,D)=(2000,8)$ there were 634103 normalized states and 334631 denominator and slope keys. Signed 64-bit arithmetic with overflow traps sufficed for the census. This implementation is for $K<256$. The two tests have $K=169,221$.

## Verification and reduced weights

Put $M=1+\#\text{gaps}$ and use $d=0$ when the initial run is shorter than the chosen threshold. Write $O=M-d$. An ordinary step from a nonempty profile preserves $d$ and adds one gap. For fixed $d>0$ subtract the prefix count of parents with one fewer gap through $\lfloor(t-1)/2\rfloor$ to obtain the constrained part. The single gap of length one is exceptional. In the threshold-eight calculation $d^i$ for $1\le i\le4$ is exactly inherited at every ordinary step. At fixed gap count take differences between successive ordinary depths to obtain the six seed classes, using at least five for the last class. Apply the binomial formula to get $O^i$ from the supplied counts and these moments. The code uses 128-bit intermediate differences.

Direct extension by the no-split period rule agrees through length 42 in every class. At threshold one through 340 the five sums of $dM^{j-1}$ for constrained profiles were compared as fractions of the raw moment with a separate traversal of the final two free steps, rounded to five decimals. At threshold eight through 2000 the constrained census is bounded by the previous independent histogram at every length and gap count. The following ratios are cumulative through length 2000.

| $j$ | $\sum O M^{j-1}/\sum M^j$ | $\sum O^j/\sum M^j$ |
|---|---:|---:|
| 1 | .84855 | .84855 |
| 2 | .66965 | .60602 |
| 3 | .35154 | .26562 |
| 4 | .11598 | .06101 |
| 5 | .04430 | .01564 |

The high calculation tracks the first four powers of $O$, and $V_O O^i$ for $0\le i\le2$, with $V_O=\sum_{b\in P,\ b\ge d} b/t$ at length $t>0$. At an ordinary or strict run of multiplicity $v$ take $O'=O+v$. For the proper part $W=V_O-1$ use $W'\le v-1+(1+W)k/(k+v)$ with $k=1$ for ordinary and two for strict. For a seed with $h$ recent ordinary steps use $W\le 1+2^{-h}(O-1-h)$ by summing the recent marks and bounding earlier marks separately. The large-run branch uses the raw count. The previous raw moments through order five agree to the tolerance in profile.py.

## The period-eight displacement

Let $g=(1,-1,0,0,-1,1,0,0)$ and use three independent marks with weights $q=4,2,1$. At each coordinate partition $[0,d]$ into pairs at distance $h=4/q$ and at most $h$ unpaired positions in $[0,h-1]$. Take full blocks of $2h$ from the right and then pair from zero in the remaining short block. Leave all marks greater than $d$ unpaired. The three resulting list sizes are bounded by $O,O+1,O+3$. The sums of the unpaired marks, divided by $t$, are bounded by $V_O,V_O+1/t,V_O+6/t$ respectively.

For an assignment using a paired position switch its first such coordinate. The argument of $g$ changes by four, reversing the sign. This cancels the principal term exactly. In the displacement the two positive parts differ by at most four, so after dividing by 16 the loss is at most $1/4$ per pair. Even charging every assignment costs at most $M^3/8$ before the length sum. The usual rounding charge of $3M^3$ remains separate. These claims apply to the unrestricted triple, including equal marks.

For the other assignments the sum of the weighted displacements divided by $7t$ is at most
$$
 \frac{(7O^2+23O+12)V_O+(8O^2+12O)/t}{7}.
$$
Apply the [direct integral](Rowland-wedge.md) with $a=7$ to this weight, or replace $V_O$ by $O$. Take the minimum of the two uniform estimates and the previous bound. On $2^{20}\le n<1,572,864$ the pilot gives less than .511 through depth seven before charging the switched pairs. For those pairs add at most one twenty-fourth of the rounding allowance at the same depths. The eight rounding charges in the earlier full-doubling survey sum to less than .028. This does not address the recent marks, the survivor, or the principal term. The finite check tests 104 profile and translate combinations including all short block lengths.

## A second cancellation using both differences

Consider a sum of the signed kernel with frequencies $4,2,1$ present, and $j$ other independent labels, for $(x,y)=(8,32),(8,64)$ or $x=16$ alone. The older weight is divisible by eight in the first two cases. At the ancestor $t$ all remaining labels are unrestricted or individually limited to $[0,t/2]$. Intersect each allowed region with the initial consecutive segment $[0,d]$. The number outside is at most $O-1$, also if this segment extends beyond the cap. Put $M=m+1$ as before.

1. If the frequency-one label is in its initial interval, cancel its progression against $1-z$. This leaves at most two adverse endpoints. Use $2M^{j+2}$.
2. Otherwise try the frequency-four label. Its initial interval telescopes against $1-z^{12}$, leaving up to three consecutive endpoints of each type. Because $x$ is even the known frequency-one mark fixes the parity of the adverse degree, so only one of the two adverse types can contribute. Given the other labels, the residue modulo eight forces a parity among the three positions. Use $2O M^{j+1}$.
3. Otherwise try the frequency-two label. Now at most six consecutive positions of a given adverse type remain. At most three have the required parity. Use $3O^2 M^j$.
4. Otherwise use $O^3 M^j$. The two adverse degrees differ by eleven, so at most one contributes per assignment.

These bounds are for the discrete count, before the integration of the older increment in a pair. The contribution at a remaining endpoint has a length threshold no earlier than at the original maximum allowed position, because it is an actual uncancelled summand. Intersections with shorter intervals and disjoint partitions at ordinary endpoints preserve the identities. Do not use the calculation across labels still required to be distinct. The list of powers $8,4,2,1$ at weight sixteen is available without distinctness by repeatedly replacing a palindrome $w$ by $w a w$. This preserves the successive length inequality even when symbols coincide. Similarly the two smaller lists at eight and four may be grouped as unrestricted assignments. When using this grouping allow every subset of labels to use a new endpoint.

The pilot new.py on the next range gives estimates .245, .150 and .009 for these three groups, in order of single sixteen followed by the two pairs in ascending older weight. Empty ancestors and the other patterns are separate. The earlier preliminary table in rebate.py is only used for its integration routine.
