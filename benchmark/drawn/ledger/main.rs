use std::collections::{BTreeMap, HashMap};

const DAILY_LIMIT: i64 = 90000;

struct Move {
    day: i64,
    text: String,
    amount: i64,
    balance: i64,
}

struct Account {
    name: String,
    overdraft: i64,
    balance: i64,
    sent_today: i64,
    last_day: i64,
    moves: Vec<Move>,
}

#[derive(Default)]
struct Bank {
    accounts: Vec<Account>,
    positions: HashMap<String, usize>,
}

impl Bank {
    fn open(&mut self, name: String, overdraft: i64, balance: i64) {
        self.positions.insert(name.clone(), self.accounts.len());
        self.accounts.push(Account { name, overdraft, balance, sent_today: 0, last_day: 0, moves: Vec::new() });
    }

    fn find(&self, name: &str) -> Result<usize, &'static str> {
        self.positions.get(name).copied().ok_or("unknown account")
    }

    fn transfer(&mut self, day: i64, source: &str, target: &str, amount: i64) -> Result<(), &'static str> {
        let (from, to) = (self.find(source)?, self.find(target)?);
        if from == to {
            return Err("same account");
        }
        let a = &mut self.accounts[from];
        if a.balance - amount < -a.overdraft {
            return Err("not enough money");
        }
        if a.last_day != day {
            a.last_day = day;
            a.sent_today = 0;
        }
        if a.sent_today + amount > DAILY_LIMIT {
            return Err("daily limit");
        }
        a.sent_today += amount;
        a.balance -= amount;
        a.moves.push(Move { day, text: format!("to {target}"), amount: -amount, balance: a.balance });
        let b = &mut self.accounts[to];
        b.balance += amount;
        b.moves.push(Move { day, text: format!("from {source}"), amount, balance: b.balance });
        Ok(())
    }

    fn total(&self) -> i64 {
        self.accounts.iter().map(|a| a.balance).sum()
    }
}

fn money(cents: i64) -> String {
    format!("{}{}.{:02}", if cents < 0 { "-" } else { "" }, cents.abs() / 100, cents.abs() % 100)
}

fn statement(account: &Account, count: usize) {
    println!("Statement for {}", account.name);
    let moves = &account.moves;
    for m in &moves[moves.len().saturating_sub(count)..] {
        println!("  day {:<4}{:<12}{:>10}{:>12}", m.day, m.text, money(m.amount), money(m.balance));
    }
    let received: i64 = moves.iter().map(|m| m.amount.max(0)).sum();
    let sent: i64 = moves.iter().map(|m| (-m.amount).max(0)).sum();
    println!("  {} moves, received {}, sent {}", moves.len(), money(received), money(sent));
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

fn main() {
    let mut random = Random(7);
    let mut bank = Bank::default();
    for i in 0..40 {
        bank.open(format!("acc{i}"), random.below(5) * 10000, 50000 + random.below(100000));
    }
    let start = bank.total();
    let mut refused: BTreeMap<&str, i32> = BTreeMap::new();
    let mut done = 0;
    for i in 0..200000 {
        let (source, target) = (format!("acc{}", random.below(41)), format!("acc{}", random.below(40)));
        match bank.transfer(i / 400 + 1, &source, &target, random.below(30000) + 1) {
            Ok(()) => done += 1,
            Err(problem) => *refused.entry(problem).or_default() += 1,
        }
    }
    println!("{done} transfers done");
    for (reason, count) in &refused {
        println!("{count:>6} refused: {reason}");
    }
    for (name, count) in [("acc7", 5), ("acc12", 3)] {
        statement(&bank.accounts[bank.find(name).unwrap()], count);
    }
    let is_all_there = bank.total() == start;
    bank.accounts.sort_by(|a, b| b.balance.cmp(&a.balance).then_with(|| a.name.cmp(&b.name)));
    let richest: Vec<String> = bank.accounts[..3].iter().map(|a| format!("{} {}", a.name, money(a.balance))).collect();
    println!("richest: {}", richest.join(", "));
    println!("money is {}", if is_all_there { "all there" } else { "lost" });
}
