import json
from collections import defaultdict
from datetime import date

PERIODS = {"monthly": 30, "yearly": 365}
PRICES = {"monthly": 9.0, "yearly": 90.0}
today = date(2026, 12, 22)
with open("members.json") as file:
    members = json.load(file)

print("Renewing in the next 14 days")
for member in members:
    days = PERIODS[member["plan"]]
    left = days - (today - date.fromisoformat(member["joined"])).days % days
    if left <= 14:
        print(f"{member['name']:<8} {member['plan']:<8} in {left} days")

print("Money each year")
groups = defaultdict(list)
for member in members:
    groups[member["plan"]].append(member)
for plan, group in groups.items():
    print(f"{plan:<8} {len(group) * PRICES[plan] * 365 / PERIODS[plan]:>8.2f}")
