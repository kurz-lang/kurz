import re
from collections import Counter, defaultdict
from dataclasses import dataclass

DATA = """INV-1 | Ana Khan | 2026-01-15 | 2x Lamp @ 19.99, 1x Desk @ 120
INV-2 | Bo Lee | 2026-02-02 | 10x Pen @ 0.5
oops
INV-3 | Ana Khan | 2026-02-20 | 3x Chair @ 45.25, 2x Pen @ 0.5"""
TAX = 0.2


@dataclass
class Line:
    count: int
    name: str
    price: float

    def total(self):
        return self.count * self.price


@dataclass
class Invoice:
    id: str
    customer: str
    date: str
    lines: list

    def total(self):
        return sum(line.total() for line in self.lines) * (1 + TAX)


invoices = []
for i, row in enumerate(DATA.split("\n")):
    parts = row.split(" | ")
    if len(parts) == 4:
        id, customer, date, lines = parts
        items = [Line(int(n), name, float(price)) for n, name, price in re.findall(r"(\d+)x (\w+) @ ([\d.]+)", lines)]
        invoices.append(Invoice(id, customer, date, items))
    else:
        print(f"line {i + 1} is not an invoice: {row}")
for invoice in invoices:
    print(f"{invoice.id} {invoice.customer:<10}{invoice.total():>9.2f}")
customers, months, sold = defaultdict(list), defaultdict(float), Counter()
for invoice in invoices:
    customers[invoice.customer].append(invoice.total())
    months[invoice.date[:7]] += invoice.total()
    for line in invoice.lines:
        sold[line.name] += line.count
for customer, totals in customers.items():
    print(customer, len(totals), f"{sum(totals):.2f}")
for month, total in months.items():
    print(f"{month}: {total:.2f}")
print(", ".join(name for name, _ in sold.most_common(2)))
best = max(invoices, key=Invoice.total)
print(f"largest: {best.id}, {' and '.join(line.name for line in best.lines)}")
