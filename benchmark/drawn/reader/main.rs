use std::collections::{BTreeMap, HashMap};

const SETTINGS: &str = "
; what the columns of the file must hold
[report]
title = Orders of the week
group = city
sum = total

[column id]
type = int
min = 1

[column city]
type = text
required = yes

[column item]
type = text

[column total]
type = decimal
min = 0
max = 500
";
const DATA: &str = r#"id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25"#;

type Section<'a> = HashMap<&'a str, &'a str>;
type Row<'a> = HashMap<&'a str, String>;

struct Column<'a> {
    name: &'a str,
    kind: &'a str,
    required: bool,
    low: Option<f64>,
    high: Option<f64>,
}

fn read_settings(text: &str) -> HashMap<&str, Section> {
    let mut settings: HashMap<&str, Section> = HashMap::new();
    let mut section = "";
    for line in text.lines() {
        if let Some(title) = line.strip_prefix('[') {
            section = title.trim_end_matches(']');
        } else if line.starts_with(';') {
            continue;
        } else if let Some((name, value)) = line.split_once('=') {
            settings.entry(section).or_default().insert(name.trim(), value.trim());
        }
    }
    settings
}

fn read_columns<'a>(settings: &HashMap<&'a str, Section<'a>>) -> HashMap<&'a str, Column<'a>> {
    let mut columns = HashMap::new();
    for (section, part) in settings {
        if let Some(name) = section.strip_prefix("column ") {
            let number = |key| part.get(key).and_then(|value| value.parse().ok());
            let required = part.get("required") == Some(&"yes");
            columns.insert(name, Column { name, kind: part["type"], required, low: number("min"), high: number("max") });
        }
    }
    columns
}

// The values of a line; a value in quotes can hold commas, and "" for a quote
fn split_row(line: &str) -> Vec<String> {
    let mut values = vec![String::new()];
    let mut quoted = false;
    let mut letters = line.chars().peekable();
    while let Some(c) = letters.next() {
        match c {
            '"' if quoted && letters.peek() == Some(&'"') => {
                letters.next();
                values.last_mut().unwrap().push('"');
            }
            '"' => quoted = !quoted,
            ',' if !quoted => values.push(String::new()),
            _ => values.last_mut().unwrap().push(c),
        }
    }
    values
}

// What is wrong with a value, if something is
fn problem_with(column: &Column, value: &str) -> Option<String> {
    let name = column.name;
    if value.is_empty() {
        return column.required.then(|| format!("{name} is empty"));
    }
    let number = match column.kind {
        "text" => return None,
        "int" => match value.parse::<i64>() {
            Ok(number) => number as f64,
            Err(_) => return Some(format!("{name} is not a whole number: {value}")),
        },
        _ => match value.parse::<f64>() {
            Ok(number) => number,
            Err(_) => return Some(format!("{name} is not a number: {value}")),
        },
    };
    match (column.low, column.high) {
        (Some(low), _) if number < low => Some(format!("{name} is below {low}: {value}")),
        (_, Some(high)) if number > high => Some(format!("{name} is above {high}: {value}")),
        _ => None,
    }
}

fn check<'a>(text: &'a str, columns: &HashMap<&'a str, Column<'a>>) -> (Vec<Row<'a>>, Vec<String>) {
    let (mut good, mut problems) = (Vec::new(), Vec::new());
    let mut lines = text.lines();
    let names: Vec<&str> = lines.next().unwrap_or("").split(',').collect();
    for (i, line) in lines.enumerate() {
        let row = split_row(line);
        if row.len() != names.len() {
            problems.push(format!("line {}: {} values instead of {}", i + 2, row.len(), names.len()));
            continue;
        }
        let found: Vec<String> = names.iter().zip(&row).filter_map(|(name, value)| problem_with(&columns[name], value)).collect();
        if found.is_empty() {
            good.push(names.iter().copied().zip(row).collect());
        } else {
            problems.push(format!("line {}: {}", i + 2, found.join("; ")));
        }
    }
    (good, problems)
}

fn report(rows: &[Row], settings: &Section) {
    let title = settings["title"];
    println!("{title}\n{}", "-".repeat(title.len()));
    let mut groups: BTreeMap<&str, Vec<f64>> = BTreeMap::new();
    for row in rows {
        groups.entry(&row[settings["group"]]).or_default().push(row[settings["sum"]].parse().unwrap());
    }
    for (name, values) in groups {
        println!("{name:<8}{:>6}{:>14.2}", values.len(), values.iter().sum::<f64>());
    }
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

fn main() {
    let settings = read_settings(SETTINGS);
    let columns = read_columns(&settings);
    let (rows, problems) = check(DATA, &columns);
    report(&rows, &settings["report"]);
    for problem in &problems {
        println!("{problem}");
    }
    let items: Vec<&str> = rows.iter().map(|row| row["item"].as_str()).collect();
    println!("items: {}", items.join(" / "));

    let mut random = Random(9);
    let mut lines = vec!["id,city,item,total".to_string()];
    for i in 1..=60000 {
        let city = ["Oslo", "Lima", "Rome", "Bonn", ""][random.below(5) as usize];
        lines.push(format!(r#"{i},{city},"Thing ""{}"", new",{}.25"#, random.below(100), random.below(60000) / 100));
    }
    let text = lines.join("\n");
    let (rows, problems) = check(&text, &columns);
    report(&rows, &settings["report"]);
    println!("{} good rows, {} problems, the last one: {}", rows.len(), problems.len(), problems[problems.len() - 1]);
}
