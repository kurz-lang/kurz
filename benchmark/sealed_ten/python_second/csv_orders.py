from collections import Counter
from dataclasses import dataclass
from enum import Enum, auto

CUSTOMERS = [
    "Miller, Anna",
    "Chen",
    'Bob "Bo" Ray',
    "Silva",
    "Haddad, Omar",
    "Novak",
    "Okafor, Ada",
    "Berg",
]
NOTES = ["", "fine", "call back, please", 'he said "later"', "two\nlines", '"']
HEADER = ["number", "customer", "note", "amount"]
ORDER_COUNT = 40000
MISSING_AMOUNT = "n/a"


class State(Enum):
    OUTSIDE = auto()
    INSIDE = auto()
    AFTER_QUOTE = auto()


@dataclass
class CustomerSummary:
    name: str
    orders: int = 0
    total: int = 0
    best_number: int = 0
    best_amount: int = 0

    def add(self, number, amount):
        self.orders += 1
        self.total += amount
        if amount > self.best_amount:
            self.best_number = number
            self.best_amount = amount

    @property
    def average(self):
        return (2 * self.total + self.orders) // (2 * self.orders)


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def format_euros(cents):
    return f"{cents // 100}.{cents % 100:02}"


def parse_euros(text):
    euros, cents = text.split(".")
    return int(euros) * 100 + int(cents)


def make_order(random, number):
    customer = CUSTOMERS[random.next(len(CUSTOMERS))]
    note = NOTES[random.next(len(NOTES))]
    amount = format_euros(1 + random.next(90000))
    special = random.next(40)
    order = [str(number), customer, note]
    if special == 0:
        order.append(MISSING_AMOUNT)
    elif special == 1:
        order += [amount, "extra"]
    elif special != 2:
        order.append(amount)
    return order


def write_field(field):
    if any(character in field for character in ',"\n'):
        return '"' + field.replace('"', '""') + '"'
    return field


def write_records(records):
    return "".join(",".join(map(write_field, record)) + "\n" for record in records)


def read_records(text):
    records = []
    record = []
    field = []
    state = State.OUTSIDE
    for character in text:
        if state is State.INSIDE:
            if character == '"':
                state = State.AFTER_QUOTE
            else:
                field.append(character)
        elif character == '"':
            if state is State.AFTER_QUOTE:
                field.append(character)
            state = State.INSIDE
        else:
            state = State.OUTSIDE
            if character in ",\n":
                record.append("".join(field))
                field = []
                if character == "\n":
                    records.append(record)
                    record = []
            else:
                field.append(character)
    return records


def main():
    random = Random()
    orders = [make_order(random, number) for number in range(1, ORDER_COUNT + 1)]
    text = write_records([HEADER, *orders])
    print(len(text), text.count("\n"), text.count('"'))

    records = read_records(text)[1:]
    complete = [record for record in records if len(record) == len(HEADER)]
    good = [record for record in complete if record[3] != MISSING_AMOUNT]
    print(len(records), len(records) - len(complete), len(complete) - len(good))

    summaries = {}
    note_counts = Counter()
    for number, customer, note, amount in good:
        summary = summaries.setdefault(customer, CustomerSummary(customer))
        summary.add(int(number), parse_euros(amount))
        note_counts[note] += 1

    for summary in sorted(summaries.values(), key=lambda s: (-s.total, s.name)):
        print(
            f"{summary.name:<14}{summary.orders:>6}"
            f"{format_euros(summary.total):>13}{format_euros(summary.average):>9}"
            f"  #{summary.best_number} {format_euros(summary.best_amount)}"
        )
    for note in sorted(note_counts, key=len):
        print(len(note), note_counts[note])


if __name__ == "__main__":
    main()
