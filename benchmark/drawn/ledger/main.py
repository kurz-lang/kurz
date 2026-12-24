from collections import Counter
from dataclasses import dataclass, field


class Refused(Exception):
    pass


@dataclass
class Account:
    name: str
    overdraft: int
    balance: int = 0
    sent_today: int = 0
    last_day: int = 0
    moves: list = field(default_factory=list)


class Bank:
    DAILY_LIMIT = 90000

    def __init__(self):
        self.accounts = {}

    def open(self, name, overdraft, balance):
        self.accounts[name] = Account(name, overdraft, balance)

    def find(self, name):
        if name not in self.accounts:
            raise Refused("unknown account")
        return self.accounts[name]

    def transfer(self, day, source, target, amount):
        a, b = self.find(source), self.find(target)
        if a is b:
            raise Refused("same account")
        if a.balance - amount < -a.overdraft:
            raise Refused("not enough money")
        if a.last_day != day:
            a.last_day, a.sent_today = day, 0
        if a.sent_today + amount > self.DAILY_LIMIT:
            raise Refused("daily limit")
        a.sent_today += amount
        a.balance -= amount
        b.balance += amount
        a.moves.append((day, f"to {target}", -amount, a.balance))
        b.moves.append((day, f"from {source}", amount, b.balance))


def money(cents):
    sign = "-" if cents < 0 else ""
    return f"{sign}{abs(cents) // 100}.{abs(cents) % 100:02}"


def statement(account, count):
    print(f"Statement for {account.name}")
    for day, text, amount, balance in account.moves[-count:]:
        print(f"  day {day:<4}{text:<12}{money(amount):>10}{money(balance):>12}")
    received = sum(move[2] for move in account.moves if move[2] > 0)
    sent = -sum(move[2] for move in account.moves if move[2] < 0)
    print(f"  {len(account.moves)} moves, received {money(received)}, sent {money(sent)}")


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


random = Random(7)
bank = Bank()
for i in range(40):
    bank.open(f"acc{i}", random.below(5) * 10000, 50000 + random.below(100000))
start = sum(account.balance for account in bank.accounts.values())
refused = Counter()
done = 0
for i in range(200000):
    source, target = f"acc{random.below(41)}", f"acc{random.below(40)}"
    try:
        bank.transfer(i // 400 + 1, source, target, random.below(30000) + 1)
        done += 1
    except Refused as problem:
        refused[str(problem)] += 1
print(f"{done} transfers done")
for reason in sorted(refused):
    print(f"{refused[reason]:>6} refused: {reason}")
statement(bank.find("acc7"), 5)
statement(bank.find("acc12"), 3)
richest = sorted(bank.accounts.values(), key=lambda a: (-a.balance, a.name))[:3]
print("richest:", ", ".join(f"{a.name} {money(a.balance)}" for a in richest))
print("money is", "all there" if sum(a.balance for a in bank.accounts.values()) == start else "lost")
