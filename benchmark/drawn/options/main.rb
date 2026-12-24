class Wrong < StandardError; end

Option = Struct.new(:name, :short, :kind, :about, :other)
Command = Struct.new(:name, :about, :inputs, :options)

COMMANDS = [
  Command.new("add", "Add a task", ["title"], [
    Option.new("level", "l", "low|normal|high", "How urgent it is", "normal"),
    Option.new("days", "d", "int", "Days until it is due", "7"),
    Option.new("quiet", "q", "flag", "Show nothing")
  ]),
  Command.new("list", "Show the tasks", [], [
    Option.new("find", "f", "text", "Only tasks with this text"),
    Option.new("all", "a", "flag", "Also those that are done"),
    Option.new("count", "c", "int", "At most this many", "20")
  ]),
  Command.new("move", "Move a task to another place", ["from", "to"], [])
]

# Splits a line at spaces, but not inside quotes
def split_line(line)
  parts, now, quoted, started = [], +"", false, false
  line.each_char do |c|
    if c == '"'
      quoted, started = !quoted, true
    elsif c == " " && !quoted
      parts << now if started
      now, started = +"", false
    else
      now << c
      started = true
    end
  end
  raise Wrong, "a quote is not closed" if quoted
  parts << now if started
  parts
end

def read_value(option, value)
  if option.kind == "int"
    raise Wrong, "--#{option.name} needs a number, not #{value}" unless value.match?(/\A\d+\z/)
    return value.to_i.to_s
  end
  choices = option.kind.split("|")
  if choices.size > 1 && !choices.include?(value)
    raise Wrong, "--#{option.name} must be #{choices.join(" or ")}, not #{value}"
  end
  value
end

def find_option(command, part)
  command.options.find { |option| ["--#{option.name}", "-#{option.short}"].include?(part) } or
    raise Wrong, "#{command.name} has no option #{part}"
end

def parse(line)
  parts = split_line(line)
  raise Wrong, "no command" if parts.empty?
  name = parts.shift
  command = COMMANDS.find { |x| x.name == name } or raise Wrong, "unknown command #{name}"
  values = command.options.to_h { |option| [option.name, option.kind == "flag" ? "no" : option.other.to_s] }
  inputs = []
  until parts.empty?
    part = parts.shift
    if !part.start_with?("-") || part == "-"
      inputs << part
      next
    end
    part, equals, value = part.partition("=")
    option = find_option(command, part)
    if option.kind == "flag"
      raise Wrong, "--#{option.name} takes no value" unless equals.empty?
      values[option.name] = "yes"
    else
      value = parts.shift if equals.empty?
      raise Wrong, "--#{option.name} needs a value" unless value
      values[option.name] = read_value(option, value)
    end
  end
  if inputs.size != command.inputs.size
    raise Wrong, "#{command.name} needs #{command.inputs.size} inputs, not #{inputs.size}"
  end
  [command.name, command.inputs.zip(inputs).to_h.merge(values)]
end

def show_help(command)
  puts "#{command.name}#{command.inputs.map { |name| " <#{name}>" }.join}: #{command.about}"
  command.options.each do |option|
    kind = option.kind == "flag" ? "" : " <#{option.kind}>"
    other = option.other ? " (#{option.other})" : ""
    puts format("  %-34s%s%s", "-#{option.short}, --#{option.name}#{kind}", option.about, other)
  end
end

COMMANDS.each { |command| show_help(command) }
LINES = 'add "Buy tea" --level high -d 2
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
move - 4'.lines(chomp: true)
LINES.each do |line|
  name, values = parse(line)
  puts "#{name}: #{values.map { |key, value| "#{key}=#{value}" }.join(", ")}"
rescue Wrong => problem
  puts "error: #{problem.message}"
end
good = letters = 0
8000.times do |i|
  LINES.each do |line|
    _, values = parse("#{line} #{i}")
    good += 1
    letters += values.values.sum(&:size)
  rescue Wrong => problem
    letters += problem.message.size
  end
end
puts "#{good} good lines, #{letters} letters"
