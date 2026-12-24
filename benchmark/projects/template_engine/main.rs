// A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
use std::collections::HashMap;

enum Value {
    Text(String),
    List(Vec<Value>),
    Fields(HashMap<&'static str, Value>),
}

enum Part<'a> {
    Text(&'a str),
    Value(&'a str),
    Tag(&'a str),
}

type Path<'a> = Vec<&'a str>;

enum Node<'a> {
    Text(&'a str),
    Value(Path<'a>, Vec<&'a str>),
    For(&'a str, Path<'a>, Vec<Node<'a>>),
    If(Path<'a>, Vec<Node<'a>>, Vec<Node<'a>>),
}

fn split_parts(mut source: &str) -> Vec<Part<'_>> {
    let mut parts = Vec::new();
    while !source.is_empty() {
        let place = |part| source.find(part).unwrap_or(source.len());
        let start = place("{{").min(place("{%"));
        if start > 0 {
            parts.push(Part::Text(&source[..start]));
        }
        source = &source[start..];
        if !source.is_empty() {
            let is_value = source.starts_with("{{");
            let end = source.find(if is_value { "}}" } else { "%}" }).unwrap();
            let inside = source[2..end].trim();
            parts.push(if is_value { Part::Value(inside) } else { Part::Tag(inside) });
            source = &source[end + 2..];
        }
    }
    parts
}

struct Parser<'a> {
    parts: Vec<Part<'a>>,
    pos: usize,
}

impl<'a> Parser<'a> {
    /// The nodes up to an else, an end, or the end of the template
    fn block(&mut self) -> Vec<Node<'a>> {
        let mut nodes = Vec::new();
        while let Some(part) = self.parts.get(self.pos) {
            let node = match *part {
                Part::Tag("else" | "end") => break,
                Part::Text(text) => {
                    self.pos += 1;
                    Node::Text(text)
                }
                Part::Value(text) => {
                    self.pos += 1;
                    let mut pieces = text.split('|');
                    Node::Value(pieces.next().unwrap().split('.').collect(), pieces.collect())
                }
                Part::Tag(text) => {
                    self.pos += 1;
                    let words: Vec<&str> = text.split_whitespace().collect();
                    let body = self.block();
                    let mut other = Vec::new();
                    if let Part::Tag("else") = self.parts[self.pos] {
                        self.pos += 1;
                        other = self.block();
                    }
                    self.pos += 1;
                    match words[0] {
                        "for" => Node::For(words[1], words[3].split('.').collect(), body),
                        "if" => Node::If(words[1].split('.').collect(), body, other),
                        _ => panic!("unknown tag {text}"),
                    }
                }
            };
            nodes.push(node);
        }
        nodes
    }
}

/// The variables of a loop, and those around it
struct Scope<'a> {
    name: &'a str,
    item: &'a Value,
    index: Value,
    outer: Option<&'a Scope<'a>>,
}

fn look_up<'a>(path: &[&'a str], scope: &'a Scope<'a>) -> Option<&'a Value> {
    let mut value = if path[0] == scope.name {
        scope.item
    } else if path[0] == "index" && scope.outer.is_some() {
        &scope.index
    } else if let Some(outer) = scope.outer {
        return look_up(path, outer);
    } else {
        let Value::Fields(fields) = scope.item else { return None };
        fields.get(path[0])?
    };
    for name in &path[1..] {
        let Value::Fields(fields) = value else { return None };
        value = fields.get(name)?;
    }
    Some(value)
}

fn filter(name: &str, text: &str) -> String {
    match name {
        "upper" => text.to_uppercase(),
        "escape" => text.replace('&', "&amp;").replace('<', "&lt;").replace('>', "&gt;"),
        "money" => {
            let cents: u32 = text.parse().unwrap();
            format!("{}.{:02}", cents / 100, cents % 100)
        }
        _ => panic!("unknown filter {name}"),
    }
}

fn render(nodes: &[Node], scope: &Scope, out: &mut String) {
    for node in nodes {
        match node {
            Node::Text(text) => out.push_str(text),
            Node::Value(path, filters) => {
                if let Some(Value::Text(text)) = look_up(path, scope) {
                    match filters.split_first() {
                        None => out.push_str(text),
                        Some((first, others)) => out.push_str(&others.iter().fold(filter(first, text), |text, name| filter(name, &text))),
                    }
                }
            }
            Node::For(name, path, body) => {
                if let Some(Value::List(items)) = look_up(path, scope) {
                    for (i, item) in items.iter().enumerate() {
                        let index = Value::Text((i + 1).to_string());
                        render(body, &Scope { name, item, index, outer: Some(scope) }, out);
                    }
                }
            }
            Node::If(path, body, other) => {
                let is_true = match look_up(path, scope) {
                    Some(Value::Text(text)) => !text.is_empty() && text != "0",
                    Some(Value::List(items)) => !items.is_empty(),
                    Some(Value::Fields(_)) => true,
                    None => false,
                };
                render(if is_true { body } else { other }, scope, out);
            }
        }
    }
}

fn fill(template: &[Node], data: &Value) -> String {
    let mut out = String::new();
    render(template, &Scope { name: "", item: data, index: Value::List(vec![]), outer: None }, &mut out);
    out
}

struct Random(u64);

impl Random {
    fn below(&mut self, limit: usize) -> usize {
        self.0 = self.0 * 16807 % 2147483647;
        self.0 as usize % limit
    }
}

const NAMES: [&str; 8] = ["Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio"];
const TAGS: [&str; 4] = ["new", "sale", "eco", "gift"];

fn text(value: impl ToString) -> Value {
    Value::Text(value.to_string())
}

fn make_product(random: &mut Random) -> Value {
    Value::Fields(HashMap::from([
        ("name", text(NAMES[random.below(NAMES.len())])),
        ("price", text(random.below(9000) + 100)),
        ("stock", text(random.below(5))),
        ("tags", Value::List((0..random.below(3)).map(|_| text(TAGS[random.below(TAGS.len())])).collect())),
    ]))
}

fn make_shop(random: &mut Random, sections: usize, products: usize) -> Value {
    Value::Fields(HashMap::from([
        ("title", text(format!("Shop {}", random.below(1000)))),
        ("owner", text("Ana")),
        ("sections", Value::List((0..sections).map(|i| {
            Value::Fields(HashMap::from([
                ("name", text(format!("Part <{i}>"))),
                ("products", Value::List((0..random.below(products)).map(|_| make_product(random)).collect())),
            ]))
        }).collect())),
    ]))
}

fn main() {
    let source = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let template = Parser { parts: split_parts(&source), pos: 0 }.block();
    println!("{}", fill(&template, &make_shop(&mut Random(7), 3, 4)));
    let (mut size, mut check) = (0, 0);
    for seed in 1..=60 {
        let page = fill(&template, &make_shop(&mut Random(seed), 20, 30));
        size += page.len();
        for byte in page.bytes() {
            check = (check * 31 + u64::from(byte)) % 1000000007;
        }
    }
    println!("60 pages, {size} letters, check {check}");
}
