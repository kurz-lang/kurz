from collections import defaultdict
from dataclasses import dataclass

DATA = """2026-01-05,Rent,home,850.00
2026-01-09,Tea shop,food,12.40
2026-01-17,Train ticket,travel,58.90
2026-02-05,Rent,home,850.00
2026-02-11,Market,food,64.15
2026-02-14,Dinner,food,71.00
2026-02-20,refund,travel,-20.00
2026-03-05,Rent,home,870.00
bad line
2026-03-09,Market,food,abc
2026-03-19,Flight,travel,240.50
2026-03-28,Tea shop,food,9.80"""
LIMITS = {"food": 100, "travel": 80, "home": 900}


@dataclass
class Expense:
    date: str
    title: str
    kind: str
    amount: float


def read_expenses(source):
    expenses, problems = [], []
    for number, line in enumerate(source.splitlines(), 1):
        parts = line.split(",")
        if len(parts) != 4:
            problems.append(f"line {number}: {len(parts)} parts instead of 4")
            continue
        try:
            expenses.append(Expense(parts[0], parts[1], parts[2], float(parts[3])))
        except ValueError:
            problems.append(f"line {number}: {parts[3]} is not a number")
    return expenses, problems


def bar(amount, most):
    return "#" * round(amount / most * 30)


expenses, problems = read_expenses(DATA)
months = defaultdict(lambda: defaultdict(float))
for expense in expenses:
    months[expense.date[:7]][expense.kind] += expense.amount
kinds = sorted({expense.kind for expense in expenses})
print("Month   " + "".join(f"{kind:>10}" for kind in kinds) + "     total")
for month, totals in sorted(months.items()):
    print(f"{month} " + "".join(f"{totals[kind]:>10.2f}" for kind in kinds) + f"{sum(totals.values()):>10.2f}")
print()
for month, totals in sorted(months.items()):
    for kind, limit in LIMITS.items():
        if totals[kind] > limit:
            print(f"{month}: {kind} is {totals[kind] - limit:.2f} over its limit of {limit}")
print()
totals = defaultdict(float)
for expense in expenses:
    totals[expense.kind] += expense.amount
most = max(totals.values())
for kind, total in sorted(totals.items(), key=lambda pair: -pair[1]):
    print(f"{kind:<8}{total:>9.2f} {bar(total, most)}")
print()
shops = defaultdict(list)
for expense in expenses:
    shops[expense.title].append(expense)
for title, group in sorted(shops.items()):
    if len(group) > 1:
        average = sum(x.amount for x in group) / len(group)
        print(f"{title}: {len(group)} times, {average:.2f} on average, last on {group[-1].date}")
print("Largest:", ", ".join(f"{x.title} ({x.amount:.2f})" for x in sorted(expenses, key=lambda x: -x.amount)[:3]))
print("\n".join(problems))
