import configparser
import csv
from collections import defaultdict
from dataclasses import dataclass

SETTINGS = """
; what the columns of the file must hold
[report]
title = Orders of the week
group = city
sum = total

[column id]
type = int
min = 1

[column city]
type = text
required = yes

[column item]
type = text

[column total]
type = decimal
min = 0
max = 500
"""
DATA = '''id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25
'''


@dataclass
class Column:
    name: str
    type: str
    required: bool
    low: float | None
    high: float | None


def read_columns(settings):
    columns = {}
    for section in settings.sections():
        if section.startswith("column "):
            part, name = settings[section], section.removeprefix("column ")
            columns[name] = Column(name, part["type"], part.get("required") == "yes", part.getfloat("min"), part.getfloat("max"))
    return columns


# What is wrong with a value, or ""
def problem_with(column, value):
    if not value:
        return f"{column.name} is empty" if column.required else ""
    if column.type == "text":
        return ""
    try:
        number = int(value) if column.type == "int" else float(value)
    except ValueError:
        return f"{column.name} is not {'a whole number' if column.type == 'int' else 'a number'}: {value}"
    if column.low is not None and number < column.low:
        return f"{column.name} is below {column.low:g}: {value}"
    if column.high is not None and number > column.high:
        return f"{column.name} is above {column.high:g}: {value}"
    return ""


def check(text, columns):
    good, problems = [], []
    names, *rows = csv.reader(text.splitlines())
    for i, row in enumerate(rows):
        if len(row) != len(names):
            problems.append(f"line {i + 2}: {len(row)} values instead of {len(names)}")
            continue
        found = [text for text in (problem_with(columns[name], value) for name, value in zip(names, row)) if text]
        if found:
            problems.append(f"line {i + 2}: {'; '.join(found)}")
        else:
            good.append(dict(zip(names, row)))
    return good, problems


def report(rows, settings):
    title, group, total = settings["title"], settings["group"], settings["sum"]
    print(title)
    print("-" * len(title))
    groups = defaultdict(list)
    for row in rows:
        groups[row[group]].append(float(row[total]))
    for name, values in sorted(groups.items()):
        print(f"{name:<8}{len(values):>6}{sum(values):>14.2f}")


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


settings = configparser.ConfigParser()
settings.read_string(SETTINGS)
columns = read_columns(settings)
rows, problems = check(DATA, columns)
report(rows, settings["report"])
for problem in problems:
    print(problem)
print("items:", " / ".join(row["item"] for row in rows))

random = Random(9)
lines = ["id,city,item,total"]
for i in range(60000):
    city = ["Oslo", "Lima", "Rome", "Bonn", ""][random.below(5)]
    lines.append(f'{i + 1},{city},"Thing ""{random.below(100)}"", new",{random.below(60000) // 100}.25')
rows, problems = check("\n".join(lines), columns)
report(rows, settings["report"])
print(f"{len(rows)} good rows, {len(problems)} problems, the last one: {problems[-1]}")
