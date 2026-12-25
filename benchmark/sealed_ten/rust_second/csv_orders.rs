use std::cmp::Reverse;
use std::collections::BTreeMap;

const ORDER_COUNT: usize = 40_000;
const CUSTOMERS: [&str; 8] = [
    "Miller, Anna",
    "Chen",
    "Bob \"Bo\" Ray",
    "Silva",
    "Haddad, Omar",
    "Novak",
    "Okafor, Ada",
    "Berg",
];
const NOTES: [&str; 6] =
    ["", "fine", "call back, please", "he said \"later\"", "two\nlines", "\""];
const NO_AMOUNT: &str = "n/a";

struct Random {
    seed: u64,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        (self.seed * limit as u64 / 139968) as usize
    }
}

fn format_cents(cents: u64) -> String {
    format!("{}.{:02}", cents / 100, cents % 100)
}

fn parse_cents(text: &str) -> Option<u64> {
    let (euros, cents) = text.split_once('.')?;
    Some(euros.parse::<u64>().ok()? * 100 + cents.parse::<u64>().ok()?)
}

fn write_record(text: &mut String, fields: &[&str]) {
    for (i, field) in fields.iter().enumerate() {
        if i > 0 {
            text.push(',');
        }
        if field.contains([',', '"', '\n']) {
            text.push('"');
            text.push_str(&field.replace('"', "\"\""));
            text.push('"');
        } else {
            text.push_str(field);
        }
    }
    text.push('\n');
}

fn write_orders(random: &mut Random) -> String {
    let mut text = String::new();
    write_record(&mut text, &["number", "customer", "note", "amount"]);
    for number in 1..=ORDER_COUNT {
        let number = number.to_string();
        let customer = CUSTOMERS[random.next(CUSTOMERS.len())];
        let note = NOTES[random.next(NOTES.len())];
        let amount = format_cents(1 + random.next(90_000) as u64);
        match random.next(40) {
            0 => write_record(&mut text, &[&number, customer, note, NO_AMOUNT]),
            1 => write_record(&mut text, &[&number, customer, note, &amount, "extra"]),
            2 => write_record(&mut text, &[&number, customer, note]),
            _ => write_record(&mut text, &[&number, customer, note, &amount]),
        }
    }
    text
}

enum State {
    Outside,
    Inside,
    AfterQuote,
}

fn read_records(text: &str) -> Vec<Vec<String>> {
    let mut records = Vec::new();
    let mut record = Vec::new();
    let mut field = String::new();
    let mut state = State::Outside;
    for character in text.chars() {
        state = match (state, character) {
            (State::Inside, '"') => State::AfterQuote,
            (State::Inside, _) => {
                field.push(character);
                State::Inside
            }
            (State::AfterQuote, '"') => {
                field.push('"');
                State::Inside
            }
            (State::Outside, '"') => State::Inside,
            (_, ',') => {
                record.push(std::mem::take(&mut field));
                State::Outside
            }
            (_, '\n') => {
                record.push(std::mem::take(&mut field));
                records.push(std::mem::take(&mut record));
                State::Outside
            }
            _ => {
                field.push(character);
                State::Outside
            }
        };
    }
    records
}

#[derive(Default)]
struct CustomerSummary<'a> {
    orders: u64,
    total: u64,
    highest: u64,
    highest_number: &'a str,
}

impl<'a> CustomerSummary<'a> {
    fn add(&mut self, number: &'a str, amount: u64) {
        self.orders += 1;
        self.total += amount;
        if amount > self.highest {
            self.highest = amount;
            self.highest_number = number;
        }
    }

    fn average(&self) -> u64 {
        (2 * self.total + self.orders) / (2 * self.orders)
    }
}

fn main() {
    let text = write_orders(&mut Random::new());
    println!(
        "{} {} {}",
        text.chars().count(),
        text.matches('\n').count(),
        text.matches('"').count()
    );

    let records = read_records(&text);
    let orders = &records[1..];
    let mut wrong_length = 0;
    let mut without_amount = 0;
    let mut customers: BTreeMap<&str, CustomerSummary> = BTreeMap::new();
    let mut notes: BTreeMap<&str, usize> = BTreeMap::new();
    for order in orders {
        let [number, customer, note, amount] = order.as_slice() else {
            wrong_length += 1;
            continue;
        };
        if amount == NO_AMOUNT {
            without_amount += 1;
            continue;
        }
        let cents = parse_cents(amount).expect("the amount is a decimal number");
        customers.entry(customer).or_default().add(number, cents);
        *notes.entry(note).or_default() += 1;
    }
    println!("{} {wrong_length} {without_amount}", orders.len());

    let mut customers: Vec<_> = customers.into_iter().collect();
    customers.sort_by_key(|(name, summary)| (Reverse(summary.total), *name));
    for (name, summary) in customers {
        println!(
            "{name:<14}{:>6}{:>13}{:>9}  #{} {}",
            summary.orders,
            format_cents(summary.total),
            format_cents(summary.average()),
            summary.highest_number,
            format_cents(summary.highest)
        );
    }

    let mut notes: Vec<(usize, usize)> =
        notes.into_iter().map(|(note, count)| (note.chars().count(), count)).collect();
    notes.sort_unstable();
    for (length, count) in notes {
        println!("{length} {count}");
    }
}
