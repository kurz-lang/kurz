import json
from collections import Counter

with open("orders.json") as file:
    orders = json.load(file)
totals = Counter()
for order in orders:
    totals[order["customer"]] += sum(item["price"] * item["count"] for item in order["items"])
for customer, total in totals.most_common():
    print(f"{customer}: {total:.2f}")
biggest = max((item for order in orders for item in order["items"]), key=lambda item: item["price"] * item["count"])
print("biggest line:", biggest["name"])
