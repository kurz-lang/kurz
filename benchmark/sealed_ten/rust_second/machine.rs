use std::cmp::Reverse;
use std::collections::{BTreeMap, HashMap};

const PROGRAM: &str = r"# make 300 numbers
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

const REGISTER_COUNT: usize = 8;
const MEMORY_SIZE: usize = 1000;

#[derive(Clone, Copy)]
enum Value {
    Register(usize),
    Number(i64),
}

#[derive(Clone, Copy)]
enum Operation {
    Set(usize, Value),
    Add(usize, Value),
    Sub(usize, Value),
    Mul(usize, Value),
    Div(usize, Value),
    Mod(usize, Value),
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

struct Instruction<'a> {
    name: &'a str,
    operation: Operation,
}

fn find_register(text: &str) -> Option<usize> {
    match text.as_bytes() {
        [letter @ b'a'..=b'h'] => Some(usize::from(letter - b'a')),
        _ => None,
    }
}

fn parse_register(text: &str) -> usize {
    find_register(text).unwrap_or_else(|| panic!("not a register: {text}"))
}

fn parse_value(text: &str) -> Value {
    match find_register(text) {
        Some(register) => Value::Register(register),
        None => Value::Number(text.parse().unwrap_or_else(|_| panic!("not a value: {text}"))),
    }
}

fn parse_operation(parts: &[&str], labels: &HashMap<&str, usize>) -> Operation {
    let label = |name: &str| *labels.get(name).unwrap_or_else(|| panic!("unknown label: {name}"));
    match *parts {
        ["set", r, v] => Operation::Set(parse_register(r), parse_value(v)),
        ["add", r, v] => Operation::Add(parse_register(r), parse_value(v)),
        ["sub", r, v] => Operation::Sub(parse_register(r), parse_value(v)),
        ["mul", r, v] => Operation::Mul(parse_register(r), parse_value(v)),
        ["div", r, v] => Operation::Div(parse_register(r), parse_value(v)),
        ["mod", r, v] => Operation::Mod(parse_register(r), parse_value(v)),
        ["load", r, v] => Operation::Load(parse_register(r), parse_value(v)),
        ["store", v, w] => Operation::Store(parse_value(v), parse_value(w)),
        ["jump", l] => Operation::Jump(label(l)),
        ["jless", v, w, l] => Operation::JumpIfLess(parse_value(v), parse_value(w), label(l)),
        ["jsame", v, w, l] => Operation::JumpIfSame(parse_value(v), parse_value(w), label(l)),
        ["push", v] => Operation::Push(parse_value(v)),
        ["pop", r] => Operation::Pop(parse_register(r)),
        ["call", l] => Operation::Call(label(l)),
        ["ret"] => Operation::Return,
        ["print", v] => Operation::Print(parse_value(v)),
        ["halt"] => Operation::Halt,
        _ => panic!("unknown instruction: {}", parts.join(" ")),
    }
}

fn parse_program(source: &str) -> Vec<Instruction<'_>> {
    let mut labels = HashMap::new();
    let mut lines: Vec<Vec<&str>> = Vec::new();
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
        .map(|parts| Instruction { name: parts[0], operation: parse_operation(parts, &labels) })
        .collect()
}

struct Machine {
    registers: [i64; REGISTER_COUNT],
    memory: Vec<i64>,
    stack: Vec<i64>,
    highest_stack: usize,
    position: usize,
    halted: bool,
}

impl Machine {
    fn new() -> Self {
        Self {
            registers: [0; REGISTER_COUNT],
            memory: vec![0; MEMORY_SIZE],
            stack: Vec::new(),
            highest_stack: 0,
            position: 0,
            halted: false,
        }
    }

    fn value(&self, value: Value) -> i64 {
        match value {
            Value::Register(register) => self.registers[register],
            Value::Number(number) => number,
        }
    }

    fn push(&mut self, value: i64) {
        self.stack.push(value);
        self.highest_stack = self.highest_stack.max(self.stack.len());
    }

    fn pop(&mut self) -> i64 {
        self.stack.pop().expect("the stack is empty")
    }

    fn execute(&mut self, operation: Operation) {
        self.position += 1;
        match operation {
            Operation::Set(r, v) => self.registers[r] = self.value(v),
            Operation::Add(r, v) => self.registers[r] += self.value(v),
            Operation::Sub(r, v) => self.registers[r] -= self.value(v),
            Operation::Mul(r, v) => self.registers[r] *= self.value(v),
            Operation::Div(r, v) => self.registers[r] /= self.value(v),
            Operation::Mod(r, v) => self.registers[r] %= self.value(v),
            Operation::Load(r, v) => self.registers[r] = self.memory[self.value(v) as usize],
            Operation::Store(v, w) => {
                let cell = self.value(v) as usize;
                self.memory[cell] = self.value(w);
            }
            Operation::Jump(target) => self.position = target,
            Operation::JumpIfLess(v, w, target) => {
                if self.value(v) < self.value(w) {
                    self.position = target;
                }
            }
            Operation::JumpIfSame(v, w, target) => {
                if self.value(v) == self.value(w) {
                    self.position = target;
                }
            }
            Operation::Push(v) => self.push(self.value(v)),
            Operation::Pop(r) => self.registers[r] = self.pop(),
            Operation::Call(target) => {
                self.push(self.position as i64);
                self.position = target;
            }
            Operation::Return => self.position = self.pop() as usize,
            Operation::Print(v) => println!("{}", self.value(v)),
            Operation::Halt => self.halted = true,
        }
    }
}

fn main() {
    let program = parse_program(PROGRAM);
    let mut machine = Machine::new();
    let mut executed = vec![0u64; program.len()];
    while !machine.halted {
        let position = machine.position;
        executed[position] += 1;
        machine.execute(program[position].operation);
    }

    let steps: u64 = executed.iter().sum();
    println!("{} instructions, {steps} steps, stack {}", program.len(), machine.highest_stack);

    let registers: Vec<String> = ('a'..='h')
        .zip(machine.registers)
        .map(|(name, value)| format!("{name}={value}"))
        .collect();
    println!("{}", registers.join(" "));

    let mut counts_by_name = BTreeMap::new();
    for (instruction, count) in program.iter().zip(executed) {
        *counts_by_name.entry(instruction.name).or_insert(0) += count;
    }
    let mut counts: Vec<(&str, u64)> =
        counts_by_name.into_iter().filter(|&(_, count)| count > 0).collect();
    counts.sort_by_key(|&(name, count)| (Reverse(count), name));
    for (name, count) in counts {
        println!("{name:<6}{count:>8}");
    }
}
