struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

fn make_json(count: usize) -> String {
    let mut random = Random { seed: 42 };
    let mut records = Vec::new();
    for i in 0..count {
        let name = if i % 10 == 0 { format!("the \\\"{i}\\\"") } else { format!("user{i}") };
        let score = random.next(1000) as i64 - 500;
        let tags: Vec<String> = (0..random.next(4)).map(|_| format!("\"t{}\"", random.next(50))).collect();
        let tags = tags.join(", ");
        let active = random.next(2) == 1;
        let boss = if i % 3 == 0 {
            String::from("null")
        } else {
            format!(r#"{{"id": {}, "since": {}}}"#, random.next(i), 1990 + random.next(30))
        };
        records.push(format!(
            r#"{{"id": {i}, "name": "{name}", "score": {score}, "tags": [{tags}], "active": {active}, "boss": {boss}}}"#
        ));
    }
    format!("[{}]", records.join(", "))
}

enum Value {
    Null,
    Bool(bool),
    Number(i64),
    Text(String),
    List(Vec<Value>),
    Object(Vec<(String, Value)>),
}

struct Parser<'a> {
    text: &'a [u8],
    pos: usize,
}

impl Parser<'_> {
    fn skip_spaces(&mut self) {
        while self.text[self.pos] == b' ' {
            self.pos += 1;
        }
    }

    fn value(&mut self) -> Value {
        self.skip_spaces();
        match self.text[self.pos] {
            b'[' => self.list(),
            b'{' => self.object(),
            b'"' => Value::Text(self.string()),
            b't' => {
                self.pos += 4;
                Value::Bool(true)
            }
            b'f' => {
                self.pos += 5;
                Value::Bool(false)
            }
            b'n' => {
                self.pos += 4;
                Value::Null
            }
            _ => self.number(),
        }
    }

    fn list(&mut self) -> Value {
        let mut items = Vec::new();
        self.pos += 1;
        self.skip_spaces();
        while self.text[self.pos] != b']' {
            items.push(self.value());
            self.skip_spaces();
            if self.text[self.pos] == b',' {
                self.pos += 1;
            }
        }
        self.pos += 1;
        Value::List(items)
    }

    fn object(&mut self) -> Value {
        let mut fields = Vec::new();
        self.pos += 1;
        self.skip_spaces();
        while self.text[self.pos] != b'}' {
            self.skip_spaces();
            let key = self.string();
            self.skip_spaces();
            self.pos += 1;
            fields.push((key, self.value()));
            self.skip_spaces();
            if self.text[self.pos] == b',' {
                self.pos += 1;
            }
        }
        self.pos += 1;
        Value::Object(fields)
    }

    fn string(&mut self) -> String {
        let mut out = String::new();
        self.pos += 1;
        while self.text[self.pos] != b'"' {
            if self.text[self.pos] == b'\\' {
                self.pos += 1;
            }
            out.push(self.text[self.pos] as char);
            self.pos += 1;
        }
        self.pos += 1;
        out
    }

    fn number(&mut self) -> Value {
        let start = self.pos;
        if self.text[self.pos] == b'-' {
            self.pos += 1;
        }
        while self.text[self.pos].is_ascii_digit() {
            self.pos += 1;
        }
        let digits = str::from_utf8(&self.text[start..self.pos]).unwrap();
        Value::Number(digits.parse().unwrap())
    }
}

#[derive(Default)]
struct Stats {
    values: usize,
    total: i64,
    letters: usize,
    depth: usize,
}

impl Stats {
    fn add(&mut self, value: &Value, depth: usize) {
        self.values += 1;
        self.depth = self.depth.max(depth);
        match value {
            Value::Number(number) => self.total += number,
            Value::Text(text) => self.letters += text.len(),
            Value::List(items) => items.iter().for_each(|item| self.add(item, depth + 1)),
            Value::Object(fields) => fields.iter().for_each(|(_, item)| self.add(item, depth + 1)),
            _ => {}
        }
    }
}

fn quote(text: &str) -> String {
    format!("\"{}\"", text.replace('"', "\\\""))
}

fn to_json(value: &Value) -> String {
    match value {
        Value::Null => String::from("null"),
        Value::Bool(flag) => flag.to_string(),
        Value::Number(number) => number.to_string(),
        Value::Text(text) => quote(text),
        Value::List(items) => {
            let parts: Vec<String> = items.iter().map(to_json).collect();
            format!("[{}]", parts.join(", "))
        }
        Value::Object(fields) => {
            let parts: Vec<String> = fields.iter().map(|(key, item)| format!("{}: {}", quote(key), to_json(item))).collect();
            format!("{{{}}}", parts.join(", "))
        }
    }
}

fn main() {
    let text = make_json(30000);
    let data = Parser { text: text.as_bytes(), pos: 0 }.value();
    let mut stats = Stats::default();
    stats.add(&data, 1);
    println!("size {}", text.len());
    println!("values {}", stats.values);
    println!("depth {}", stats.depth);
    println!("total {}", stats.total);
    println!("letters {}", stats.letters);
    if let Value::List(items) = &data {
        println!("{}", to_json(&items[10]));
    }
    println!("same {}", if to_json(&data) == text { "yes" } else { "no" });
}
