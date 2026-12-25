from collections import Counter
from dataclasses import dataclass, field

ACCOUNT_COUNT = 50
ORDER_COUNT = 100_000
DEPOSIT, WITHDRAW, TRANSFER, CLOSE = range(4)


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class OrderError(Exception):
    pass


@dataclass
class Account:
    name: str
    owner: str
    balance: int
    closed: bool = False
    history: list[tuple[str, int]] = field(default_factory=list)

    def record(self, kind, amount, change=0):
        self.balance += change
        self.history.append((kind, amount))


def execute(accounts, kind, name, amount, other_name):
    account = accounts.get(name)
    if account is None:
        raise OrderError("no account")
    if account.closed:
        raise OrderError("closed")
    if kind == CLOSE:
        if account.balance >= 100:
            raise OrderError("not empty")
        account.closed = True
        account.record("close", 0)
        return

    if amount <= 0:
        raise OrderError("bad amount")
    if kind == DEPOSIT:
        account.record("deposit", amount, amount)
        return

    if account.balance < amount:
        raise OrderError("too little money")
    if kind == WITHDRAW:
        account.record("withdraw", amount, -amount)
        return

    other = accounts[other_name]
    if other is account:
        raise OrderError("same account")
    if other.closed:
        raise OrderError("other closed")
    account.record("send", amount, -amount)
    other.record("receive", amount, amount)


def format_money(cents):
    return f"{cents // 100}.{cents % 100:02}"


def main():
    random = RandomGenerator()
    accounts = {}
    for number in range(ACCOUNT_COUNT):
        name = f"A{number}"
        accounts[name] = Account(name, f"Owner {number}", 10000 + random.next(50000))

    failures = Counter()
    for _ in range(ORDER_COUNT):
        kind = random.next(4)
        name = f"A{random.next(52)}"
        amount = random.next(20000) - 500
        other_name = f"A{random.next(50)}" if kind == TRANSFER else None
        try:
            execute(accounts, kind, name, amount, other_name)
        except OrderError as error:
            failures[str(error)] += 1

    for reason, count in sorted(failures.items()):
        print(reason, count)
    print(format_money(sum(account.balance for account in accounts.values())))
    print(sum(account.closed for account in accounts.values()))

    richest = sorted(accounts.values(), key=lambda account: -account.balance)[:3]
    for account in richest:
        balance = format_money(account.balance)
        print(f"{account.name} {account.owner} {balance} ({len(account.history)} entries)")
    for kind, amount in richest[0].history[-3:]:
        print(kind, format_money(amount))


if __name__ == "__main__":
    main()
