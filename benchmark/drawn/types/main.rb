class Mistake < StandardError; end

SOURCE = 'fn add(a: int, b: int): int = a + b
fn is_big(n: int): bool = n > 100
fn pick(yes: bool, a: text, b: text): text = if yes then a else b
let total = add(3, 4 * 5) - 1
let name = pick(is_big(total), "big", "small")
let bad = total + name
let worse = add(1)
let list = [1, 2, total]
let first = list[0] + 1
let mixed = [1, "two"]
let odd = if total then 1 else 2
let both = if is_big(3) and not (total == 4) then list else [5]
let label = "n" + "m"
fn twice(n: int): text = n * 2
let lost = missing + 1
let same = [is_big(1)] == [true]
let deep = [[1], [2, 3]][1][0] * 2
let end = )'.lines(chomp: true)
LEVELS = [%w[or], %w[and], %w[== < > <= >=], %w[+ -], %w[* /]]

class Parser
  def initialize(line)
    @tokens = line.scan(/\d+|\w+|"[^"]*"|[=<>]=|\S/) << ""
    @pos = 0
  end

  def next = @tokens[@pos]

  def take
    @pos += 1
    @tokens[@pos - 1]
  end

  def expect(wanted)
    found = take
    raise Mistake, "expected #{wanted}, found #{found.empty? ? "the end" : found}" if found != wanted
  end

  def type
    name = take
    if name == "["
      inner = type
      expect("]")
      return "[#{inner}]"
    end
    raise Mistake, "unknown type #{name}" unless %w[int bool text].include?(name)
    name
  end

  def expression
    return binary(0) if self.next != "if"
    take
    test = expression
    expect("then")
    yes = expression
    expect("else")
    [:if, test, yes, expression]
  end

  def binary(level)
    return after(value) if level == LEVELS.size
    left = binary(level + 1)
    left = [:binary, take, left, binary(level + 1)] while LEVELS[level].include?(self.next)
    left
  end

  def many(finish)
    parts = []
    while self.next != finish
      expect(",") if parts.any?
      parts << expression
    end
    take
    parts
  end

  def after(value)
    while self.next == "["
      take
      value = [:index, value, expression]
      expect("]")
    end
    value
  end

  def value
    token = take
    case token
    when /^\d/ then [:known, "int"]
    when /^"/ then [:known, "text"]
    when "true", "false" then [:known, "bool"]
    when "not" then [:not, after(value)]
    when "[" then [:list, many("]")]
    when "("
      inner = expression
      expect(")")
      inner
    when /^[a-z]\w*$/
      return [:name, token] if self.next != "("
      take
      [:call, token, many(")")]
    else raise Mistake, "expected a value, found #{token.empty? ? "the end" : token}"
    end
  end
end

class Checker
  def initialize
    @names = {}
    @functions = {}
  end

  def want(node, wanted, place, names)
    found = type_of(node, names)
    raise Mistake, "#{place} must be #{wanted}, not #{found}" if found != wanted
  end

  def type_of(node, names)
    case node
    in [:known, type]
      type
    in [:name, name]
      names[name] or raise Mistake, "unknown name #{name}"
    in [:not, inner]
      want(inner, "bool", "what follows not", names)
      "bool"
    in [:list, items]
      raise Mistake, "an empty list has no type" if items.empty?
      type = type_of(items[0], names)
      items.drop(1).each { |item| want(item, type, "every item", names) }
      "[#{type}]"
    in [:index, value, at]
      type = type_of(value, names)
      raise Mistake, "#{type} has no items" if type[0] != "["
      want(at, "int", "a position", names)
      type[1..-2]
    in [:if, test, yes, no]
      want(test, "bool", "the test", names)
      type = type_of(yes, names)
      want(no, type, "the else part", names)
      type
    in [:call, name, inputs]
      wanted, result = @functions[name] || raise(Mistake, "unknown function #{name}")
      raise Mistake, "#{name} needs #{wanted.size} inputs, not #{inputs.size}" if inputs.size != wanted.size
      inputs.zip(wanted).each_with_index { |(input, type), i| want(input, type, "input #{i + 1} of #{name}", names) }
      result
    in [:binary, sign, left, right]
      type = type_of(left, names)
      if %w[and or].include?(sign)
        raise Mistake, "#{sign} needs bool, not #{type}" if type != "bool"
      elsif sign != "==" && type != "int" && !(sign == "+" && type == "text")
        raise Mistake, "#{sign} does not work with #{type}"
      end
      want(right, type, "the right side of #{sign}", names)
      "+-*/".include?(sign) ? type : "bool"
    end
  end

  def line(source)
    parser = Parser.new(source)
    is_let = parser.take == "let"
    name = parser.take
    if is_let
      parser.expect("=")
      @names[name] = type_of(parser.expression, @names)
      return "#{name}: #{@names[name]}"
    end
    parser.expect("(")
    inputs = {}
    while parser.next != ")"
      parser.expect(",") if inputs.any?
      input = parser.take
      parser.expect(":")
      inputs[input] = parser.type
    end
    parser.take
    parser.expect(":")
    result = parser.type
    parser.expect("=")
    @functions[name] = [inputs.values, result]
    want(parser.expression, result, "the result of #{name}", @names.merge(inputs))
    "#{name}: (#{inputs.values.join(", ")}) to #{result}"
  end
end

checker = Checker.new
SOURCE.each_with_index do |line, i|
  puts checker.line(line)
rescue Mistake => problem
  puts "line #{i + 1}: #{problem.message}"
end
lines = mistakes = 0
1500.times do
  checker = Checker.new
  SOURCE.each do |line|
    lines += 1
    checker.line(line)
  rescue Mistake
    mistakes += 1
  end
end
puts "#{lines} lines, #{mistakes} mistakes"
