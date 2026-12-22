import csv
import json
from collections import Counter

by_region, by_month, by_product = Counter(), Counter(), Counter()
with open("sales.csv", newline="") as file:
    for sale in csv.DictReader(file):
        amount = int(sale["quantity"]) * float(sale["price"])
        by_region[sale["region"]] += amount
        by_month[sale["date"][:7]] += amount
        by_product[sale["product"]] += int(sale["quantity"])

print("Sales by region")
for region, total in by_region.most_common():
    print(f"{region:<8} {total:>9.2f}")
print("Sales by month")
for month, total in sorted(by_month.items()):
    print(f"{month}  {total:>9.2f}")
print("Best products")
for product, count in by_product.most_common(3):
    print(f"{product}: {count}")
with open("summary.json", "w") as file:
    json.dump({"regions": by_region, "months": by_month}, file)
