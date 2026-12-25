use std::cmp::Reverse;
use std::collections::HashMap;

const ORDER_COUNT: usize = 40000;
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
const NOTES: [&str; 6] = [
    "",
    "fine",
    "call back, please",
    "he said \"later\"",
    "two\nlines",
    "\"",
];
const NO_AMOUNT: &str = "n/a";

struct Random {
    seed: usize,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

fn format_cents(cents: usize) -> String {
    format!("{}.{:02}", cents / 100, cents % 100)
}

fn parse_cents(text: &str) -> Option<usize> {
    let (euros, cents) = text.split_once('.')?;
    Some(euros.parse::<usize>().ok()? * 100 + cents.parse::<usize>().ok()?)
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

fn write_orders() -> String {
    let mut random = Random::new();
    let mut text = String::new();
    write_record(&mut text, &["number", "customer", "note", "amount"]);
    for number in 1..=ORDER_COUNT {
        let number = number.to_string();
        let customer = CUSTOMERS[random.next(CUSTOMERS.len())];
        let note = NOTES[random.next(NOTES.len())];
        let amount = format_cents(1 + random.next(90000));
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
    for c in text.chars() {
        state = match (state, c) {
            (State::Inside, '"') => State::AfterQuote,
            (State::Inside, _) => {
                field.push(c);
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
                field.push(c);
                State::Outside
            }
        };
    }
    records
}

#[derive(Default)]
struct CustomerTotal {
    orders: usize,
    cents: usize,
    highest_cents: usize,
    highest_number: usize,
}

impl CustomerTotal {
    fn add(&mut self, number: usize, cents: usize) {
        self.orders += 1;
        self.cents += cents;
        if cents > self.highest_cents {
            self.highest_cents = cents;
            self.highest_number = number;
        }
    }

    fn average_cents(&self) -> usize {
        (self.cents + self.orders / 2) / self.orders
    }
}

fn main() {
    let text = write_orders();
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
    let mut customers: HashMap<&str, CustomerTotal> = HashMap::new();
    let mut notes: HashMap<&str, usize> = HashMap::new();
    for order in orders {
        let [number, customer, note, amount] = order.as_slice() else {
            wrong_length += 1;
            continue;
        };
        if amount == NO_AMOUNT {
            without_amount += 1;
            continue;
        }
        let number = number.parse().expect("the order number is a whole number");
        let cents = parse_cents(amount).expect("the amount has euros and cents");
        customers.entry(customer).or_default().add(number, cents);
        *notes.entry(note).or_default() += 1;
    }
    println!("{} {wrong_length} {without_amount}", orders.len());

    let mut customers: Vec<_> = customers.into_iter().collect();
    customers.sort_by_key(|(name, total)| (Reverse(total.cents), *name));
    for (name, total) in &customers {
        println!(
            "{name:<14}{:>6}{:>13}{:>9}  #{} {}",
            total.orders,
            format_cents(total.cents),
            format_cents(total.average_cents()),
            total.highest_number,
            format_cents(total.highest_cents)
        );
    }

    let mut notes: Vec<_> = notes
        .into_iter()
        .map(|(note, count)| (note.chars().count(), count))
        .collect();
    notes.sort_unstable();
    for (length, count) in notes {
        println!("{length} {count}");
    }
}
