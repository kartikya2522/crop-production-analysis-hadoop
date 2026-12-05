#!/usr/bin/env python3
# Job (a) reducer: sum value per (item, year).
# Streaming groups lines by item only, so years inside one item
# can interleave -> accumulate in a dict.

import sys, io

sys.stdin = io.TextIOWrapper(
    sys.stdin.buffer,
    encoding="utf-8",
    errors="replace"
)

def flush(item, years):
    for y in sorted(years):
        print(f"{item}\t{y}\t{years[y]}")

cur, years = None, {}

for line in sys.stdin:
    parts = line.rstrip("\n").split("\t")
    if len(parts) != 3:
        continue

    item, year, val = parts

    if item != cur:
        if cur is not None:
            flush(cur, years)

        cur, years = item, {}

    years[year] = years.get(year, 0.0) + float(val)

if cur is not None:
    flush(cur, years)
