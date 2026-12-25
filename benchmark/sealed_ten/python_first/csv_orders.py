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


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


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

    def add(self, number: int, amount: int) -> None:
        self.orders += 1
        self.total += amount
        if amount > self.best_amount:
            self.best_number = number
            self.best_amount = amount

    @property
    def average(self) -> int:
        return (2 * self.total + self.orders) // (2 * self.orders)


def format_euros(cents: int) -> str:
    return f"{cents // 100}.{cents % 100:02}"


def parse_euros(text: str) -> int:
    euros, cents = text.split(".")
    return int(euros) * 100 + int(cents)


def make_order(number: int, random: Random) -> list[str]:
    customer = CUSTOMERS[random.next(len(CUSTOMERS))]
    note = NOTES[random.next(len(NOTES))]
    amount = format_euros(1 + random.next(90000))
    order = [str(number), customer, note]
    match random.next(40):
        case 0:
            return [*order, MISSING_AMOUNT]
        case 1:
            return [*order, amount, "extra"]
        case 2:
            return order
        case _:
            return [*order, amount]


def write_field(field: str) -> str:
    if any(char in field for char in ',"\n'):
        return '"' + field.replace('"', '""') + '"'
    return field


def write_records(records: list[list[str]]) -> str:
    return "".join(",".join(map(write_field, record)) + "\n" for record in records)


def read_records(text: str) -> list[list[str]]:
    records: list[list[str]] = []
    record: list[str] = []
    field: list[str] = []
    state = State.OUTSIDE
    for char in text:
        if state is State.INSIDE:
            if char == '"':
                state = State.AFTER_QUOTE
            else:
                field.append(char)
        elif char == '"':
            if state is State.AFTER_QUOTE:
                field.append(char)
            state = State.INSIDE
        else:
            state = State.OUTSIDE
            if char in ",\n":
                record.append("".join(field))
                field = []
                if char == "\n":
                    records.append(record)
                    record = []
            else:
                field.append(char)
    return records


def main() -> None:
    random = Random()
    orders = [make_order(number, random) for number in range(1, ORDER_COUNT + 1)]
    text = write_records([HEADER, *orders])
    print(len(text), text.count("\n"), text.count('"'))

    records = read_records(text)[1:]
    complete = [record for record in records if len(record) == len(HEADER)]
    good = [record for record in complete if record[3] != MISSING_AMOUNT]
    print(len(records), len(records) - len(complete), len(complete) - len(good))

    summaries: dict[str, CustomerSummary] = {}
    note_counts: Counter[str] = Counter()
    for number, customer, note, amount in good:
        summary = summaries.setdefault(customer, CustomerSummary(customer))
        summary.add(int(number), parse_euros(amount))
        note_counts[note] += 1

    for summary in sorted(summaries.values(), key=lambda s: (-s.total, s.name)):
        print(
            f"{summary.name:<14}{summary.orders:>6}{format_euros(summary.total):>13}"
            f"{format_euros(summary.average):>9}"
            f"  #{summary.best_number} {format_euros(summary.best_amount)}"
        )
    for note in sorted(note_counts, key=len):
        print(len(note), note_counts[note])


if __name__ == "__main__":
    main()
