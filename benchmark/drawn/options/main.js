class Wrong extends Error {}

const COMMANDS = [
  {
    name: "add", about: "Add a task", inputs: ["title"], options: [
      { name: "level", short: "l", kind: "low|normal|high", about: "How urgent it is", other: "normal" },
      { name: "days", short: "d", kind: "int", about: "Days until it is due", other: "7" },
      { name: "quiet", short: "q", kind: "flag", about: "Show nothing" },
    ],
  },
  {
    name: "list", about: "Show the tasks", inputs: [], options: [
      { name: "find", short: "f", kind: "text", about: "Only tasks with this text" },
      { name: "all", short: "a", kind: "flag", about: "Also those that are done" },
      { name: "count", short: "c", kind: "int", about: "At most this many", other: "20" },
    ],
  },
  { name: "move", about: "Move a task to another place", inputs: ["from", "to"], options: [] },
];

// Splits a line at spaces, but not inside quotes
function splitLine(line) {
  const parts = [];
  let now = "", quoted = false, started = false;
  for (const c of line) {
    if (c === '"') {
      quoted = !quoted;
      started = true;
    } else if (c === " " && !quoted) {
      if (started) parts.push(now);
      now = "";
      started = false;
    } else {
      now += c;
      started = true;
    }
  }
  if (quoted) throw new Wrong("a quote is not closed");
  if (started) parts.push(now);
  return parts;
}

function readValue(option, value) {
  if (option.kind === "int") {
    if (!/^\d+$/.test(value)) throw new Wrong(`--${option.name} needs a number, not ${value}`);
    return String(Number(value));
  }
  const choices = option.kind.split("|");
  if (choices.length > 1 && !choices.includes(value)) throw new Wrong(`--${option.name} must be ${choices.join(" or ")}, not ${value}`);
  return value;
}

function findOption(command, part) {
  const option = command.options.find(({ name, short }) => part === `--${name}` || part === `-${short}`);
  if (!option) throw new Wrong(`${command.name} has no option ${part}`);
  return option;
}

function parse(line) {
  const parts = splitLine(line);
  if (!parts.length) throw new Wrong("no command");
  const command = COMMANDS.find(({ name }) => name === parts[0]);
  if (!command) throw new Wrong(`unknown command ${parts[0]}`);
  const values = {}, inputs = [];
  for (const { name, kind, other = "" } of command.options) values[name] = kind === "flag" ? "no" : other;
  for (let i = 1; i < parts.length; i++) {
    const part = parts[i];
    if (!part.startsWith("-") || part === "-") {
      inputs.push(part);
      continue;
    }
    const equals = part.indexOf("=");
    const option = findOption(command, equals < 0 ? part : part.slice(0, equals));
    if (option.kind === "flag") {
      if (equals >= 0) throw new Wrong(`--${option.name} takes no value`);
      values[option.name] = "yes";
    } else if (equals >= 0) {
      values[option.name] = readValue(option, part.slice(equals + 1));
    } else {
      if (++i === parts.length) throw new Wrong(`--${option.name} needs a value`);
      values[option.name] = readValue(option, parts[i]);
    }
  }
  if (inputs.length !== command.inputs.length) throw new Wrong(`${command.name} needs ${command.inputs.length} inputs, not ${inputs.length}`);
  const named = Object.fromEntries(command.inputs.map((name, i) => [name, inputs[i]]));
  return [command.name, { ...named, ...values }];
}

function showHelp({ name, about, inputs, options }) {
  console.log(`${name}${inputs.map((input) => ` <${input}>`).join("")}: ${about}`);
  for (const option of options) {
    const kind = option.kind === "flag" ? "" : ` <${option.kind}>`;
    const other = option.other ? ` (${option.other})` : "";
    console.log(`  ${`-${option.short}, --${option.name}${kind}`.padEnd(34)}${option.about}${other}`);
  }
}

COMMANDS.forEach(showHelp);
const LINES = `add "Buy tea" --level high -d 2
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
move - 4`.split("\n");
for (const line of LINES) {
  try {
    const [name, values] = parse(line);
    console.log(`${name}: ${Object.entries(values).map(([key, value]) => `${key}=${value}`).join(", ")}`);
  } catch (problem) {
    if (!(problem instanceof Wrong)) throw problem;
    console.log(`error: ${problem.message}`);
  }
}
let good = 0, letters = 0;
for (let i = 0; i < 8000; i++) {
  for (const line of LINES) {
    try {
      const [, values] = parse(`${line} ${i}`);
      good++;
      for (const value of Object.values(values)) letters += value.length;
    } catch (problem) {
      if (!(problem instanceof Wrong)) throw problem;
      letters += problem.message.length;
    }
  }
}
console.log(`${good} good lines, ${letters} letters`);
