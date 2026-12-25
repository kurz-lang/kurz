use std::cmp::Reverse;
use std::collections::{BTreeMap, HashMap};

const ORDER_COUNT: usize = 40_000;
const NO_AMOUNT: &str = "n/a";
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

fn format_euros(cents: usize) -> String {
    format!("{}.{:02}", cents / 100, cents % 100)
}

fn parse_euros(text: &str) -> Option<usize> {
    let (euros, cents) = text.split_once('.')?;
    Some(euros.parse::<usize>().ok()? * 100 + cents.parse::<usize>().ok()?)
}

fn write_field(text: &mut String, field: &str) {
    if field.contains([',', '"', '\n']) {
        text.push('"');
        text.push_str(&field.replace('"', "\"\""));
        text.push('"');
    } else {
        text.push_str(field);
    }
}

fn write_record(text: &mut String, fields: &[&str]) {
    for (i, field) in fields.iter().enumerate() {
        if i > 0 {
            text.push(',');
        }
        write_field(text, field);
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
        let amount = format_euros(1 + random.next(90_000));
        match random.next(40) {
            0 => write_record(&mut text, &[&number, customer, note, NO_AMOUNT]),
            1 => write_record(&mut text, &[&number, customer, note, &amount, "extra"]),
            2 => write_record(&mut text, &[&number, customer, note]),
            _ => write_record(&mut text, &[&number, customer, note, &amount]),
        }
    }
    text
}

#[derive(Clone, Copy)]
enum State {
    Outside,
    Inside,
    QuoteInside,
}

fn read_records(text: &str) -> Vec<Vec<String>> {
    let mut records = Vec::new();
    let mut record = Vec::new();
    let mut field = String::new();
    let mut state = State::Outside;
    for character in text.chars() {
        state = match (state, character) {
            (State::Inside, '"') => State::QuoteInside,
            (State::Inside, _) | (State::QuoteInside, '"') => {
                field.push(character);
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
    orders: usize,
    total: usize,
    highest_amount: usize,
    highest_number: &'a str,
}

impl<'a> CustomerSummary<'a> {
    fn add(&mut self, number: &'a str, amount: usize) {
        self.orders += 1;
        self.total += amount;
        if amount > self.highest_amount {
            self.highest_amount = amount;
            self.highest_number = number;
        }
    }

    fn average(&self) -> usize {
        (2 * self.total + self.orders) / (2 * self.orders)
    }
}

fn count_character(text: &str, wanted: char) -> usize {
    text.chars().filter(|&character| character == wanted).count()
}

fn main() {
    let text = write_orders(&mut Random::new());
    println!(
        "{} {} {}",
        text.chars().count(),
        count_character(&text, '\n'),
        count_character(&text, '"')
    );

    let records = read_records(&text);
    let orders = &records[1..];
    let mut wrong_length = 0;
    let mut without_amount = 0;
    let mut customers: HashMap<&str, CustomerSummary> = HashMap::new();
    let mut notes: BTreeMap<usize, usize> = BTreeMap::new();
    for order in orders {
        let [number, customer, note, amount] = order.as_slice() else {
            wrong_length += 1;
            continue;
        };
        if amount == NO_AMOUNT {
            without_amount += 1;
            continue;
        }
        let amount = parse_euros(amount).expect("the amount should be in euros");
        customers.entry(customer).or_default().add(number, amount);
        *notes.entry(note.chars().count()).or_default() += 1;
    }
    println!("{} {wrong_length} {without_amount}", orders.len());

    let mut ranking: Vec<_> = customers.into_iter().collect();
    ranking.sort_by_key(|(name, summary)| (Reverse(summary.total), *name));
    for (name, summary) in &ranking {
        println!(
            "{name:<14}{:>6}{:>13}{:>9}  #{} {}",
            summary.orders,
            format_euros(summary.total),
            format_euros(summary.average()),
            summary.highest_number,
            format_euros(summary.highest_amount)
        );
    }
    for (length, count) in &notes {
        println!("{length} {count}");
    }
}
