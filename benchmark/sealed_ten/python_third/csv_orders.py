from collections import Counter, defaultdict
from dataclasses import dataclass
from enum import Enum, auto

HEADER = ["number", "customer", "note", "amount"]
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
ORDER_COUNT = 40000
MISSING_AMOUNT = "n/a"


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class State(Enum):
    OUTSIDE = auto()
    INSIDE = auto()
    AFTER_QUOTE = auto()


@dataclass
class Order:
    number: int
    customer: str
    note: str
    cents: int


def format_cents(cents):
    return f"{cents // 100}.{cents % 100:02}"


def parse_cents(text):
    euros, cents = text.split(".")
    return int(euros) * 100 + int(cents)


def make_record(number, random):
    customer = CUSTOMERS[random.next(len(CUSTOMERS))]
    note = NOTES[random.next(len(NOTES))]
    amount = format_cents(1 + random.next(90000))
    record = [str(number), customer, note, amount]
    match random.next(40):
        case 0:
            record[-1] = MISSING_AMOUNT
        case 1:
            record.append("extra")
        case 2:
            record.pop()
    return record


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


def print_customer(customer, orders):
    total = sum(order.cents for order in orders)
    count = len(orders)
    average = (2 * total + count) // (2 * count)
    largest = max(orders, key=lambda order: (order.cents, -order.number))
    print(
        f"{customer:<14}{count:>6}{format_cents(total):>13}{format_cents(average):>9}"
        f"  #{largest.number} {format_cents(largest.cents)}"
    )


def main():
    random = Random()
    written = [HEADER]
    written.extend(make_record(number, random) for number in range(1, ORDER_COUNT + 1))
    text = write_records(written)
    print(len(text), text.count("\n"), text.count('"'))

    records = read_records(text)[1:]
    complete = [record for record in records if len(record) == len(HEADER)]
    good = [record for record in complete if record[3] != MISSING_AMOUNT]
    print(len(records), len(records) - len(complete), len(complete) - len(good))

    orders = [
        Order(int(number), customer, note, parse_cents(amount))
        for number, customer, note, amount in good
    ]
    orders_by_customer = defaultdict(list)
    for order in orders:
        orders_by_customer[order.customer].append(order)

    def customer_order(item):
        customer, customer_orders = item
        return -sum(order.cents for order in customer_orders), customer

    for customer, customer_orders in sorted(orders_by_customer.items(), key=customer_order):
        print_customer(customer, customer_orders)

    note_counts = Counter(order.note for order in orders)
    for note in sorted(note_counts, key=len):
        print(len(note), note_counts[note])


if __name__ == "__main__":
    main()
