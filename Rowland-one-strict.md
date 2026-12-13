# Allowing one strict constrained increase

Use increasing construction order. Let $f$ count profiles with [ordinary run starts only](Rowland-ordinary-runs.md) and $g$ count profiles with exactly one strict constrained increase. Keep the empty profile in $f$. Write $B(t,a)$ for the number counted by $f(t)$ having positive period $a$, including the whole length. Appending $v$ copies of $q>t$ adds $f(t)$ at the periods $q,2q,\ldots,vq$ and $B(t,a)$ at $vq+a$ for each $a$.

The case of $g$ where the final run is the strict one has the following exact generating function
$$
 \sum_{t\ge1}\sum_{a=1}^t B(t,a)\sum_{q>t}\sum_{v,w\ge1}
 z^{t+(w+1)vq+wa}.
$$
Indeed, the preceding run consists of $v$ copies of $q$. Of all its periods, the multiples of $q$ up to $vq$ give only a repetition or a forbidden split. Each remaining choice $vq+a$ cannot split because $0<a<q$ and all the smaller periods are multiples of $q$ or exceed $vq$. Repeat this gap $w$ times. The preceding run, its parent and all parameters are recovered uniquely. Complete the computation of $g$ by allowing an ordinary final run on a shorter profile counted by $g$.

In the [experiment](Rowland-one-strict.zip) the run recurrence and an independent reduced-profile recurrence tracking the number of dropped ordinary slots agree on both counts through 208. The latter also recovers the full counts through 208. Write $E(N)=a(N)-a(N-1)-a(N-12)+a(N-13)$ for the test on any given sequence. With $f+g$ the minimum for $14\le N\le5000$ was three at 16 for even arguments and eight at 15 for odd arguments. All cumulative truncations at one or more strict increases pass through 208.

The complement of $f+g$ fails at nine even and 186 odd arguments through 2688, including 2687. The complement of $f$ fails at 25 odd arguments, the last at 247 in this range. The complement of $g$ fails at 31 even arguments through 280. This rules out a proof by these two independent nonnegative pieces. All sign observations here are finite.
