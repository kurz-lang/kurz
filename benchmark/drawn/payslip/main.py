from collections import defaultdict
from dataclasses import dataclass

BRACKETS = [(100000, 0), (300000, 10), (700000, 20), (1500000, 32), (None, 45)]
PENSION = 5
HOURS = 160


@dataclass
class Employee:
    name: str
    department: str
    rate: int
    hours: int
    children: int


@dataclass
class Payslip:
    employee: Employee
    base: int
    overtime: int
    pension: int
    tax: int
    benefit: int

    @property
    def gross(self):
        return self.base + self.overtime

    @property
    def net(self):
        return self.gross - self.pension - self.tax + self.benefit


def tax_on(amount):
    tax, below = 0, 0
    for limit, percent in BRACKETS:
        if limit is None or amount <= limit:
            return tax + (amount - below) * percent // 100
        tax += (limit - below) * percent // 100
        below = limit


def make_payslip(person):
    base = min(person.hours, HOURS) * person.rate
    overtime = max(0, person.hours - HOURS) * person.rate * 3 // 2
    pension = (base + overtime) * PENSION // 100
    tax = tax_on(base + overtime - pension)
    benefit = min(person.children, 3) * 5000
    return Payslip(person, base, overtime, pension, tax, benefit)


def money(cents):
    whole = f"{cents // 100:,}"
    return f"{whole}.{cents % 100:02}"


def show(slip):
    person = slip.employee
    print(f"{person.name} ({person.department}), {person.hours} hours at {money(person.rate)}")
    lines = [("base pay", slip.base), ("overtime", slip.overtime), ("pension", -slip.pension), ("tax", -slip.tax), ("children", slip.benefit)]
    for label, amount in lines:
        if amount:
            print(f"  {label:<12}{'-' if amount < 0 else ' '}{money(abs(amount)):>12}")
    print(f"  {'to pay':<12} {money(slip.net):>12}")


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


random = Random(11)
FIRST = ["Ana", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal"]
DEPARTMENTS = ["sales", "design", "support", "code", "cooking"]
people = []
for i in range(60000):
    name = f"{FIRST[random.below(8)]} {i + 1}"
    people.append(Employee(name, DEPARTMENTS[random.below(5)], 1200 + random.below(9000), 100 + random.below(100), random.below(5)))
slips = [make_payslip(person) for person in people]
for slip in slips[:3]:
    show(slip)
departments = defaultdict(list)
for slip in slips:
    departments[slip.employee.department].append(slip)
print(f"{'department':<12}{'people':>7}{'gross':>18}{'tax':>16}{'average net':>14}")
for name, group in sorted(departments.items()):
    gross = sum(slip.gross for slip in group)
    tax = sum(slip.tax for slip in group)
    net = sum(slip.net for slip in group)
    print(f"{name:<12}{len(group):>7}{money(gross):>18}{money(tax):>16}{money(net // len(group)):>14}")
best = sorted(slips, key=lambda slip: (-slip.net, slip.employee.name))[:3]
print("best paid:", ", ".join(f"{slip.employee.name} {money(slip.net)}" for slip in best))
