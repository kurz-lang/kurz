from collections import Counter

PROGRAM = """\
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
"""

REGISTER_NAMES = "abcdefgh"
MEMORY_SIZE = 1000


def parse(source):
    instructions = []
    labels = {}
    for line in source.splitlines():
        parts = line.partition("#")[0].split()
        if parts and parts[0].endswith(":"):
            labels[parts.pop(0)[:-1]] = len(instructions)
        if parts:
            instructions.append(parts)
    return instructions, labels


class Machine:
    def __init__(self, source):
        self.instructions, self.labels = parse(source)
        self.registers = dict.fromkeys(REGISTER_NAMES, 0)
        self.memory = [0] * MEMORY_SIZE
        self.stack = []
        self.deepest_stack = 0
        self.place = 0
        self.running = False
        self.executed = Counter()

    def value(self, part):
        if part in self.registers:
            return self.registers[part]
        return int(part)

    def push(self, value):
        self.stack.append(value)
        self.deepest_stack = max(self.deepest_stack, len(self.stack))

    def run(self):
        self.running = True
        while self.running:
            name, *parts = self.instructions[self.place]
            self.place += 1
            self.executed[name] += 1
            self.execute(name, parts)

    def execute(self, name, parts):
        match name, parts:
            case "set", [register, value]:
                self.registers[register] = self.value(value)
            case "add", [register, value]:
                self.registers[register] += self.value(value)
            case "sub", [register, value]:
                self.registers[register] -= self.value(value)
            case "mul", [register, value]:
                self.registers[register] *= self.value(value)
            case "div", [register, value]:
                self.registers[register] //= self.value(value)
            case "mod", [register, value]:
                self.registers[register] %= self.value(value)
            case "load", [register, cell]:
                self.registers[register] = self.memory[self.value(cell)]
            case "store", [cell, value]:
                self.memory[self.value(cell)] = self.value(value)
            case "jump", [label]:
                self.place = self.labels[label]
            case "jless", [left, right, label]:
                if self.value(left) < self.value(right):
                    self.place = self.labels[label]
            case "jsame", [left, right, label]:
                if self.value(left) == self.value(right):
                    self.place = self.labels[label]
            case "push", [value]:
                self.push(self.value(value))
            case "pop", [register]:
                self.registers[register] = self.stack.pop()
            case "call", [label]:
                self.push(self.place)
                self.place = self.labels[label]
            case "ret", []:
                self.place = self.stack.pop()
            case "print", [value]:
                print(self.value(value))
            case "halt", []:
                self.running = False
            case _:
                raise ValueError(f"unknown instruction: {name} {' '.join(parts)}")


def main():
    machine = Machine(PROGRAM)
    machine.run()
    print(
        f"{len(machine.instructions)} instructions, "
        f"{machine.executed.total()} steps, stack {machine.deepest_stack}"
    )
    print(" ".join(f"{name}={value}" for name, value in machine.registers.items()))
    by_frequency = sorted(machine.executed.items(), key=lambda item: (-item[1], item[0]))
    for name, count in by_frequency:
        print(f"{name:<6}{count:>8}")


if __name__ == "__main__":
    main()
