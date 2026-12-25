use std::cmp::Reverse;
use std::collections::{BTreeMap, HashMap};

const SOURCE: &str = "\
# make 300 numbers
      set a 0
      set b 7
fill: mul b 421
      add b 1663
      mod b 7875
      store a b
      add a 1
      jless a 300 fill
      call sort
      load c 0
      print c
      load c 150
      print c
      load c 299
      print c

# add up the greatest common divisors of neighbours
      set a 1
      set h 0
more: load b a
      set c a
      sub c 1
      load c c
      call gcd
      add h b
      add a 1
      jless a 300 more
      print h
      div h 299
      print h
      set a 20
      call fib
      print a
      halt

gcd:  jsame c 0 end   # of b and c, into b
      set d b
      mod d c
      set b c
      set c d
      jump gcd
end:  ret

sort: set d 299
pass: set e 0
step: load f e
      set g e
      add g 1
      load c g
      jless f c keep
      store e c
      store g f
keep: add e 1
      jless e d step
      sub d 1
      jless 0 d pass
      ret

fib:  jless a 2 end   # of a, into a
      push a
      sub a 1
      call fib
      pop b
      push a
      set a b
      sub a 2
      call fib
      pop b
      add a b
      ret
";

const REGISTER_NAMES: [&str; 8] = ["a", "b", "c", "d", "e", "f", "g", "h"];
const MEMORY_SIZE: usize = 1000;

#[derive(Clone, Copy)]
enum Value {
    Register(usize),
    Number(i64),
}

#[derive(Clone, Copy)]
enum Arithmetic {
    Add,
    Sub,
    Mul,
    Div,
    Mod,
}

#[derive(Clone, Copy)]
enum Action {
    Set(usize, Value),
    Change(Arithmetic, usize, Value),
    Load(usize, Value),
    Store(Value, Value),
    Jump(usize),
    JumpIfLess(Value, Value, usize),
    JumpIfSame(Value, Value, usize),
    Push(Value),
    Pop(usize),
    Call(usize),
    Return,
    Print(Value),
    Halt,
}

struct Instruction {
    name: &'static str,
    action: Action,
}

fn parse_register(text: &str) -> Option<usize> {
    REGISTER_NAMES.iter().position(|name| *name == text)
}

fn register(text: &str) -> usize {
    parse_register(text).unwrap_or_else(|| panic!("unknown register: {text}"))
}

fn value(text: &str) -> Value {
    match parse_register(text) {
        Some(register) => Value::Register(register),
        None => Value::Number(text.parse().unwrap_or_else(|_| panic!("not a value: {text}"))),
    }
}

fn parse_action(parts: &[&str], labels: &HashMap<&str, usize>) -> Action {
    let label = |name: &str| *labels.get(name).unwrap_or_else(|| panic!("unknown label: {name}"));
    let change = |arithmetic, r, v| Action::Change(arithmetic, register(r), value(v));
    match *parts {
        ["set", r, v] => Action::Set(register(r), value(v)),
        ["add", r, v] => change(Arithmetic::Add, r, v),
        ["sub", r, v] => change(Arithmetic::Sub, r, v),
        ["mul", r, v] => change(Arithmetic::Mul, r, v),
        ["div", r, v] => change(Arithmetic::Div, r, v),
        ["mod", r, v] => change(Arithmetic::Mod, r, v),
        ["load", r, v] => Action::Load(register(r), value(v)),
        ["store", v, w] => Action::Store(value(v), value(w)),
        ["jump", l] => Action::Jump(label(l)),
        ["jless", v, w, l] => Action::JumpIfLess(value(v), value(w), label(l)),
        ["jsame", v, w, l] => Action::JumpIfSame(value(v), value(w), label(l)),
        ["push", v] => Action::Push(value(v)),
        ["pop", r] => Action::Pop(register(r)),
        ["call", l] => Action::Call(label(l)),
        ["ret"] => Action::Return,
        ["print", v] => Action::Print(value(v)),
        ["halt"] => Action::Halt,
        _ => panic!("unknown instruction: {}", parts.join(" ")),
    }
}

fn parse_program(source: &'static str) -> Vec<Instruction> {
    let mut labels = HashMap::new();
    let mut lines = Vec::new();
    for line in source.lines() {
        let mut code = line.split('#').next().unwrap_or_default();
        if let Some((label, rest)) = code.split_once(':') {
            labels.insert(label.trim(), lines.len());
            code = rest;
        }
        let parts: Vec<&str> = code.split_whitespace().collect();
        if !parts.is_empty() {
            lines.push(parts);
        }
    }
    lines
        .iter()
        .map(|parts| Instruction {
            name: parts[0],
            action: parse_action(parts, &labels),
        })
        .collect()
}

struct Machine {
    registers: [i64; REGISTER_NAMES.len()],
    memory: [i64; MEMORY_SIZE],
    stack: Vec<i64>,
    highest_stack: usize,
}

impl Machine {
    fn new() -> Self {
        Self {
            registers: [0; REGISTER_NAMES.len()],
            memory: [0; MEMORY_SIZE],
            stack: Vec::new(),
            highest_stack: 0,
        }
    }

    fn get(&self, value: Value) -> i64 {
        match value {
            Value::Register(register) => self.registers[register],
            Value::Number(number) => number,
        }
    }

    fn push(&mut self, number: i64) {
        self.stack.push(number);
        self.highest_stack = self.highest_stack.max(self.stack.len());
    }

    fn pop(&mut self) -> i64 {
        self.stack.pop().expect("the stack is empty")
    }

    fn run(&mut self, program: &[Instruction]) -> Vec<usize> {
        let mut times_run = vec![0; program.len()];
        let mut place = 0;
        loop {
            times_run[place] += 1;
            let action = program[place].action;
            place += 1;
            match action {
                Action::Set(register, value) => self.registers[register] = self.get(value),
                Action::Change(arithmetic, register, value) => {
                    let operand = self.get(value);
                    let target = &mut self.registers[register];
                    match arithmetic {
                        Arithmetic::Add => *target += operand,
                        Arithmetic::Sub => *target -= operand,
                        Arithmetic::Mul => *target *= operand,
                        Arithmetic::Div => *target /= operand,
                        Arithmetic::Mod => *target %= operand,
                    }
                }
                Action::Load(register, cell) => {
                    self.registers[register] = self.memory[self.get(cell) as usize];
                }
                Action::Store(cell, value) => {
                    self.memory[self.get(cell) as usize] = self.get(value);
                }
                Action::Jump(target) => place = target,
                Action::JumpIfLess(left, right, target) => {
                    if self.get(left) < self.get(right) {
                        place = target;
                    }
                }
                Action::JumpIfSame(left, right, target) => {
                    if self.get(left) == self.get(right) {
                        place = target;
                    }
                }
                Action::Push(value) => self.push(self.get(value)),
                Action::Pop(register) => self.registers[register] = self.pop(),
                Action::Call(target) => {
                    self.push(place as i64);
                    place = target;
                }
                Action::Return => place = self.pop() as usize,
                Action::Print(value) => println!("{}", self.get(value)),
                Action::Halt => return times_run,
            }
        }
    }
}

fn main() {
    let program = parse_program(SOURCE);
    let mut machine = Machine::new();
    let times_run = machine.run(&program);

    println!(
        "{} instructions, {} steps, stack {}",
        program.len(),
        times_run.iter().sum::<usize>(),
        machine.highest_stack
    );

    let registers: Vec<String> = REGISTER_NAMES
        .iter()
        .zip(machine.registers)
        .map(|(name, number)| format!("{name}={number}"))
        .collect();
    println!("{}", registers.join(" "));

    let mut totals: BTreeMap<&str, usize> = BTreeMap::new();
    for (instruction, times) in program.iter().zip(times_run) {
        *totals.entry(instruction.name).or_default() += times;
    }
    let mut totals: Vec<_> = totals.into_iter().filter(|(_, times)| *times > 0).collect();
    totals.sort_by_key(|(name, times)| (Reverse(*times), *name));
    for (name, times) in totals {
        println!("{name:<6}{times:>8}");
    }
}
