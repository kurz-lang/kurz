RECORD_COUNT = 30_000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_record(i, random):
    name = f'the \\"{i}\\"' if i % 10 == 0 else f"user{i}"
    score = random.next(1000) - 500
    tags = ", ".join(f'"t{random.next(50)}"' for _ in range(random.next(4)))
    active = "true" if random.next(2) == 1 else "false"
    if i % 3 == 0:
        boss = "null"
    else:
        boss = f'{{"id": {random.next(i)}, "since": {1990 + random.next(30)}}}'
    return (
        f'{{"id": {i}, "name": "{name}", "score": {score}, '
        f'"tags": [{tags}], "active": {active}, "boss": {boss}}}'
    )


class Parser:
    LITERALS = {"null": None, "true": True, "false": False}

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
        while self.text[self.position : self.position + 1] in (" ", "\n", "\r", "\t"):
            self.position += 1

    def accept(self, symbol):
        self.skip_spaces()
        if self.text.startswith(symbol, self.position):
            self.position += len(symbol)
            return True
        return False

    def expect(self, symbol):
        if not self.accept(symbol):
            raise self.error(f"expected {symbol!r}")

    def parse_value(self):
        if self.accept("{"):
            return self.parse_object()
        if self.accept("["):
            return self.parse_list()
        if self.accept('"'):
            return self.parse_string()
        for word, value in self.LITERALS.items():
            if self.accept(word):
                return value
        return self.parse_number()

    def parse_object(self):
        result = {}
        if self.accept("}"):
            return result
        while True:
            self.expect('"')
            key = self.parse_string()
            self.expect(":")
            result[key] = self.parse_value()
            if self.accept("}"):
                return result
            self.expect(",")

    def parse_list(self):
        result = []
        if self.accept("]"):
            return result
        while True:
            result.append(self.parse_value())
            if self.accept("]"):
                return result
            self.expect(",")

    def parse_string(self):
        characters = []
        while self.position < len(self.text):
            character = self.text[self.position]
            self.position += 1
            if character == '"':
                return "".join(characters)
            if character == "\\":
                character = self.text[self.position : self.position + 1]
                if character not in ('"', "\\"):
                    raise self.error("unknown escape")
                self.position += 1
            characters.append(character)
        raise self.error("unfinished string")

    def parse_number(self):
        start = self.position
        if self.text.startswith("-", start):
            self.position += 1
        digits_start = self.position
        while self.text[self.position : self.position + 1].isdigit():
            self.position += 1
        if self.position == digits_start:
            raise self.error("expected a value")
        return int(self.text[start : self.position])


def quote(text):
    escaped = text.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'


def to_json(value):
    match value:
        case None:
            return "null"
        case True:
            return "true"
        case False:
            return "false"
        case str():
            return quote(value)
        case list():
            return "[" + ", ".join(map(to_json, value)) + "]"
        case dict():
            members = (f"{quote(key)}: {to_json(member)}" for key, member in value.items())
            return "{" + ", ".join(members) + "}"
        case _:
            return str(value)


class Statistics:
    def __init__(self):
        self.values = 0
        self.depth = 0
        self.total = 0
        self.letters = 0

    def visit(self, value, depth=1):
        self.values += 1
        self.depth = max(self.depth, depth)
        match value:
            case bool():
                pass
            case int():
                self.total += value
            case str():
                self.letters += len(value)
            case list():
                for item in value:
                    self.visit(item, depth + 1)
            case dict():
                for member in value.values():
                    self.visit(member, depth + 1)


def main():
    random = Random()
    text = "[" + ", ".join(make_record(i, random) for i in range(RECORD_COUNT)) + "]"
    records = Parser(text).parse()
    statistics = Statistics()
    statistics.visit(records)
    print("size", len(text))
    print("values", statistics.values)
    print("depth", statistics.depth)
    print("total", statistics.total)
    print("letters", statistics.letters)
    print(to_json(records[10]))
    print("same", "yes" if to_json(records) == text else "no")


if __name__ == "__main__":
    main()
