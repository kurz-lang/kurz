// A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
use std::cell::RefCell;
use std::collections::HashMap;
use std::rc::Rc;

#[derive(Clone)]
enum Value {
    Number(i64),
    Bool(bool),
    Symbol(Rc<str>),
    Empty,
    Pair(Rc<(Value, Value)>),
    Lambda(Rc<Lambda>),
    BuiltIn(fn(&[Value]) -> Value),
}
use Value::*;

struct Lambda {
    names: Vec<Rc<str>>,
    body: Value,
    scope: Rc<Scope>,
}

struct Scope {
    values: RefCell<HashMap<Rc<str>, Value>>,
    outer: Option<Rc<Scope>>,
}

impl Scope {
    fn get(&self, name: &str) -> Value {
        match (self.values.borrow().get(name), &self.outer) {
            (Some(value), _) => value.clone(),
            (None, Some(outer)) => outer.get(name),
            _ => panic!("{name} is not defined"),
        }
    }
}

impl Value {
    fn number(&self) -> i64 {
        if let Number(n) = self { *n } else { panic!("not a number") }
    }

    fn pair(&self) -> &(Value, Value) {
        if let Pair(pair) = self { pair } else { panic!("not a pair") }
    }

    fn name(&self) -> Rc<str> {
        if let Symbol(name) = self { name.clone() } else { panic!("not a symbol") }
    }

    fn items(&self) -> Vec<&Value> {
        let (mut result, mut at) = (Vec::new(), self);
        while let Pair(pair) = at {
            result.push(&pair.0);
            at = &pair.1;
        }
        result
    }

    fn show(&self) -> String {
        match self {
            Number(n) => n.to_string(),
            Bool(b) => b.to_string(),
            Symbol(name) => name.to_string(),
            Empty | Pair(_) => format!("({})", self.items().iter().map(|x| x.show()).collect::<Vec<_>>().join(" ")),
            Lambda(_) | BuiltIn(_) => "function".to_string(),
        }
    }
}

fn make_list(values: &[Value]) -> Value {
    values.iter().rev().fold(Empty, |rest, value| Pair(Rc::new((value.clone(), rest))))
}

fn parse<'a>(tokens: &mut std::iter::Peekable<impl Iterator<Item = &'a str>>) -> Value {
    match tokens.next().unwrap() {
        "(" => {
            let mut values = Vec::new();
            while tokens.peek() != Some(&")") {
                values.push(parse(tokens));
            }
            tokens.next();
            make_list(&values)
        }
        "true" => Bool(true),
        "false" => Bool(false),
        token => token.parse().map_or_else(|_| Symbol(token.into()), Number),
    }
}

const BUILT_IN: [(&str, fn(&[Value]) -> Value); 13] = [
    ("+", |x| Number(x[0].number() + x[1].number())),
    ("-", |x| Number(x[0].number() - x[1].number())),
    ("*", |x| Number(x[0].number() * x[1].number())),
    ("/", |x| Number(x[0].number().div_euclid(x[1].number()))),
    ("mod", |x| Number(x[0].number().rem_euclid(x[1].number()))),
    ("<", |x| Bool(x[0].number() < x[1].number())),
    ("=", |x| Bool(x[0].number() == x[1].number())),
    ("not", |x| Bool(matches!(x[0], Bool(false)))),
    ("cons", |x| Pair(Rc::new((x[0].clone(), x[1].clone())))),
    ("first", |x| x[0].pair().0.clone()),
    ("rest", |x| x[0].pair().1.clone()),
    ("empty?", |x| Bool(matches!(x[0], Empty))),
    ("list", make_list),
];

fn evaluate(code: &Value, scope: &Rc<Scope>) -> Value {
    let (mut code, mut scope) = (code.clone(), scope.clone());
    loop { // a call in the last place goes round again instead of deeper
        let parts = match &code {
            Symbol(name) => return scope.get(name),
            Pair(_) => code.items(),
            _ => return code,
        };
        let name = if let Symbol(name) = parts[0] { name } else { "" };
        match name {
            "quote" => return parts[1].clone(),
            "if" => {
                let is_true = !matches!(evaluate(parts[1], &scope), Bool(false));
                code = parts[if is_true { 2 } else { 3 }].clone();
            }
            "define" => {
                let value = evaluate(parts[2], &scope);
                scope.values.borrow_mut().insert(parts[1].name(), value);
                return Empty;
            }
            "lambda" => {
                let names = parts[1].items().iter().map(|x| x.name()).collect();
                return Lambda(Rc::new(self::Lambda { names, body: parts[2].clone(), scope }));
            }
            _ => {
                let called = evaluate(parts[0], &scope);
                let inputs: Vec<Value> = parts[1..].iter().map(|x| evaluate(x, &scope)).collect();
                match called {
                    BuiltIn(function) => return function(&inputs),
                    Lambda(lambda) => {
                        let values = lambda.names.iter().cloned().zip(inputs).collect();
                        scope = Rc::new(Scope { values: RefCell::new(values), outer: Some(lambda.scope.clone()) });
                        code = lambda.body.clone();
                    }
                    _ => panic!("{} is not a function", called.show()),
                }
            }
        }
    }
}

fn main() {
    let source = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let source = source.replace('(', " ( ").replace(')', " ) ");
    let mut tokens = source.split_whitespace().peekable();
    let values = BUILT_IN.iter().map(|&(name, function)| (name.into(), BuiltIn(function))).collect();
    let top = Rc::new(Scope { values: RefCell::new(values), outer: None });
    while tokens.peek().is_some() {
        let code = parse(&mut tokens);
        let result = evaluate(&code, &top);
        if !matches!(&code, Pair(pair) if matches!(&pair.0, Symbol(name) if &**name == "define")) {
            println!("{}", result.show());
        }
    }
}
