from collections import Counter
from dataclasses import dataclass, field

ACCOUNTS = 50
ORDERS = 100_000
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
    name: str
    owner: str
    balance: int
    closed: bool = False
    history: list[tuple[str, int]] = field(default_factory=list)

    def deposit(self, amount, kind="deposit"):
        self.balance += amount
        self.history.append((kind, amount))

    def withdraw(self, amount, kind="withdraw"):
        self.balance -= amount
        self.history.append((kind, amount))

    def close(self):
        self.closed = True
        self.history.append(("close", 0))


class Bank:
    def __init__(self, accounts):
        self.accounts = {account.name: account for account in accounts}

    def execute(self, kind, first, amount, second=None):
        account = self.accounts.get(first)
        if account is None:
            raise OrderError("no account")
        if account.closed:
            raise OrderError("closed")
        if kind == CLOSE:
            if account.balance >= 100:
                raise OrderError("not empty")
            account.close()
            return

        if amount <= 0:
            raise OrderError("bad amount")
        if kind == DEPOSIT:
            account.deposit(amount)
            return

        if account.balance < amount:
            raise OrderError("too little money")
        if kind == WITHDRAW:
            account.withdraw(amount)
            return

        other = self.accounts[second]
        if other is account:
            raise OrderError("same account")
        if other.closed:
            raise OrderError("other closed")
        account.withdraw(amount, "send")
        other.deposit(amount, "receive")


def main():
    random = Random()
    bank = Bank(
        Account(f"A{number}", f"Owner {number}", 10000 + random.next(50000))
        for number in range(ACCOUNTS)
    )

    failures = Counter()
    for _ in range(ORDERS):
        kind = random.next(4)
        first = f"A{random.next(52)}"
        amount = random.next(20000) - 500
        second = f"A{random.next(ACCOUNTS)}" if kind == TRANSFER else None
        try:
            bank.execute(kind, first, amount, second)
        except OrderError as error:
            failures[str(error)] += 1

    for reason, count in sorted(failures.items()):
        print(reason, count)

    accounts = list(bank.accounts.values())
    print(f"{sum(account.balance for account in accounts) / 100:.2f}")
    print(sum(account.closed for account in accounts))

    richest = sorted(accounts, key=lambda account: -account.balance)[:3]
    for account in richest:
        print(
            f"{account.name} {account.owner} {account.balance / 100:.2f} "
            f"({len(account.history)} entries)"
        )
    for kind, amount in richest[0].history[-3:]:
        print(f"{kind} {amount / 100:.2f}")


if __name__ == "__main__":
    main()
