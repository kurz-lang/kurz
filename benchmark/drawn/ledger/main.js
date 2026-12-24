const DAILY_LIMIT = 90000;

class Refused extends Error {}

class Bank {
  accounts = new Map();

  open(name, overdraft, balance) {
    this.accounts.set(name, { name, overdraft, balance, sentToday: 0, lastDay: 0, moves: [] });
  }

  find(name) {
    const account = this.accounts.get(name);
    if (!account) throw new Refused("unknown account");
    return account;
  }

  transfer(day, source, target, amount) {
    const a = this.find(source), b = this.find(target);
    if (a === b) throw new Refused("same account");
    if (a.balance - amount < -a.overdraft) throw new Refused("not enough money");
    if (a.lastDay !== day) {
      a.lastDay = day;
      a.sentToday = 0;
    }
    if (a.sentToday + amount > DAILY_LIMIT) throw new Refused("daily limit");
    a.sentToday += amount;
    a.balance -= amount;
    b.balance += amount;
    a.moves.push({ day, text: `to ${target}`, amount: -amount, balance: a.balance });
    b.moves.push({ day, text: `from ${source}`, amount, balance: b.balance });
  }
}

const sum = (numbers) => numbers.reduce((a, b) => a + b, 0);

function money(cents) {
  const size = Math.abs(cents);
  return `${cents < 0 ? "-" : ""}${Math.floor(size / 100)}.${String(size % 100).padStart(2, "0")}`;
}

function statement(account, count) {
  console.log(`Statement for ${account.name}`);
  for (const { day, text, amount, balance } of account.moves.slice(-count)) {
    console.log(`  day ${String(day).padEnd(4)}${text.padEnd(12)}${money(amount).padStart(10)}${money(balance).padStart(12)}`);
  }
  const amounts = account.moves.map((move) => move.amount);
  const received = sum(amounts.filter((x) => x > 0));
  const sent = -sum(amounts.filter((x) => x < 0));
  console.log(`  ${amounts.length} moves, received ${money(received)}, sent ${money(sent)}`);
}

let state = 7;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

const bank = new Bank();
for (let i = 0; i < 40; i++) bank.open(`acc${i}`, below(5) * 10000, 50000 + below(100000));
const total = () => sum([...bank.accounts.values()].map((account) => account.balance));
const start = total();
const refused = {};
let done = 0;
for (let i = 0; i < 200000; i++) {
  const source = `acc${below(41)}`, target = `acc${below(40)}`;
  try {
    bank.transfer(Math.floor(i / 400) + 1, source, target, below(30000) + 1);
    done++;
  } catch (problem) {
    if (!(problem instanceof Refused)) throw problem;
    refused[problem.message] = (refused[problem.message] ?? 0) + 1;
  }
}
console.log(`${done} transfers done`);
for (const reason of Object.keys(refused).sort()) console.log(`${String(refused[reason]).padStart(6)} refused: ${reason}`);
statement(bank.find("acc7"), 5);
statement(bank.find("acc12"), 3);
const richest = [...bank.accounts.values()].sort((a, b) => b.balance - a.balance || (a.name < b.name ? -1 : 1)).slice(0, 3);
console.log(`richest: ${richest.map((a) => `${a.name} ${money(a.balance)}`).join(", ")}`);
console.log(`money is ${total() === start ? "all there" : "lost"}`);
