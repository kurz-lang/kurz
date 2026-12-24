import re


class Calculator:
    def __init__(self, tokens, names):
        self.tokens, self.names, self.pos = tokens, names, 0

    def take(self):
        self.pos += 1
        return self.tokens[self.pos - 1]

    def sum(self):
        total = self.product()
        while self.tokens[self.pos] in ("+", "-"):
            total += self.product() if self.take() == "+" else -self.product()
        return total

    def product(self):
        total = self.value()
        while self.tokens[self.pos] in ("*", "/"):
            if self.take() == "*":
                total *= self.value()
            else:
                by = self.value()
                if by == 0:
                    raise ValueError("cannot divide by zero")
                total /= by
        return total

    def value(self):
        token = self.take()
        if token == "-":
            return -self.value()
        if token == "(":
            inner = self.sum()
            if self.take() != ")":
                raise ValueError("missing )")
            return inner
        if re.fullmatch(r"[\d.]+", token):
            return float(token)
        if token not in self.names:
            raise ValueError(f"unknown name {token}")
        return self.names[token]


names = {"pi": 3.14159}
for line in ["2 + 3 * 4", "x = (2 + 3) * -4", "x / 8 + pi", "y + 1", "1 / (x + 20)", "(1 + 2"]:
    try:
        name, source = line.split(" = ") if "=" in line else ("", line)
        answer = Calculator(re.findall(r"[\d.]+|\w+|\S", source) + [""], names).sum()
        if name:
            names[name] = answer
        print(f"{line} -> {answer:.3f}")
    except ValueError as problem:
        print(f"{line} -> error: {problem}")
