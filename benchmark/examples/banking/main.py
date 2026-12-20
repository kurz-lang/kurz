import sqlite3

db = sqlite3.connect("bank.db")
db.executescript("""
    CREATE TABLE IF NOT EXISTS accounts (
        id INTEGER PRIMARY KEY, owner TEXT NOT NULL, balance INTEGER NOT NULL DEFAULT 0);
    CREATE TABLE IF NOT EXISTS entries (
        account INTEGER NOT NULL REFERENCES accounts(id), amount INTEGER NOT NULL, note TEXT NOT NULL);
""")


def open_account(owner):
    with db:
        return db.execute("INSERT INTO accounts (owner) VALUES (?)", (owner,)).lastrowid


def post(account, amount, note):
    row = db.execute(
        "UPDATE accounts SET balance = balance + ? WHERE id = ? RETURNING balance", (amount, account)
    ).fetchone()
    if row is None:
        raise ValueError(f"no account {account}")
    if row[0] < 0:
        raise ValueError("not enough money")
    db.execute("INSERT INTO entries VALUES (?, ?, ?)", (account, amount, note))


def check_amount(amount):
    if amount <= 0:
        raise ValueError("amount must be positive")


def deposit(account, amount):
    check_amount(amount)
    with db:
        post(account, amount, "deposit")


def withdraw(account, amount):
    check_amount(amount)
    with db:
        post(account, -amount, "withdrawal")


def transfer(source, target, amount):
    check_amount(amount)
    with db:
        post(source, -amount, f"to account {target}")
        post(target, amount, f"from account {source}")


ana = open_account("Ana")
bo = open_account("Bo")
deposit(ana, 10000)
withdraw(ana, 2550)
transfer(ana, bo, 3000)
for attempt in (lambda: withdraw(bo, 5000), lambda: transfer(ana, 9, 100), lambda: deposit(ana, -500)):
    try:
        attempt()
    except ValueError as error:
        print("error:", error)
for account, owner, balance in db.execute("SELECT * FROM accounts ORDER BY id"):
    print(f"{owner} {balance / 100:.2f}")
    for amount, note in db.execute("SELECT amount, note FROM entries WHERE account = ? ORDER BY rowid", (account,)):
        print(f"  {amount / 100:+.2f} {note}")
