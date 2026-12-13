# Extending the exact low range

This continues the [two-increment calculation](Rowland-projection.md). The files use that calculation's counts2032.tsv as previous, its d2000 and allterms, and mk666 from [the 26 calculation](Rowland-26.md). Read and generate the binary files on the same architecture. The original routines for these four inputs are in the earlier archives. Run bash run, then python3 verify.py. A successful verification creates counts2336.tsv. The maximum length is 2336.

## First two weights

At weight one only the count through length 1167 is needed. At weight two one needs all incidences of a border $b$ at length $t$ with $4t-b\le2334$. Through 666 use the constrained incidences and restore ordinary births. The whole border contributes the full count even above 666. Otherwise put $p=t-b$. For $t\ge667$,
$$
 p\le2334-3t\le333<t/2.
$$
Hence the shortening identity in the earlier calculation applies. The smaller problem has length $p+(t\bmod p)<2p\le666$ and required border $t\bmod p$. This uses the first component of each pair in mk666, with the second ignored. At every positive length through 666 verify the empty-border incidence and the alternating sum on proper borders against d2000.

## Intermediate weights

Use the power expansion through 63 and the same two-increment enumeration as before. A single-mark call uses the restored table through 666. The smallest initial exponent less the sum of mark weights is $x+1\ge4$. Removing a whole mark leaves that difference unchanged. An ordinary descent increases it. Thus the maximum requested single-mark length is at most 584. The method sums signed expressions but checks that each combined weight has nonnegative coefficients.

## Large weights

The enumeration trim.cpp uses a pruning test on top of the traversal in slope.cpp. Fix the profile of length $t$ just before the latest ordinary step. At the minimal increment, let $s_i$ be a successive length and $x_i$ its slope in the increment. The sequence
$$
 d_i=s_i-(t+1)x_i
$$
is nondecreasing. Up to the base it is the length. At the ordinary step it stays at $t$. Every subsequent step with overlap at $j$ gives $d_{i+1}=2d_i-d_j\ge d_i$. Thus if $x_i<64$ and $d_i+64(t+1)>2336$ no completion with slope at least 64 can contribute. Further copies in the same run have at least this deficiency. So do children from any earlier overlap in a descending scan, since $d_j$ is nondecreasing in $j$. Their minimal lengths rule out even the terminal contribution. Nonempty base profiles are traversed separately from pure powers at the root.

The enumeration counts 30,155,905,161 contributions of weights at least 64 summed over all positive lengths through 2336. It uses progressions in the ordinary increment. The verifier checks the previous coefficients of the low and high pieces independently before combining them. This is a finite calculation using the earlier inputs. It does not prove a uniform estimate on either piece.

Both pieces agree through 2032. On $2020\le n\le2323$ the least margin is 201,198,631 at 2043. Even deleting both favorable contributions from weights at least 64 gives more than $7.59 B(\lfloor n/4\rfloor)$ throughout this new interval, by direct comparison. The ratio minimum there is at 2283. The earlier threshold $3B$ continues to hold from 1.
