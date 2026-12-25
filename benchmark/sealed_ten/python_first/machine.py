import operator
from collections import Counter
from typing import NamedTuple

REGISTERS = "abcdefgh"
MEMORY_SIZE = 1000

ARITHMETIC = {
    "add": operator.add,
    "sub": operator.sub,
    "mul": operator.mul,
    "div": operator.floordiv,
    "mod": operator.mod,
}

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


class Instruction(NamedTuple):
    name: str
    parts: tuple[str | int, ...]


def parse_program(source: str) -> list[Instruction]:
    labels: dict[str, int] = {}
    lines: list[list[str]] = []
    for line in source.splitlines():
        words = line.partition("#")[0].split()
        if words and words[0].endswith(":"):
            labels[words.pop(0).removesuffix(":")] = len(lines)
        if words:
            lines.append(words)

    def parse_part(text: str) -> str | int:
        if text in REGISTERS:
            return text
        if text in labels:
            return labels[text]
        return int(text)

    return [Instruction(name, tuple(map(parse_part, parts))) for name, *parts in lines]


class Machine:
    def __init__(self, program: list[Instruction]) -> None:
        self.program = program
        self.registers = dict.fromkeys(REGISTERS, 0)
        self.memory = [0] * MEMORY_SIZE
        self.stack: list[int] = []
        self.greatest_stack = 0
        self.executed: Counter[str] = Counter()

    def value(self, part: str | int) -> int:
        return self.registers[part] if isinstance(part, str) else part

    def push(self, value: int) -> None:
        self.stack.append(value)
        self.greatest_stack = max(self.greatest_stack, len(self.stack))

    def run(self) -> None:
        registers = self.registers
        value = self.value
        place = 0
        while True:
            name, parts = self.program[place]
            self.executed[name] += 1
            place += 1
            match name, parts:
                case "set", (target, source):
                    registers[target] = value(source)
                case "add" | "sub" | "mul" | "div" | "mod", (target, source):
                    registers[target] = ARITHMETIC[name](
                        registers[target], value(source)
                    )
                case "load", (target, cell):
                    registers[target] = self.memory[value(cell)]
                case "store", (cell, source):
                    self.memory[value(cell)] = value(source)
                case "jump", (label,):
                    place = label
                case "jless", (left, right, label):
                    if value(left) < value(right):
                        place = label
                case "jsame", (left, right, label):
                    if value(left) == value(right):
                        place = label
                case "push", (source,):
                    self.push(value(source))
                case "pop", (target,):
                    registers[target] = self.stack.pop()
                case "call", (label,):
                    self.push(place)
                    place = label
                case "ret", ():
                    place = self.stack.pop()
                case "print", (source,):
                    print(value(source))
                case "halt", ():
                    return
                case _:
                    raise ValueError(f"unknown instruction: {name} {parts}")


def main() -> None:
    program = parse_program(PROGRAM)
    machine = Machine(program)
    machine.run()

    print(
        f"{len(program)} instructions, {machine.executed.total()} steps, "
        f"stack {machine.greatest_stack}"
    )
    print(" ".join(f"{name}={value}" for name, value in machine.registers.items()))
    for name, count in sorted(
        machine.executed.items(), key=lambda item: (-item[1], item[0])
    ):
        print(f"{name:<6}{count:>8}")


if __name__ == "__main__":
    main()
