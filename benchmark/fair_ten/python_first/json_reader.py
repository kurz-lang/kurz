from dataclasses import dataclass

RECORD_COUNT = 30_000
LITERALS = {"null": None, "true": True, "false": False}


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class JsonParser:
    def __init__(self, text):
        self.text = text
        self.position = 0

    def parse(self):
        value = self.parse_value()
        self.skip_spaces()
        if self.position != len(self.text):
            raise self.error("unexpected text after the value")
        return value

    def error(self, message):
        return ValueError(f"{message} at position {self.position}")

    def skip_spaces(self):
        while self.peek() in (" ", "\t", "\n", "\r"):
            self.position += 1

    def peek(self):
        return self.text[self.position : self.position + 1]

    def accept(self, symbol):
        self.skip_spaces()
        if self.peek() != symbol:
            return False
        self.position += 1
        return True

    def expect(self, symbol):
        if not self.accept(symbol):
            raise self.error(f"expected {symbol!r}")

    def parse_value(self):
        self.skip_spaces()
        symbol = self.peek()
        if symbol == "{":
            return self.parse_object()
        if symbol == "[":
            return self.parse_list()
        if symbol == '"':
            return self.parse_string()
        if symbol == "-" or symbol.isdigit():
            return self.parse_number()
        for word, value in LITERALS.items():
            if self.text.startswith(word, self.position):
                self.position += len(word)
                return value
        raise self.error("expected a value")

    def parse_object(self):
        self.expect("{")
        result = {}
        if self.accept("}"):
            return result
        while True:
            self.skip_spaces()
            key = self.parse_string()
            self.expect(":")
            result[key] = self.parse_value()
            if not self.accept(","):
                self.expect("}")
                return result

    def parse_list(self):
        self.expect("[")
        result = []
        if self.accept("]"):
            return result
        while True:
            result.append(self.parse_value())
            if not self.accept(","):
                self.expect("]")
                return result

    def parse_string(self):
        self.expect('"')
        parts = []
        while (symbol := self.peek()) != '"':
            if symbol == "\\":
                self.position += 1
                symbol = self.peek()
                if symbol not in ('"', "\\"):
                    raise self.error("unknown escape")
            if not symbol:
                raise self.error("unfinished text")
            parts.append(symbol)
            self.position += 1
        self.position += 1
        return "".join(parts)

    def parse_number(self):
        start = self.position
        if self.peek() == "-":
            self.position += 1
        while self.peek().isdigit():
            self.position += 1
        return int(self.text[start : self.position])


@dataclass
class Statistics:
    values: int = 0
    depth: int = 0
    total: int = 0
    letters: int = 0

    def visit(self, value, depth=1):
        self.values += 1
        self.depth = max(self.depth, depth)
        match value:
            case dict():
                for child in value.values():
                    self.visit(child, depth + 1)
            case list():
                for child in value:
                    self.visit(child, depth + 1)
            case str():
                self.letters += len(value)
            case bool() | None:
                pass
            case int():
                self.total += value


def make_record(index, random):
    name = f'the \\"{index}\\"' if index % 10 == 0 else f"user{index}"
    score = random.next(1000) - 500
    tags = ", ".join(f'"t{random.next(50)}"' for _ in range(random.next(4)))
    active = "true" if random.next(2) == 1 else "false"
    if index % 3 == 0:
        boss = "null"
    else:
        boss = f'{{"id": {random.next(index)}, "since": {1990 + random.next(30)}}}'
    return (
        f'{{"id": {index}, "name": "{name}", "score": {score}, '
        f'"tags": [{tags}], "active": {active}, "boss": {boss}}}'
    )


def make_json(record_count):
    random = RandomGenerator()
    records = (make_record(index, random) for index in range(record_count))
    return f"[{', '.join(records)}]"


def write_string(text):
    escaped = text.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'


def write_json(value):
    match value:
        case None:
            return "null"
        case True:
            return "true"
        case False:
            return "false"
        case int():
            return str(value)
        case str():
            return write_string(value)
        case list():
            return f"[{', '.join(map(write_json, value))}]"
        case dict():
            members = (
                f"{write_string(key)}: {write_json(child)}"
                for key, child in value.items()
            )
            return f"{{{', '.join(members)}}}"
        case _:
            raise TypeError(f"cannot write {type(value).__name__} as JSON")


def main():
    text = make_json(RECORD_COUNT)
    records = JsonParser(text).parse()
    statistics = Statistics()
    statistics.visit(records)
    print("size", len(text))
    print("values", statistics.values)
    print("depth", statistics.depth)
    print("total", statistics.total)
    print("letters", statistics.letters)
    print(write_json(records[10]))
    print("same", "yes" if write_json(records) == text else "no")


if __name__ == "__main__":
    main()
