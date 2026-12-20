import std/[strformat, strutils]
import db_connector/db_sqlite

let db = open("bank.db", "", "", "")
db.exec(sql"""
  CREATE TABLE IF NOT EXISTS accounts (
    id INTEGER PRIMARY KEY, owner TEXT NOT NULL, balance INTEGER NOT NULL DEFAULT 0)""")
db.exec(sql"""
  CREATE TABLE IF NOT EXISTS entries (
    account INTEGER NOT NULL REFERENCES accounts(id), amount INTEGER NOT NULL, note TEXT NOT NULL)""")

proc openAccount(owner: string): int64 =
  db.insertID(sql"INSERT INTO accounts (owner) VALUES (?)", owner)

template transaction(body: untyped) =
  db.exec(sql"BEGIN IMMEDIATE")
  try:
    body
    db.exec(sql"COMMIT")
  except CatchableError:
    db.exec(sql"ROLLBACK")
    raise

proc post(account, amount: int64, note: string) =
  let balance = db.getValue(
    sql"UPDATE accounts SET balance = balance + ? WHERE id = ? RETURNING balance", amount, account)
  if balance == "": raise newException(ValueError, &"no account {account}")
  if balance.parseInt < 0: raise newException(ValueError, "not enough money")
  db.exec(sql"INSERT INTO entries VALUES (?, ?, ?)", account, amount, note)

proc checkAmount(amount: int64) =
  if amount <= 0: raise newException(ValueError, "amount must be positive")

proc deposit(account, amount: int64) =
  checkAmount(amount)
  transaction: post(account, amount, "deposit")

proc withdraw(account, amount: int64) =
  checkAmount(amount)
  transaction: post(account, -amount, "withdrawal")

proc transfer(source, target, amount: int64) =
  checkAmount(amount)
  transaction:
    post(source, -amount, &"to account {target}")
    post(target, amount, &"from account {source}")

let ana = openAccount("Ana")
let bo = openAccount("Bo")
deposit(ana, 10000)
withdraw(ana, 2550)
transfer(ana, bo, 3000)
for attempt in [proc () = withdraw(bo, 5000), proc () = transfer(ana, 9, 100), proc () = deposit(ana, -500)]:
  try:
    attempt()
  except ValueError as error:
    echo "error: ", error.msg
for account in db.getAllRows(sql"SELECT id, owner, balance FROM accounts ORDER BY id"):
  echo &"{account[1]} {account[2].parseInt / 100:.2f}"
  for entry in db.getAllRows(sql"SELECT amount, note FROM entries WHERE account = ? ORDER BY rowid", account[0]):
    echo &"  {entry[0].parseInt / 100:+.2f} {entry[1]}"
db.close()
