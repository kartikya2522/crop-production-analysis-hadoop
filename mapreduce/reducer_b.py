#!/usr/bin/env python3
# Job (b) reducer: count distinct countries per item

import sys, io

sys.stdin = io.TextIOWrapper(sys.stdin.buffer, encoding="utf-8", errors="replace")

cur, areas = None, set()

for line in sys.stdin:
    parts = line.rstrip("\n").split("\t")

    if len(parts) != 2:
        continue

    item, area = parts

    if item != cur:
        if cur is not None:
            print(f"{cur}\t{len(areas)}")

        cur, areas = item, set()

    areas.add(area)

if cur is not None:
    print(f"{cur}\t{len(areas)}")
