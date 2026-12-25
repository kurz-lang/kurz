use std::collections::HashMap;

const MEMORY_SIZE: usize = 1000;
const REGISTER_NAMES: [&str; 8] = ["a", "b", "c", "d", "e", "f", "g", "h"];

const PROGRAM: &str = "\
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

#[derive(Clone, Copy)]
enum Operand {
    Register(usize),
    Number(i64),
}

#[derive(Clone, Copy)]
enum Operation {
    Set(usize, Operand),
    Add(usize, Operand),
    Sub(usize, Operand),
    Mul(usize, Operand),
    Div(usize, Operand),
    Mod(usize, Operand),
    Load(usize, Operand),
    Store(Operand, Operand),
    Jump(usize),
    JumpIfLess(Operand, Operand, usize),
    JumpIfSame(Operand, Operand, usize),
    Push(Operand),
    Pop(usize),
    Call(usize),
    Return,
    Print(Operand),
    Halt,
}

struct Instruction<'a> {
    name: &'a str,
    operation: Operation,
}

fn parse_register(text: &str) -> usize {
    REGISTER_NAMES
        .iter()
        .position(|name| *name == text)
        .unwrap_or_else(|| panic!("unknown register {text}"))
}

fn parse_operand(text: &str) -> Operand {
    match text.parse() {
        Ok(number) => Operand::Number(number),
        Err(_) => Operand::Register(parse_register(text)),
    }
}

fn parse_operation(parts: &[&str], labels: &HashMap<&str, usize>) -> Operation {
    let label = |name: &str| {
        *labels
            .get(name)
            .unwrap_or_else(|| panic!("unknown label {name}"))
    };
    match *parts {
        ["set", r, v] => Operation::Set(parse_register(r), parse_operand(v)),
        ["add", r, v] => Operation::Add(parse_register(r), parse_operand(v)),
        ["sub", r, v] => Operation::Sub(parse_register(r), parse_operand(v)),
        ["mul", r, v] => Operation::Mul(parse_register(r), parse_operand(v)),
        ["div", r, v] => Operation::Div(parse_register(r), parse_operand(v)),
        ["mod", r, v] => Operation::Mod(parse_register(r), parse_operand(v)),
        ["load", r, v] => Operation::Load(parse_register(r), parse_operand(v)),
        ["store", v, w] => Operation::Store(parse_operand(v), parse_operand(w)),
        ["jump", l] => Operation::Jump(label(l)),
        ["jless", v, w, l] => {
            Operation::JumpIfLess(parse_operand(v), parse_operand(w), label(l))
        }
        ["jsame", v, w, l] => {
            Operation::JumpIfSame(parse_operand(v), parse_operand(w), label(l))
        }
        ["push", v] => Operation::Push(parse_operand(v)),
        ["pop", r] => Operation::Pop(parse_register(r)),
        ["call", l] => Operation::Call(label(l)),
        ["ret"] => Operation::Return,
        ["print", v] => Operation::Print(parse_operand(v)),
        ["halt"] => Operation::Halt,
        _ => panic!("unknown instruction {}", parts.join(" ")),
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
        .map(|parts| Instruction {
            name: parts[0],
            operation: parse_operation(parts, &labels),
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

    fn value(&self, operand: Operand) -> i64 {
        match operand {
            Operand::Register(register) => self.registers[register],
            Operand::Number(number) => number,
        }
    }

    fn push(&mut self, value: i64) {
        self.stack.push(value);
        self.highest_stack = self.highest_stack.max(self.stack.len());
    }

    fn pop(&mut self) -> i64 {
        self.stack.pop().expect("the stack is empty")
    }

    fn run(&mut self, program: &[Instruction]) -> Vec<u64> {
        let mut executions = vec![0; program.len()];
        let mut place = 0;
        loop {
            executions[place] += 1;
            let operation = program[place].operation;
            place += 1;
            match operation {
                Operation::Set(r, v) => self.registers[r] = self.value(v),
                Operation::Add(r, v) => self.registers[r] += self.value(v),
                Operation::Sub(r, v) => self.registers[r] -= self.value(v),
                Operation::Mul(r, v) => self.registers[r] *= self.value(v),
                Operation::Div(r, v) => self.registers[r] /= self.value(v),
                Operation::Mod(r, v) => self.registers[r] %= self.value(v),
                Operation::Load(r, cell) => {
                    self.registers[r] = self.memory[self.value(cell) as usize];
                }
                Operation::Store(cell, v) => {
                    self.memory[self.value(cell) as usize] = self.value(v);
                }
                Operation::Jump(target) => place = target,
                Operation::JumpIfLess(v, w, target) => {
                    if self.value(v) < self.value(w) {
                        place = target;
                    }
                }
                Operation::JumpIfSame(v, w, target) => {
                    if self.value(v) == self.value(w) {
                        place = target;
                    }
                }
                Operation::Push(v) => self.push(self.value(v)),
                Operation::Pop(r) => self.registers[r] = self.pop(),
                Operation::Call(target) => {
                    self.push(place as i64);
                    place = target;
                }
                Operation::Return => place = self.pop() as usize,
                Operation::Print(v) => println!("{}", self.value(v)),
                Operation::Halt => return executions,
            }
        }
    }
}

fn count_by_name<'a>(program: &[Instruction<'a>], executions: &[u64]) -> Vec<(&'a str, u64)> {
    let mut totals: HashMap<&str, u64> = HashMap::new();
    for (instruction, count) in program.iter().zip(executions) {
        if *count > 0 {
            *totals.entry(instruction.name).or_default() += count;
        }
    }
    let mut sorted: Vec<_> = totals.into_iter().collect();
    sorted.sort_by(|(name_a, count_a), (name_b, count_b)| {
        count_b.cmp(count_a).then(name_a.cmp(name_b))
    });
    sorted
}

fn main() {
    let program = parse_program(PROGRAM);
    let mut machine = Machine::new();
    let executions = machine.run(&program);

    println!(
        "{} instructions, {} steps, stack {}",
        program.len(),
        executions.iter().sum::<u64>(),
        machine.highest_stack
    );
    let registers: Vec<String> = REGISTER_NAMES
        .iter()
        .zip(machine.registers)
        .map(|(name, value)| format!("{name}={value}"))
        .collect();
    println!("{}", registers.join(" "));
    for (name, count) in count_by_name(&program, &executions) {
        println!("{name:<6}{count:>8}");
    }
}
