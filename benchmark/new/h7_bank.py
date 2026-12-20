class Account:
    def __init__(self, owner):
        self.owner = owner
        self.balance = 0
        self.history = []

    def deposit(self, amount):
        self.balance += amount
        self.history.append(f"+{amount}")

    def withdraw(self, amount):
        if amount > self.balance:
            print(f"{self.owner} has only {self.balance}")
            return
        self.balance -= amount
        self.history.append(f"-{amount}")


ana = Account("Ana")
ana.deposit(100)
ana.withdraw(30)
ana.withdraw(500)
print(ana.balance, " ".join(ana.history))
