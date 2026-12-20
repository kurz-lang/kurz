import { DatabaseSync } from "node:sqlite";

const db = new DatabaseSync("bank.db");
db.exec(`
  CREATE TABLE IF NOT EXISTS accounts (
    id INTEGER PRIMARY KEY, owner TEXT NOT NULL, balance INTEGER NOT NULL DEFAULT 0);
  CREATE TABLE IF NOT EXISTS entries (
    account INTEGER NOT NULL REFERENCES accounts(id), amount INTEGER NOT NULL, note TEXT NOT NULL);
`);

function openAccount(owner: string): number {
  return Number(db.prepare("INSERT INTO accounts (owner) VALUES (?)").run(owner).lastInsertRowid);
}

function transaction(work: () => void) {
  db.exec("BEGIN IMMEDIATE");
  try {
    work();
    db.exec("COMMIT");
  } catch (error) {
    db.exec("ROLLBACK");
    throw error;
  }
}

function post(account: number, amount: number, note: string) {
  const row = db
    .prepare("UPDATE accounts SET balance = balance + ? WHERE id = ? RETURNING balance")
    .get(amount, account) as { balance: number } | undefined;
  if (!row) throw new Error(`no account ${account}`);
  if (row.balance < 0) throw new Error("not enough money");
  db.prepare("INSERT INTO entries VALUES (?, ?, ?)").run(account, amount, note);
}

function checkAmount(amount: number) {
  if (amount <= 0) throw new Error("amount must be positive");
}

function deposit(account: number, amount: number) {
  checkAmount(amount);
  transaction(() => post(account, amount, "deposit"));
}

function withdraw(account: number, amount: number) {
  checkAmount(amount);
  transaction(() => post(account, -amount, "withdrawal"));
}

function transfer(source: number, target: number, amount: number) {
  checkAmount(amount);
  transaction(() => {
    post(source, -amount, `to account ${target}`);
    post(target, amount, `from account ${source}`);
  });
}

const money = (cents: number) => (cents / 100).toFixed(2);

const ana = openAccount("Ana");
const bo = openAccount("Bo");
deposit(ana, 10000);
withdraw(ana, 2550);
transfer(ana, bo, 3000);
for (const attempt of [() => withdraw(bo, 5000), () => transfer(ana, 9, 100), () => deposit(ana, -500)]) {
  try {
    attempt();
  } catch (error) {
    console.log(`error: ${(error as Error).message}`);
  }
}

type Account = { id: number; owner: string; balance: number };
type Entry = { amount: number; note: string };
const history = db.prepare("SELECT amount, note FROM entries WHERE account = ? ORDER BY rowid");
for (const account of db.prepare("SELECT * FROM accounts ORDER BY id").all() as Account[]) {
  console.log(`${account.owner} ${money(account.balance)}`);
  for (const { amount, note } of history.all(account.id) as Entry[]) {
    console.log(`  ${amount > 0 ? "+" : ""}${money(amount)} ${note}`);
  }
}
