# Rowland’s conjecture · OEIS A005434

Research snapshot from 13 December 2026. **The proof is unfinished.**

The sequence counts distinct self-overlap patterns of binary strings of each length. The conjecture says that the increase from length n to n+1 is strictly smaller than the increase 12 steps later, for every n ≥ 1.

Start with the [research log](Rowland-research-log.md). It records corrections and superseded estimates alongside the latest results.

- The [count table](counts2688.tsv) supports direct checks through n = 2,675. See the [counting method](Rowland-2688.md).
- The [large-index argument](Rowland-36.md) proposes coverage from 589,824 onward, subject to prior estimates and numerical certification. Even if those checks succeed, 2,676 through 589,823 remain unresolved by this approach.
- The [one-increase argument](Rowland-one-asymptotic.md) concerns a restricted class.
- [Experiments](experiments.zip) preserves supplementary source files and selected text results. The latest exploratory work is in scratch/inlet and scratch/lotus. These scripts can depend on local paths or generated data.

The original verification archives accompany the notes. This snapshot omits chat history, local tooling, compiled caches and large intermediate datasets. To verify the snapshot after cloning, run `shasum -a 256 -c SHA256SUMS` from the repository root.
