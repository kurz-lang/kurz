from dataclasses import dataclass, field


class Wrong(Exception):
    pass


@dataclass
class Option:
    name: str
    short: str
    kind: str  # flag, int, text or a choice such as "low|high"
    about: str
    other: str = ""


@dataclass
class Command:
    name: str
    about: str
    inputs: list
    options: list = field(default_factory=list)


COMMANDS = [
    Command("add", "Add a task", ["title"], [
        Option("level", "l", "low|normal|high", "How urgent it is", "normal"),
        Option("days", "d", "int", "Days until it is due", "7"),
        Option("quiet", "q", "flag", "Show nothing"),
    ]),
    Command("list", "Show the tasks", [], [
        Option("find", "f", "text", "Only tasks with this text"),
        Option("all", "a", "flag", "Also those that are done"),
        Option("count", "c", "int", "At most this many", "20"),
    ]),
    Command("move", "Move a task to another place", ["from", "to"]),
]


# Splits a line at spaces, but not inside quotes
def split_line(line):
    parts, now, quoted, started = [], "", False, False
    for c in line:
        if c == '"':
            quoted, started = not quoted, True
        elif c == " " and not quoted:
            if started:
                parts.append(now)
            now, started = "", False
        else:
            now += c
            started = True
    if quoted:
        raise Wrong("a quote is not closed")
    if started:
        parts.append(now)
    return parts


def read_value(option, value):
    if option.kind == "int":
        if not value.isdigit():
            raise Wrong(f"--{option.name} needs a number, not {value}")
        return str(int(value))
    if "|" in option.kind and value not in option.kind.split("|"):
        raise Wrong(f"--{option.name} must be {' or '.join(option.kind.split('|'))}, not {value}")
    return value


def find_option(command, part):
    for option in command.options:
        if part in (f"--{option.name}", f"-{option.short}"):
            return option
    raise Wrong(f"{command.name} has no option {part}")


def parse(line):
    parts = split_line(line)
    if not parts:
        raise Wrong("no command")
    command = next((command for command in COMMANDS if command.name == parts[0]), None)
    if not command:
        raise Wrong(f"unknown command {parts[0]}")
    values = {option.name: "no" if option.kind == "flag" else option.other for option in command.options}
    inputs = []
    i = 1
    while i < len(parts):
        part = parts[i]
        i += 1
        if not part.startswith("-") or part == "-":
            inputs.append(part)
            continue
        part, equals, value = part.partition("=")
        option = find_option(command, part)
        if option.kind == "flag":
            if equals:
                raise Wrong(f"--{option.name} takes no value")
            value = "yes"
        elif not equals:
            if i == len(parts):
                raise Wrong(f"--{option.name} needs a value")
            value = parts[i]
            i += 1
        values[option.name] = value if option.kind == "flag" else read_value(option, value)
    if len(inputs) != len(command.inputs):
        raise Wrong(f"{command.name} needs {len(command.inputs)} inputs, not {len(inputs)}")
    return command.name, dict(zip(command.inputs, inputs)) | values


def show_help(command):
    print(f"{command.name}{''.join(f' <{name}>' for name in command.inputs)}: {command.about}")
    for option in command.options:
        kind = "" if option.kind == "flag" else f" <{option.kind}>"
        other = f" ({option.other})" if option.other else ""
        print(f"  {f'-{option.short}, --{option.name}{kind}':<34}{option.about}{other}")


for command in COMMANDS:
    show_help(command)
LINES = """add "Buy tea" --level high -d 2
add Call -q --level=low
add
add Tea --level soon
add Tea -d two
add Tea --days
add "Tea
list --all -f "tea and cake" --count=007
list --quiet
list --all=3
move 3 1
move 3
fly away
move - 4"""
for line in LINES.split("\n"):
    try:
        name, values = parse(line)
        print(f"{name}: {', '.join(f'{key}={value}' for key, value in values.items())}")
    except Wrong as problem:
        print(f"error: {problem}")
good = 0
letters = 0
for i in range(8000):
    for line in LINES.split("\n"):
        try:
            values = parse(f"{line} {i}")[1]
            good += 1
            letters += sum(len(value) for value in values.values())
        except Wrong as problem:
            letters += len(str(problem))
print(f"{good} good lines, {letters} letters")
