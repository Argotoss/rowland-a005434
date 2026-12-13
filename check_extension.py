"""Run with python3 check_extension.py /path/to/a005434-1-1160.tsv.
The input table and the C++ program used for the extension are from
https://gist.github.com/jiyongparkphysics/8f2622df1dcd664e57efb24827097a8f
All arithmetic uses Python integers. The counts above 1160 are taken from the
included table. This checks differences and independently recomputes tails.
"""
from pathlib import Path
import sys
from check_rowland import least


def main():
    a = [1]
    for src in (Path(sys.argv[1]), Path(__file__).with_name("extension.tsv")):
        for line in src.read_text().splitlines():
            n, value = map(int, line.split())
            assert n == len(a)
            a.append(value)
    end = len(a)-1
    assert end == 1300
    indices = range(1, end-12)

    def difference(v, n):
        return v[n+13] - v[n+12] - v[n+1] + v[n]

    print("Length and final count", end, a[end])
    print("Tests", len(indices))
    margins = [(difference(a, n), n) for n in indices]
    print("Minimum (margin, index)", min(margins))
    assert min(margins)[0] > 0
    for q in (11, 12):
        head, bound = {}, {}
        for n in range(1, end+1):
            periods = range(1, n//(q+1)+1)
            tail = sum(least(n, p) for p in periods)
            bound[n] = sum(a[p+n%p] for p in periods)
            assert tail <= bound[n]
            head[n] = a[n]-tail
        slack = [(difference(head, n)-bound[n+1]-bound[n+12], n) for n in indices]
        print("Cutoff", q, "minimum (slack, index)", min(slack))
        print("Nonpositive slack", [(n, v) for v, n in slack if v <= 0])
        if q == 12:
            assert min(slack)[0] > 0


if __name__ == "__main__":
    main()
