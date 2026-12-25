from collections import Counter
from dataclasses import dataclass, field

ACCOUNT_COUNT = 50
ORDER_COUNT = 100_000
DEPOSIT, WITHDRAW, TRANSFER, CLOSE = range(4)


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class OrderError(Exception):
    pass


@dataclass
class Account:
    owner: str
    balance: int
    closed: bool = False
    history: list[tuple[str, int]] = field(default_factory=list)

    def change(self, kind, amount, difference):
        self.balance += difference
        self.history.append((kind, amount))


def run_order(accounts, kind, first, amount, second):
    account = accounts.get(first)
    if account is None:
        raise OrderError("no account")
    if account.closed:
        raise OrderError("closed")

    if kind == CLOSE:
        if account.balance >= 100:
            raise OrderError("not empty")
        account.closed = True
        account.change("close", 0, 0)
        return

    if amount <= 0:
        raise OrderError("bad amount")
    if kind == DEPOSIT:
        account.change("deposit", amount, amount)
        return

    if account.balance < amount:
        raise OrderError("too little money")
    if kind == WITHDRAW:
        account.change("withdraw", amount, -amount)
        return

    if first == second:
        raise OrderError("same account")
    other = accounts[second]
    if other.closed:
        raise OrderError("other closed")
    account.change("send", amount, -amount)
    other.change("receive", amount, amount)


def format_cents(cents):
    return f"{cents // 100}.{cents % 100:02}"


def main():
    random = Random()
    accounts = {
        f"A{number}": Account(f"Owner {number}", 10000 + random.next(50000))
        for number in range(ACCOUNT_COUNT)
    }
    failures = Counter()

    for _ in range(ORDER_COUNT):
        kind = random.next(4)
        first = f"A{random.next(52)}"
        amount = random.next(20000) - 500
        second = f"A{random.next(50)}" if kind == TRANSFER else None
        try:
            run_order(accounts, kind, first, amount, second)
        except OrderError as error:
            failures[str(error)] += 1

    for reason, count in sorted(failures.items()):
        print(reason, count)
    print(format_cents(sum(account.balance for account in accounts.values())))
    print(sum(account.closed for account in accounts.values()))

    richest = sorted(accounts.items(), key=lambda item: -item[1].balance)[:3]
    for name, account in richest:
        balance = format_cents(account.balance)
        print(f"{name} {account.owner} {balance} ({len(account.history)} entries)")
    best = richest[0][1]
    for kind, amount in best.history[-3:]:
        print(kind, format_cents(amount))


if __name__ == "__main__":
    main()
