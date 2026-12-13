"""Reproduce the A005434 screening experiment with Python 3.9+.

Run python3 check_rowland.py, or supply a local copy of the OEIS b-file
as the first argument. No project checkout or third-party packages needed.
The default run checks the first 100 totals independently.
Reference for period-set recursion: Guibas and Odlyzko, Periods in Strings
(1981), and the Kaseorg algorithm https://codegolf.stackexchange.com/a/127038.
This is a numerical test, not a proof of the conjecture.
"""
from functools import lru_cache
from pathlib import Path
from itertools import product
from argparse import ArgumentParser
import subprocess

URL = "https://oeis.org/A005434/b005434.txt"


@lru_cache(maxsize=150000)
def count(length, required):
    """Count signatures containing all required periods, grouped by minimum."""
    cap = min(required, default=length)
    return sum(least(length, p, required) for p in range(1, cap+1))


def least(length, p, required=()):
    """Signatures of least positive period p. Include length as a dummy period."""
    if p == length:
        return 1
    if 2*p > length:
        # Nonoverlapping longest border. Strip the first p positions.
        return count(length-p, tuple(x-p for x in required if x > p))

    # A shift testing a full block must be a multiple of the least period.
    if any(x % p for x in required if x <= length-p):
        return 0
    rest = tuple(length-x for x in required if x > length-p)
    return primitive(p, length % p, rest)


@lru_cache(maxsize=150000)
def primitive(p, r, borders):
    """Keep the short borders, discarding roots that repeat a proper divisor."""
    size = p+r
    req = tuple(sorted({size-h for h in borders} | ({p} if r else set())))
    return count(size, req) - sum(
        least(size, d, req) for d in range(1, p//2+1) if p % d == 0
    )


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("file", nargs="?")
    args = parser.parse_args()
    data = (Path(args.file).read_text() if args.file else
            subprocess.check_output(["curl", "-fsSL", "--max-time", "30", URL], text=True))
    a = {int(s.split()[0]): int(s.split()[1]) for s in data.splitlines()
         if s.strip() and s[0].isdigit()}
    for n in range(1, 17):
        signatures = {tuple(p for p in range(1, n+1) if w[p:] == w[:-p])
                      for w in product((0, 1), repeat=n)}
        assert len(signatures) == a[n]
        for p in range(1, n+1):
            assert least(n, p) == sum(s[0] == p for s in signatures)
    print("Exhaustive binary-word check passed for lengths 1 through 16.")
    end = 654
    for n in range(1, 101):
        assert count(n, ()) == a[n], n
    print("OEIS totals reproduced through length", 100)
    for cutoff in (11, 12):
        head, bound = {}, {}
        for length in range(1, end+1):
            small = range(1, length//(cutoff+1)+1)
            tail = sum(least(length, p) for p in small)
            bound[length] = sum(a[p+length%p] for p in small)
            assert tail <= bound[length]
            head[length] = a[length]-tail
        results = []
        for n in range(1, end-12):
            delta = head[n+13]-head[n+12]-head[n+1]+head[n]
            cost = bound[n+12]+bound[n+1]
            margin = a[n+13]-a[n+12]-a[n+1]+a[n]
            assert margin >= delta-cost
            results.append((delta-cost, n, delta, cost))
        misses = [n for slack, n, _, _ in results if slack <= 0]
        print(f"Cutoff {cutoff}: {len(results)} tests, failures {misses}")
        print("Minimum (slack, n, head difference, cost)", min(results))
        print("At n=267", results[266])
        assert misses == ([267] if cutoff == 11 else [])


if __name__ == "__main__":
    main()
