import csv
from collections import defaultdict

paid = defaultdict(float)
with open("payments.csv", newline="") as file:
    for row in csv.DictReader(file):
        paid[row["person_id"]] += float(row["amount"])

with open("people.csv", newline="") as file:
    for person in sorted(csv.DictReader(file), key=lambda row: row["name"]):
        print(f"{person['name']} {paid[person['id']]:.2f}")
