struct Opt {
    name: &'static str,
    short: &'static str,
    kind: &'static str,
    about: &'static str,
    other: &'static str,
}

struct Command {
    name: &'static str,
    about: &'static str,
    inputs: &'static [&'static str],
    options: &'static [Opt],
}

const COMMANDS: [Command; 3] = [
    Command {
        name: "add",
        about: "Add a task",
        inputs: &["title"],
        options: &[
            Opt { name: "level", short: "l", kind: "low|normal|high", about: "How urgent it is", other: "normal" },
            Opt { name: "days", short: "d", kind: "int", about: "Days until it is due", other: "7" },
            Opt { name: "quiet", short: "q", kind: "flag", about: "Show nothing", other: "" },
        ],
    },
    Command {
        name: "list",
        about: "Show the tasks",
        inputs: &[],
        options: &[
            Opt { name: "find", short: "f", kind: "text", about: "Only tasks with this text", other: "" },
            Opt { name: "all", short: "a", kind: "flag", about: "Also those that are done", other: "" },
            Opt { name: "count", short: "c", kind: "int", about: "At most this many", other: "20" },
        ],
    },
    Command { name: "move", about: "Move a task to another place", inputs: &["from", "to"], options: &[] },
];

// Splits a line at spaces, but not inside quotes
fn split_line(line: &str) -> Result<Vec<String>, String> {
    let mut parts = Vec::new();
    let mut now = String::new();
    let (mut quoted, mut started) = (false, false);
    for c in line.chars() {
        if c == '"' {
            quoted = !quoted;
            started = true;
        } else if c == ' ' && !quoted {
            if started {
                parts.push(std::mem::take(&mut now));
            }
            started = false;
        } else {
            now.push(c);
            started = true;
        }
    }
    if quoted {
        return Err("a quote is not closed".into());
    }
    if started {
        parts.push(now);
    }
    Ok(parts)
}

fn read_value(option: &Opt, value: &str) -> Result<String, String> {
    let name = option.name;
    if option.kind == "int" {
        return value.parse::<u64>().map(|number| number.to_string()).map_err(|_| format!("--{name} needs a number, not {value}"));
    }
    let choices: Vec<&str> = option.kind.split('|').collect();
    if choices.len() > 1 && !choices.contains(&value) {
        return Err(format!("--{name} must be {}, not {value}", choices.join(" or ")));
    }
    Ok(value.to_string())
}

type Values = Vec<(&'static str, String)>;

fn parse(line: &str) -> Result<(&'static str, Values), String> {
    let mut parts = split_line(line)?.into_iter();
    let first = parts.next().ok_or("no command")?;
    let command = COMMANDS.iter().find(|command| command.name == first).ok_or_else(|| format!("unknown command {first}"))?;
    let mut inputs = Vec::new();
    let mut values: Values = command.options.iter().map(|x| (x.name, if x.kind == "flag" { "no" } else { x.other }.to_string())).collect();
    while let Some(part) = parts.next() {
        if !part.starts_with('-') || part == "-" {
            inputs.push(part);
            continue;
        }
        let (name, value) = match part.split_once('=') {
            Some((name, value)) => (name, Some(value.to_string())),
            None => (part.as_str(), None),
        };
        let found = command.options.iter().position(|x| name == format!("--{}", x.name) || name == format!("-{}", x.short));
        let found = found.ok_or_else(|| format!("{} has no option {name}", command.name))?;
        let option = &command.options[found];
        values[found].1 = if option.kind == "flag" {
            if value.is_some() {
                return Err(format!("--{} takes no value", option.name));
            }
            "yes".to_string()
        } else {
            let value = value.or_else(|| parts.next()).ok_or_else(|| format!("--{} needs a value", option.name))?;
            read_value(option, &value)?
        };
    }
    if inputs.len() != command.inputs.len() {
        return Err(format!("{} needs {} inputs, not {}", command.name, command.inputs.len(), inputs.len()));
    }
    Ok((command.name, command.inputs.iter().copied().zip(inputs).chain(values).collect()))
}

fn show_help(command: &Command) {
    let inputs: String = command.inputs.iter().map(|name| format!(" <{name}>")).collect();
    println!("{}{inputs}: {}", command.name, command.about);
    for Opt { name, short, kind, about, other } in command.options {
        let kind = if *kind == "flag" { String::new() } else { format!(" <{kind}>") };
        let other = if other.is_empty() { String::new() } else { format!(" ({other})") };
        println!("  {:<34}{about}{other}", format!("-{short}, --{name}{kind}"));
    }
}

const LINES: &str = r#"add "Buy tea" --level high -d 2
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
move - 4"#;

fn main() {
    for command in &COMMANDS {
        show_help(command);
    }
    for line in LINES.lines() {
        match parse(line) {
            Ok((name, values)) => {
                let shown: Vec<String> = values.iter().map(|(key, value)| format!("{key}={value}")).collect();
                println!("{name}: {}", shown.join(", "));
            }
            Err(problem) => println!("error: {problem}"),
        }
    }
    let (mut good, mut letters) = (0, 0);
    for i in 0..8000 {
        for line in LINES.lines() {
            match parse(&format!("{line} {i}")) {
                Ok((_, values)) => {
                    good += 1;
                    letters += values.iter().map(|(_, value)| value.len()).sum::<usize>();
                }
                Err(problem) => letters += problem.len(),
            }
        }
    }
    println!("{good} good lines, {letters} letters");
}
