#!/usr/bin/env python3
# Job (b) mapper: emit (item, country) for rows with production > 0

import sys, io, csv
EXCL = {
    "China, mainland",
    "China, Hong Kong SAR",
    "China, Macao SAR",
    "China, Taiwan Province of"
}
sys.stdin = io.TextIOWrapper(sys.stdin.buffer, encoding="utf-8", errors="replace")

for row in csv.reader(sys.stdin):
    try:
        if int(row[0]) >= 5000 or row[7] != "Production" or row[2] in EXCL:
            continue

        if float(row[11]) > 0:
            print(f"{row[5]}\t{row[2]}")  # item, area

        sys.stderr.write("reporter:counter:Crops,PositiveRows,1\n")

    except (ValueError, IndexError):
        sys.stderr.write("reporter:counter:Crops,SkippedRows,1\n")
