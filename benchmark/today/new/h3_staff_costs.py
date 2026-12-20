import csv
from collections import defaultdict

teams = defaultdict(list)
with open("staff.csv", newline="") as file:
    for row in csv.DictReader(file):
        teams[row["dept"]].append(row)
for name, staff in sorted(teams.items()):
    pay = [int(person["pay"]) for person in staff]
    best = max(staff, key=lambda person: int(person["pay"]))
    print(f"{name}: {len(staff)} people, total {sum(pay)}, best paid {best['name']}")
