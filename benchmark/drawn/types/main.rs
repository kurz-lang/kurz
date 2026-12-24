use std::collections::HashMap;

const SOURCE: &str = r#"fn add(a: int, b: int): int = a + b
fn is_big(n: int): bool = n > 100
fn pick(yes: bool, a: text, b: text): text = if yes then a else b
let total = add(3, 4 * 5) - 1
let name = pick(is_big(total), "big", "small")
let bad = total + name
let worse = add(1)
let list = [1, 2, total]
let first = list[0] + 1
let mixed = [1, "two"]
let odd = if total then 1 else 2
let both = if is_big(3) and not (total == 4) then list else [5]
let label = "n" + "m"
fn twice(n: int): text = n * 2
let lost = missing + 1
let same = [is_big(1)] == [true]
let deep = [[1], [2, 3]][1][0] * 2
let end = )"#;
const LEVELS: [&[&str]; 5] = [&["or"], &["and"], &["==", "<", ">", "<=", ">="], &["+", "-"], &["*", "/"]];

#[derive(Clone, PartialEq)]
enum Type {
    Int,
    Bool,
    Text,
    List(Box<Type>),
}

impl std::fmt::Display for Type {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
        match self {
            Type::Int => write!(f, "int"),
            Type::Bool => write!(f, "bool"),
            Type::Text => write!(f, "text"),
            Type::List(inner) => write!(f, "[{inner}]"),
        }
    }
}

enum Node<'a> {
    Known(Type),
    Name(&'a str),
    Not(Box<Node<'a>>),
    List(Vec<Node<'a>>),
    Index(Box<Node<'a>>, Box<Node<'a>>),
    If(Box<Node<'a>>, Box<Node<'a>>, Box<Node<'a>>),
    Call(&'a str, Vec<Node<'a>>),
    Binary(&'a str, Box<Node<'a>>, Box<Node<'a>>),
}

type Names<'a> = HashMap<&'a str, Type>;

fn or_end(token: &str) -> &str {
    if token.is_empty() { "the end" } else { token }
}

fn split_tokens(line: &str) -> Vec<&str> {
    let mut tokens = Vec::new();
    let mut rest = line.trim_start();
    while let Some(first) = rest.chars().next() {
        let is_word = |c: char| c.is_alphanumeric() || c == '_';
        let length = if is_word(first) {
            rest.find(|c| !is_word(c)).unwrap_or(rest.len())
        } else if first == '"' {
            rest[1..].find('"').map_or(1, |end| end + 2)
        } else if "=<>".contains(first) && rest[1..].starts_with('=') {
            2
        } else {
            1
        };
        tokens.push(&rest[..length]);
        rest = rest[length..].trim_start();
    }
    tokens.push("");
    tokens
}

struct Parser<'a> {
    tokens: Vec<&'a str>,
    pos: usize,
}

impl<'a> Parser<'a> {
    fn next(&self) -> &'a str {
        self.tokens[self.pos]
    }

    fn take(&mut self) -> &'a str {
        self.pos += 1;
        self.tokens[self.pos - 1]
    }

    fn expect(&mut self, wanted: &str) -> Result<(), String> {
        let found = self.take();
        if found == wanted { Ok(()) } else { Err(format!("expected {wanted}, found {}", or_end(found))) }
    }

    fn read_type(&mut self) -> Result<Type, String> {
        match self.take() {
            "[" => {
                let inner = self.read_type()?;
                self.expect("]")?;
                Ok(Type::List(Box::new(inner)))
            }
            "int" => Ok(Type::Int),
            "bool" => Ok(Type::Bool),
            "text" => Ok(Type::Text),
            name => Err(format!("unknown type {name}")),
        }
    }

    fn expression(&mut self) -> Result<Node<'a>, String> {
        if self.next() != "if" {
            return self.binary(0);
        }
        self.take();
        let test = self.expression()?;
        self.expect("then")?;
        let yes = self.expression()?;
        self.expect("else")?;
        Ok(Node::If(Box::new(test), Box::new(yes), Box::new(self.expression()?)))
    }

    fn binary(&mut self, level: usize) -> Result<Node<'a>, String> {
        if level == LEVELS.len() {
            let value = self.value()?;
            return self.after(value);
        }
        let mut left = self.binary(level + 1)?;
        while LEVELS[level].contains(&self.next()) {
            let sign = self.take();
            left = Node::Binary(sign, Box::new(left), Box::new(self.binary(level + 1)?));
        }
        Ok(left)
    }

    fn many(&mut self, end: &str) -> Result<Vec<Node<'a>>, String> {
        let mut parts = Vec::new();
        while self.next() != end {
            if !parts.is_empty() {
                self.expect(",")?;
            }
            parts.push(self.expression()?);
        }
        self.take();
        Ok(parts)
    }

    fn after(&mut self, mut value: Node<'a>) -> Result<Node<'a>, String> {
        while self.next() == "[" {
            self.take();
            value = Node::Index(Box::new(value), Box::new(self.expression()?));
            self.expect("]")?;
        }
        Ok(value)
    }

    fn value(&mut self) -> Result<Node<'a>, String> {
        let token = self.take();
        let first = token.chars().next().unwrap_or(' ');
        Ok(match token {
            "true" | "false" => Node::Known(Type::Bool),
            "not" => {
                let value = self.value()?;
                Node::Not(Box::new(self.after(value)?))
            }
            "[" => Node::List(self.many("]")?),
            "(" => {
                let inner = self.expression()?;
                self.expect(")")?;
                inner
            }
            _ if first.is_ascii_digit() => Node::Known(Type::Int),
            _ if first == '"' => Node::Known(Type::Text),
            _ if !first.is_ascii_lowercase() => return Err(format!("expected a value, found {}", or_end(token))),
            _ if self.next() == "(" => {
                self.take();
                Node::Call(token, self.many(")")?)
            }
            _ => Node::Name(token),
        })
    }
}

#[derive(Default)]
struct Checker<'a> {
    names: Names<'a>,
    functions: HashMap<&'a str, (Vec<Type>, Type)>,
}

impl<'a> Checker<'a> {
    fn want(&self, node: &Node, wanted: &Type, place: &str, names: &Names) -> Result<(), String> {
        let found = self.type_of(node, names)?;
        if found == *wanted { Ok(()) } else { Err(format!("{place} must be {wanted}, not {found}")) }
    }

    fn type_of(&self, node: &Node, names: &Names) -> Result<Type, String> {
        match node {
            Node::Known(kind) => Ok(kind.clone()),
            Node::Name(name) => names.get(name).cloned().ok_or_else(|| format!("unknown name {name}")),
            Node::Not(inner) => {
                self.want(inner, &Type::Bool, "what follows not", names)?;
                Ok(Type::Bool)
            }
            Node::List(items) => {
                let first = items.first().ok_or("an empty list has no type")?;
                let kind = self.type_of(first, names)?;
                for item in &items[1..] {
                    self.want(item, &kind, "every item", names)?;
                }
                Ok(Type::List(Box::new(kind)))
            }
            Node::Index(value, at) => match self.type_of(value, names)? {
                Type::List(inner) => {
                    self.want(at, &Type::Int, "a position", names)?;
                    Ok(*inner)
                }
                kind => Err(format!("{kind} has no items")),
            },
            Node::If(test, yes, no) => {
                self.want(test, &Type::Bool, "the test", names)?;
                let kind = self.type_of(yes, names)?;
                self.want(no, &kind, "the else part", names)?;
                Ok(kind)
            }
            Node::Call(name, inputs) => {
                let (wanted, result) = self.functions.get(name).ok_or_else(|| format!("unknown function {name}"))?;
                if inputs.len() != wanted.len() {
                    return Err(format!("{name} needs {} inputs, not {}", wanted.len(), inputs.len()));
                }
                for (i, (input, kind)) in inputs.iter().zip(wanted).enumerate() {
                    self.want(input, kind, &format!("input {} of {name}", i + 1), names)?;
                }
                Ok(result.clone())
            }
            Node::Binary(sign, left, right) => {
                let kind = self.type_of(left, names)?;
                if ["and", "or"].contains(sign) {
                    if kind != Type::Bool {
                        return Err(format!("{sign} needs bool, not {kind}"));
                    }
                } else if *sign != "==" && kind != Type::Int && !(*sign == "+" && kind == Type::Text) {
                    return Err(format!("{sign} does not work with {kind}"));
                }
                self.want(right, &kind, &format!("the right side of {sign}"), names)?;
                Ok(if "+-*/".contains(sign) { kind } else { Type::Bool })
            }
        }
    }

    fn line(&mut self, source: &'a str) -> Result<String, String> {
        let mut parser = Parser { tokens: split_tokens(source), pos: 0 };
        let is_let = parser.take() == "let";
        let name = parser.take();
        if is_let {
            parser.expect("=")?;
            let kind = self.type_of(&parser.expression()?, &self.names)?;
            let shown = format!("{name}: {kind}");
            self.names.insert(name, kind);
            return Ok(shown);
        }
        parser.expect("(")?;
        let mut inputs = Vec::new();
        let mut known = self.names.clone();
        while parser.next() != ")" {
            if !inputs.is_empty() {
                parser.expect(",")?;
            }
            let input = parser.take();
            parser.expect(":")?;
            let kind = parser.read_type()?;
            known.insert(input, kind.clone());
            inputs.push(kind);
        }
        parser.take();
        parser.expect(":")?;
        let result = parser.read_type()?;
        parser.expect("=")?;
        let shown: Vec<String> = inputs.iter().map(|kind| kind.to_string()).collect();
        self.functions.insert(name, (inputs, result.clone()));
        self.want(&parser.expression()?, &result, &format!("the result of {name}"), &known)?;
        Ok(format!("{name}: ({}) to {result}", shown.join(", ")))
    }
}

fn main() {
    let mut checker = Checker::default();
    for (i, line) in SOURCE.lines().enumerate() {
        match checker.line(line) {
            Ok(shown) => println!("{shown}"),
            Err(problem) => println!("line {}: {problem}", i + 1),
        }
    }
    let (mut lines, mut mistakes) = (0, 0);
    for _ in 0..1500 {
        let mut checker = Checker::default();
        for line in SOURCE.lines() {
            lines += 1;
            if checker.line(line).is_err() {
                mistakes += 1;
            }
        }
    }
    println!("{lines} lines, {mistakes} mistakes");
}
