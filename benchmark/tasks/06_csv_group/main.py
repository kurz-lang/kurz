import csv
from collections import defaultdict

totals = defaultdict(float)
with open("sales.csv", newline="") as file:
    for row in csv.DictReader(file):
        totals[row["region"]] += int(row["units"]) * float(row["price"])

for region, total in sorted(totals.items(), key=lambda item: -item[1]):
    print(f"{region} {total:.2f}")
