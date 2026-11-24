#!/usr/bin/env python3
"""puf_analyze.py — compute the 3 standard PUF metrics from logged responses.

Input: one or more text files, ONE FILE PER BOARD, each line = one hex response (e.g. "e3e7").
       Lines like "board=1 run=0 response=e3e7" (from the simulator) also work.

  python3 puf_analyze.py board1.txt board2.txt board3.txt

Metrics:
  reliability  — same board, repeated runs: % of bits that match the board's majority answer (want ~100%)
  uniformity   — % of 1s in a response (want ~50%)
  uniqueness   — avg % of bits that differ between two boards (want ~50%)
"""
import re
import sys
from itertools import combinations


def load(path):
    out = []
    for line in open(path):
        m = re.search(r"([0-9a-fA-F]+)\s*$", line.strip())
        if m:
            out.append(m.group(1).lower())
    return out


def bits(h, n):
    return [(int(h, 16) >> i) & 1 for i in range(n)]


def main(paths):
    boards = {p: load(p) for p in paths}
    n = max(len(r) for rs in boards.values() for r in rs) * 4
    golden = {}

    print(f"{'board':<20} runs  reliability  uniformity  golden")
    for p, rs in boards.items():
        bs = [bits(r, n) for r in rs]
        maj = [int(sum(col) * 2 > len(bs)) for col in zip(*bs)]       # majority vote per bit
        golden[p] = maj
        rel = 100 * sum(a == b for b_ in bs for a, b in zip(b_, maj)) / (len(bs) * n)
        uni = 100 * sum(maj) / n
        gh = format(sum(b << i for i, b in enumerate(maj)), f"0{n // 4}x")
        print(f"{p:<20} {len(bs):<5} {rel:6.2f}%     {uni:6.2f}%    {gh}")

    if len(golden) > 1:
        hds = [100 * sum(x != y for x, y in zip(golden[a], golden[b])) / n
               for a, b in combinations(golden, 2)]
        print(f"\nuniqueness (avg inter-board HD): {sum(hds) / len(hds):.2f}%  over {len(hds)} pairs")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    main(sys.argv[1:])
