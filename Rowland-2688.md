# Streaming the two coefficient counts

Use [the list recurrence](Rowland-list-recurrence.md). A record represents a normalized weight list with a link mask and its multiplicity. Process the records by increasing first coefficient $a$. The only pure record in the group is $(a)$, which is inserted separately. Enumerate the initial unit-run size and the bounded shifted excesses. The new weight is $W$, and the retained suffix has weight sum $h$ with first entry $a$. Thus $W>h$. Combine the contributions first by the retained suffix and links, then by $W$. Every record of length at least two comes from exactly one processing group since the second coefficient in the result is $a$.

Whenever $2W+h+1\le N$, transfer the record to the group with head $W$. This is precisely when there is space to prepend at least one further unit. Otherwise the link mask may be forgotten. More generally $2W+h+1\ge3h+3$, so it is safe to omit the mask at every entry of a row with $3h+3>N$.

For each row first sum the multiplicity at $W$ over positive multiples of $W$. For each retained coefficient $b$ include the factor $1/(1-z^b)$ with a progression sum. Shift by $h$ for the compulsory ones. This gives the full positive-increment generating product. Add all pure records directly as divisor contributions. The part with latest weight at least 64 uses the same calculation with a condition on the **last** coefficient.

## Representation and bounds

In large.cpp take $N\le3069$. At the point of transfer $h\le1022$. By the strict separation of each weight from the sum of those following it, each successive suffix sum is less than half the previous one. Thus the weights following $W$ fit in fields of 10, 9, down to 1 bit. These use 55 bits in total. The first link is always present for a list of length at least two. The other links take at most nine bits.

Within one processing group the known head $a$ is omitted. Before transfer we have only $h\le1534$, so there are at most ten retained weights. The second is below $h/2$ and the remaining ones decrease by the same separation bound on suffix sums. For the nine possible entries after the known head, fields of widths 10 through 2 suffice. Their 54 bits leave space for the nine variable links. No truncation of the stored data is required.

The implementation uses a private temporary directory for buffers of future groups. Progression sums and counts are nonnegative signed 64-bit integers compiled with overflow traps. Run bash large-run from the extracted directory, then python3 finish.py u2688, to compare against the earlier table and calculate the margins. The reference file is the [earlier table](counts2336.tsv).

## Results

The streaming calculation processed 69,887,500 stored states including pure inputs and 40,755,055,030 transitions. It agreed with both earlier columns through 2336. At length 2688 the count is 15,169,920,081,201, including 194,392,630 with latest weight at least 64.

On $2324\le n\le2675$, the minimum of $D(n)$ is 463,714,609 at $n=2343$. After subtracting both favorable large-weight terms the ratio to $B(\lfloor n/4\rfloor)$ has minimum $315267052/38847071$ at $n=2403$. On $1\le n\le2675$ this latter ratio has minimum $84300/27251$ at $n=603$. The arithmetic in finish.py uses exact fractions. This checks only this finite interval.
