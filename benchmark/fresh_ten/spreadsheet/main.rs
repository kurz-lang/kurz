use std::collections::HashMap;

const ROWS: usize = 200;

#[derive(Clone, Copy, PartialEq)]
enum State {
    New,
    Busy,
    Bad,
    Done,
}

struct Cell {
    formula: String,
    state: State,
    value: i64,
}

#[derive(Default)]
struct Sheet {
    cells: HashMap<String, Cell>,
    names: Vec<String>,
}

impl Sheet {
    fn set(&mut self, name: &str, formula: &str) {
        let cell = Cell { formula: formula.to_string(), state: State::New, value: 0 };
        if self.cells.insert(name.to_string(), cell).is_none() {
            self.names.push(name.to_string());
        }
    }

    fn clear(&mut self) {
        for cell in self.cells.values_mut() {
            cell.state = State::New;
        }
    }

    fn get(&mut self, name: &str) -> Option<i64> {
        let cell = self.cells.get_mut(name).unwrap();
        match cell.state {
            State::New => {
                cell.state = State::Busy;
                let formula = cell.formula.clone();
                let mut parser = Parser { sheet: self, text: formula.as_bytes(), pos: 0, bad: false };
                let value = parser.sum();
                let bad = parser.bad;
                let cell = self.cells.get_mut(name).unwrap();
                cell.value = value;
                cell.state = if bad { State::Bad } else { State::Done };
            }
            State::Busy => cell.state = State::Bad,
            _ => {}
        }
        let cell = &self.cells[name];
        if cell.state == State::Bad { None } else { Some(cell.value) }
    }
}

struct Parser<'a> {
    sheet: &'a mut Sheet,
    text: &'a [u8],
    pos: usize,
    bad: bool,
}

impl Parser<'_> {
    fn peek(&self) -> u8 {
        *self.text.get(self.pos).unwrap_or(&0)
    }

    fn sum(&mut self) -> i64 {
        let mut total = self.product();
        while self.peek() == b'+' || self.peek() == b'-' {
            let sign = self.peek();
            self.pos += 1;
            let value = self.product();
            if sign == b'+' {
                total += value;
            } else {
                total -= value;
            }
        }
        total
    }

    fn product(&mut self) -> i64 {
        let mut total = self.atom();
        while self.peek() == b'*' {
            self.pos += 1;
            total *= self.atom();
        }
        total
    }

    fn atom(&mut self) -> i64 {
        if self.peek() == b'(' {
            self.pos += 1;
            let value = self.sum();
            self.pos += 1;
            return value;
        }
        let word = self.word();
        if let Ok(number) = word.parse() {
            return number;
        }
        if self.peek() == b'(' {
            self.pos += 1;
            return self.call(&word);
        }
        self.read(&word)
    }

    fn word(&mut self) -> String {
        let mut word = String::new();
        while self.peek().is_ascii_alphanumeric() {
            word.push(self.peek() as char);
            self.pos += 1;
        }
        word
    }

    fn read(&mut self, name: &str) -> i64 {
        self.sheet.get(name).unwrap_or_else(|| {
            self.bad = true;
            0
        })
    }

    fn call(&mut self, function: &str) -> i64 {
        let first = self.word();
        self.pos += 1;
        let last = self.word();
        self.pos += 1;
        let first_row: usize = first[1..].parse().unwrap();
        let last_row: usize = last[1..].parse().unwrap();
        let mut values = Vec::new();
        for column in first.as_bytes()[0]..=last.as_bytes()[0] {
            for row in first_row..=last_row {
                values.push(self.read(&format!("{}{row}", column as char)));
            }
        }
        match function {
            "SUM" => values.iter().sum(),
            "MAX" => *values.iter().max().unwrap(),
            _ => *values.iter().min().unwrap(),
        }
    }
}

fn column_name(column: usize) -> char {
    (b'A' + column as u8) as char
}

fn make_formula(column: usize, row: usize) -> String {
    if column == 0 {
        return (row * 37 % 101).to_string();
    }
    let before = column_name(column - 1);
    match (column + row) % 4 {
        0 if row > 1 => format!("{before}{row}+{before}{}", row - 1),
        1 => format!("MAX(A{row}:{before}{row})-MIN(A{row}:{before}{row})+{column}"),
        2 => format!("SUM(A1:A{row})-{before}{row}"),
        _ => format!("({before}{row}+3)*2-A{row}"),
    }
}

fn main() {
    let mut sheet = Sheet::default();
    for column in 0..26 {
        for row in 1..=ROWS {
            sheet.set(&format!("{}{row}", column_name(column)), &make_formula(column, row));
        }
    }
    sheet.set("X9", "Y9+1");
    sheet.set("Y9", "X9*2");
    let names = sheet.names.clone();
    let (mut checksum, mut total, mut errors) = (0, 0, 0);
    for round in 0..30 {
        sheet.set("A1", &(round * 10).to_string());
        sheet.clear();
        total = 0;
        errors = 0;
        for name in &names {
            match sheet.get(name) {
                Some(value) => total += value,
                None => errors += 1,
            }
        }
        checksum = (checksum * 31 + total.abs()) % 1000007;
    }
    println!("last total {total}");
    println!("errors {errors}");
    println!("checksum {checksum}");
    for name in ["A1", "E7", "M100", "Z200", "X9", "Z9"] {
        match sheet.get(name) {
            Some(value) => println!("{name} {value}"),
            None => println!("{name} CYCLE"),
        }
    }
}
