class Random:
    def __init__(self):
        self.seed = 42

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968

def make_json(count):
    random = Random()
    records = []
    for i in range(count):
        name = f'the \\"{i}\\"' if i % 10 == 0 else f"user{i}"
        score = random.next(1000) - 500
        tags = ", ".join(f'"t{random.next(50)}"' for _ in range(random.next(4)))
        active = "true" if random.next(2) == 1 else "false"
        boss = "null" if i % 3 == 0 else f'{{"id": {random.next(i)}, "since": {1990 + random.next(30)}}}'
        records.append(f'{{"id": {i}, "name": "{name}", "score": {score}, "tags": [{tags}], "active": {active}, "boss": {boss}}}')
    return "[" + ", ".join(records) + "]"

class Parser:
    def __init__(self, text):
        self.text = text
        self.pos = 0

    def skip_spaces(self):
        while self.text[self.pos] == " ":
            self.pos += 1

    def value(self):
        self.skip_spaces()
        letter = self.text[self.pos]
        if letter == "[":
            return self.list()
        if letter == "{":
            return self.object()
        if letter == '"':
            return self.string()
        if letter == "t":
            self.pos += 4
            return True
        if letter == "f":
            self.pos += 5
            return False
        if letter == "n":
            self.pos += 4
            return None
        return self.number()

    def list(self):
        items = []
        self.pos += 1
        self.skip_spaces()
        while self.text[self.pos] != "]":
            items.append(self.value())
            self.skip_spaces()
            if self.text[self.pos] == ",":
                self.pos += 1
        self.pos += 1
        return items

    def object(self):
        fields = {}
        self.pos += 1
        self.skip_spaces()
        while self.text[self.pos] != "}":
            self.skip_spaces()
            key = self.string()
            self.skip_spaces()
            self.pos += 1
            fields[key] = self.value()
            self.skip_spaces()
            if self.text[self.pos] == ",":
                self.pos += 1
        self.pos += 1
        return fields

    def string(self):
        letters = []
        self.pos += 1
        while self.text[self.pos] != '"':
            if self.text[self.pos] == "\\":
                self.pos += 1
            letters.append(self.text[self.pos])
            self.pos += 1
        self.pos += 1
        return "".join(letters)

    def number(self):
        start = self.pos
        if self.text[self.pos] == "-":
            self.pos += 1
        while self.text[self.pos].isdigit():
            self.pos += 1
        return int(self.text[start:self.pos])

class Stats:
    def __init__(self):
        self.values = 0
        self.total = 0
        self.letters = 0
        self.depth = 0

    def add(self, value, depth):
        self.values += 1
        self.depth = max(self.depth, depth)
        if isinstance(value, list):
            for item in value:
                self.add(item, depth + 1)
        elif isinstance(value, dict):
            for item in value.values():
                self.add(item, depth + 1)
        elif isinstance(value, str):
            self.letters += len(value)
        elif isinstance(value, int) and not isinstance(value, bool):
            self.total += value

def quote(text):
    return '"' + text.replace('"', '\\"') + '"'

def to_json(value):
    if value is None:
        return "null"
    if value is True:
        return "true"
    if value is False:
        return "false"
    if isinstance(value, str):
        return quote(value)
    if isinstance(value, list):
        return "[" + ", ".join(to_json(item) for item in value) + "]"
    if isinstance(value, dict):
        return "{" + ", ".join(f"{quote(key)}: {to_json(item)}" for key, item in value.items()) + "}"
    return str(value)

text = make_json(30000)
data = Parser(text).value()
stats = Stats()
stats.add(data, 1)
print("size", len(text))
print("values", stats.values)
print("depth", stats.depth)
print("total", stats.total)
print("letters", stats.letters)
print(to_json(data[10]))
print("same", "yes" if to_json(data) == text else "no")
