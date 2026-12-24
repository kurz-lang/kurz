# A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
# Symbols are those of Ruby, the empty list is nil
Pair = Struct.new(:first, :rest)
Function = Struct.new(:names, :body, :scope)

class Scope
  attr_reader :values

  def initialize(values, outer = nil)
    @values, @outer = values, outer
  end

  def get(name)
    @values.fetch(name) { @outer ? @outer.get(name) : raise("#{name} is not defined") }
  end
end

def items(list)
  result = []
  while list
    result << list.first
    list = list.rest
  end
  result
end

def make_list(values) = values.reverse.reduce(nil) { |rest, value| Pair.new(value, rest) }

class Parser
  def initialize(source)
    @tokens = source.scan(/[()]|[^\s()]+/)
  end

  def more? = !@tokens.empty?

  def value
    case token = @tokens.shift
    when "("
      values = []
      values << value while @tokens.first != ")"
      @tokens.shift
      make_list(values)
    when "true" then true
    when "false" then false
    when /\A\d+\z/ then token.to_i
    else token.to_sym
    end
  end
end

BUILT_IN = {
  "+": ->(a, b) { a + b },
  "-": ->(a, b) { a - b },
  "*": ->(a, b) { a * b },
  "/": ->(a, b) { a / b },
  mod: ->(a, b) { a % b },
  "<": ->(a, b) { a < b },
  "=": ->(a, b) { a == b },
  not: ->(a) { !a },
  cons: ->(a, b) { Pair.new(a, b) },
  first: ->(a) { a.first },
  rest: ->(a) { a.rest },
  "empty?": ->(a) { a.nil? },
  list: ->(*values) { make_list(values) }
}

def evaluate(code, scope)
  loop do # a call in the last place goes round again instead of deeper
    return scope.get(code) if code.is_a?(Symbol)
    return code unless code.is_a?(Pair)
    rest = code.rest
    case code.first
    when :quote then return rest.first
    when :if
      code = evaluate(rest.first, scope) ? rest.rest.first : rest.rest.rest.first
      next
    when :define
      scope.values[rest.first] = evaluate(rest.rest.first, scope)
      return nil
    when :lambda then return Function.new(items(rest.first), rest.rest.first, scope)
    end
    called = evaluate(code.first, scope)
    inputs = items(rest).map { |x| evaluate(x, scope) }
    return called.call(*inputs) unless called.is_a?(Function)
    scope = Scope.new(called.names.zip(inputs).to_h, called.scope)
    code = called.body
  end
end

def show(value) = value.nil? || value.is_a?(Pair) ? "(#{items(value).map { |x| show(x) }.join(" ")})" : value.to_s

parser = Parser.new(File.read(ARGV[0]))
top = Scope.new(BUILT_IN.dup)
while parser.more?
  code = parser.value
  result = evaluate(code, top)
  puts show(result) unless code.is_a?(Pair) && code.first == :define
end
