"""Measure the signed proper-border statistic of section 8.
Usage: python3 border_test.py /path/to/a005434-1-1160.tsv
The large computation uses a local copy of fast.cpp from jiyongparkphysics.
For a pure Python cross-check this file uses least-period recursion up to 60.
"""
from pathlib import Path
import sys
from check_rowland import count


def main():
    directory = Path(__file__).parent
    a = [1]
    for src in (Path(sys.argv[1]), directory/'extension.tsv'):
        for line in src.read_text().splitlines():
            n, value = map(int, line.split())
            assert n == len(a)
            a.append(value)
    ratios = []
    for line in (directory/'proper.tsv').read_text().splitlines():
        m, total, signed = map(int, line.split())
        assert m == len(ratios)+1 and total == a[m]
        if m <= 60:
            # b=0 is always present. Positive b requires period m-b.
            assert signed == total + sum((-1)**b * count(m, (m-b,)) for b in range(1, m))
        ratios.append((signed/total, m))
        if m in (50, 51, 100, 101, 200, 201, 300, 301):
            n = 4*m
            D = lambda i: a[i+13]-a[i+12]-a[i+1]+a[i]
            print("m, R/a, D(4m+1)/(3a), 1-D(4m)/(3a)",
                  m, *(round(x, 4) for x in (signed/total, D(n+1)/(3*total), 1-D(n)/(3*total))))
    print("Minimum and maximum after m=1", min(ratios[1:]), max(ratios[1:]))


if __name__ == "__main__":
    main()
