# A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
import sys


class Template:
    def __init__(self, source):
        self.parts = []  # (kind, text), where kind is text, value or tag
        while source:
            start = source.find("{")
            while start >= 0 and source[start + 1] not in "{%":
                start = source.find("{", start + 1)
            if start < 0:
                start = len(source)
            if start:
                self.parts.append(("text", source[:start]))
            source = source[start:]
            if source:
                is_value = source[1] == "{"
                end = source.index("}}" if is_value else "%}")
                self.parts.append(("value" if is_value else "tag", source[2:end].strip()))
                source = source[end + 2 :]
        self.pos = 0
        self.nodes = self.block()

    # The nodes up to an else, an end, or the end of the template
    def block(self):
        nodes = []
        while self.pos < len(self.parts):
            kind, text = self.parts[self.pos]
            if kind == "tag" and text in ("else", "end"):
                break
            self.pos += 1
            if kind == "text":
                nodes.append(("text", text))
            elif kind == "value":
                path, *filters = text.split("|")
                nodes.append(("value", path.split("."), filters))
            else:
                words = text.split()
                body, other = self.block(), []
                if self.parts[self.pos][1] == "else":
                    self.pos += 1
                    other = self.block()
                self.pos += 1
                if words[0] == "for":
                    nodes.append(("for", words[1], words[3].split("."), body))
                elif words[0] == "if":
                    nodes.append(("if", words[1].split("."), body, other))
                else:
                    raise ValueError(f"unknown tag {text}")
        return nodes

    def render(self, data):
        out = []
        render(self.nodes, [data], out)
        return "".join(out)


def look_up(path, scopes):
    for scope in reversed(scopes):
        if path[0] in scope:
            value = scope[path[0]]
            for name in path[1:]:
                value = value.get(name, "")
            return value
    return ""


def escape(text):
    return text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def money(cents):
    return f"{int(cents) // 100}.{int(cents) % 100:02}"


FILTERS = {"upper": str.upper, "escape": escape, "money": money}


def render(nodes, scopes, out):
    for node in nodes:
        match node:
            case ("text", text):
                out.append(text)
            case ("value", path, filters):
                value = look_up(path, scopes)
                for name in filters:
                    value = FILTERS[name](value)
                out.append(value)
            case ("for", name, path, body):
                for i, item in enumerate(look_up(path, scopes)):
                    render(body, scopes + [{name: item, "index": str(i + 1)}], out)
            case ("if", path, body, other):
                render(body if look_up(path, scopes) not in ("", "0", []) else other, scopes, out)


class Random:
    def __init__(self, seed):
        self.state = seed

    def below(self, limit):
        self.state = self.state * 16807 % 2147483647
        return self.state % limit


NAMES = ["Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio"]
TAGS = ["new", "sale", "eco", "gift"]


def make_shop(random, sections, products):
    def product():
        return {
            "name": NAMES[random.below(len(NAMES))],
            "price": str(random.below(9000) + 100),
            "stock": str(random.below(5)),
            "tags": [TAGS[random.below(len(TAGS))] for _ in range(random.below(3))],
        }

    return {
        "title": f"Shop {random.below(1000)}",
        "owner": "Ana",
        "sections": [
            {"name": f"Part <{i}>", "products": [product() for _ in range(random.below(products))]} for i in range(sections)
        ],
    }


template = Template(open(sys.argv[1]).read())
print(template.render(make_shop(Random(7), 3, 4)))
size, check = 0, 0
for seed in range(1, 61):
    page = template.render(make_shop(Random(seed), 20, 30))
    size += len(page)
    for byte in page.encode():
        check = (check * 31 + byte) % 1000000007
print(f"60 pages, {size} letters, check {check}")
