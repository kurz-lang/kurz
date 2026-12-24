local SOURCE = [==[fn add(a: int, b: int): int = a + b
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
let end = )]==]

local function set(...)
  local result = {}
  for _, x in ipairs({ ... }) do result[x] = true end
  return result
end

local LEVELS = { set("or"), set("and"), set("==", "<", ">", "<=", ">="), set("+", "-"), set("*", "/") }
local TYPES = set("int", "bool", "text")

local function mistake(...)
  error(string.format(...), 0)
end

local function split_tokens(line)
  local tokens, pos = {}, 1
  while true do
    pos = line:find("%S", pos)
    if not pos then break end
    local token = line:match("^[%w_]+", pos) or line:match('^"[^"]*"', pos) or line:match("^[=<>]=", pos) or line:sub(pos, pos)
    table.insert(tokens, token)
    pos = pos + #token
  end
  table.insert(tokens, "")
  return tokens
end

local Parser = {}
Parser.__index = Parser

function Parser.new(line)
  return setmetatable({ tokens = split_tokens(line), pos = 1 }, Parser)
end

function Parser:next()
  return self.tokens[self.pos]
end

function Parser:take()
  self.pos = self.pos + 1
  return self.tokens[self.pos - 1]
end

function Parser:expect(wanted)
  local found = self:take()
  if found ~= wanted then mistake("expected %s, found %s", wanted, found == "" and "the end" or found) end
end

function Parser:type()
  local name = self:take()
  if name == "[" then
    local inner = self:type()
    self:expect("]")
    return "[" .. inner .. "]"
  end
  if not TYPES[name] then mistake("unknown type %s", name) end
  return name
end

function Parser:expression()
  if self:next() ~= "if" then return self:binary(1) end
  self:take()
  local test = self:expression()
  self:expect("then")
  local yes = self:expression()
  self:expect("else")
  return { kind = "if", test = test, yes = yes, no = self:expression() }
end

function Parser:binary(level)
  if level > #LEVELS then return self:after(self:value()) end
  local left = self:binary(level + 1)
  while LEVELS[level][self:next()] do
    local sign = self:take()
    left = { kind = "binary", sign = sign, left = left, right = self:binary(level + 1) }
  end
  return left
end

function Parser:many(finish)
  local parts = {}
  while self:next() ~= finish do
    if #parts > 0 then self:expect(",") end
    table.insert(parts, self:expression())
  end
  self:take()
  return parts
end

function Parser:after(value)
  while self:next() == "[" do
    self:take()
    value = { kind = "index", value = value, at = self:expression() }
    self:expect("]")
  end
  return value
end

function Parser:value()
  local token = self:take()
  if token:find("^%d") then return { kind = "known", type = "int" } end
  if token:find('^"') then return { kind = "known", type = "text" } end
  if token == "true" or token == "false" then return { kind = "known", type = "bool" } end
  if token == "not" then return { kind = "not", inner = self:after(self:value()) } end
  if token == "[" then return { kind = "list", items = self:many("]") } end
  if token == "(" then
    local inner = self:expression()
    self:expect(")")
    return inner
  end
  if not token:find("^%l[%w_]*$") then mistake("expected a value, found %s", token == "" and "the end" or token) end
  if self:next() ~= "(" then return { kind = "name", name = token } end
  self:take()
  return { kind = "call", name = token, inputs = self:many(")") }
end

local Checker = {}
Checker.__index = Checker

function Checker.new()
  return setmetatable({ names = {}, functions = {} }, Checker)
end

function Checker:want(node, wanted, place, names)
  local found = self:type_of(node, names)
  if found ~= wanted then mistake("%s must be %s, not %s", place, wanted, found) end
end

function Checker:type_of(node, names)
  local kind = node.kind
  if kind == "known" then
    return node.type
  elseif kind == "name" then
    return names[node.name] or mistake("unknown name %s", node.name)
  elseif kind == "not" then
    self:want(node.inner, "bool", "what follows not", names)
    return "bool"
  elseif kind == "list" then
    if #node.items == 0 then mistake("an empty list has no type") end
    local type = self:type_of(node.items[1], names)
    for i = 2, #node.items do self:want(node.items[i], type, "every item", names) end
    return "[" .. type .. "]"
  elseif kind == "index" then
    local type = self:type_of(node.value, names)
    if type:sub(1, 1) ~= "[" then mistake("%s has no items", type) end
    self:want(node.at, "int", "a position", names)
    return type:sub(2, -2)
  elseif kind == "if" then
    self:want(node.test, "bool", "the test", names)
    local type = self:type_of(node.yes, names)
    self:want(node.no, type, "the else part", names)
    return type
  elseif kind == "call" then
    local name, inputs = node.name, node.inputs
    local called = self.functions[name] or mistake("unknown function %s", name)
    if #inputs ~= #called.inputs then mistake("%s needs %d inputs, not %d", name, #called.inputs, #inputs) end
    for i, input in ipairs(inputs) do
      self:want(input, called.inputs[i], string.format("input %d of %s", i, name), names)
    end
    return called.result
  end
  local sign, type = node.sign, self:type_of(node.left, names)
  if sign == "and" or sign == "or" then
    if type ~= "bool" then mistake("%s needs bool, not %s", sign, type) end
  elseif sign ~= "==" and type ~= "int" and not (sign == "+" and type == "text") then
    mistake("%s does not work with %s", sign, type)
  end
  self:want(node.right, type, "the right side of " .. sign, names)
  return (LEVELS[4][sign] or LEVELS[5][sign]) and type or "bool"
end

function Checker:line(source)
  local parser = Parser.new(source)
  local is_let = parser:take() == "let"
  local name = parser:take()
  if is_let then
    parser:expect("=")
    self.names[name] = self:type_of(parser:expression(), self.names)
    return name .. ": " .. self.names[name]
  end
  parser:expect("(")
  local inputs, known = {}, {}
  for other, type in pairs(self.names) do known[other] = type end
  while parser:next() ~= ")" do
    if #inputs > 0 then parser:expect(",") end
    local input = parser:take()
    parser:expect(":")
    known[input] = parser:type()
    table.insert(inputs, known[input])
  end
  parser:take()
  parser:expect(":")
  local result = parser:type()
  parser:expect("=")
  self.functions[name] = { inputs = inputs, result = result }
  self:want(parser:expression(), result, "the result of " .. name, known)
  return string.format("%s: (%s) to %s", name, table.concat(inputs, ", "), result)
end

local source = {}
for line in SOURCE:gmatch("[^\n]+") do table.insert(source, line) end
local checker = Checker.new()
for i, line in ipairs(source) do
  local ok, result = pcall(checker.line, checker, line)
  print(ok and result or string.format("line %d: %s", i, result))
end
local lines, mistakes = 0, 0
for _ = 1, 1500 do
  checker = Checker.new()
  for _, line in ipairs(source) do
    lines = lines + 1
    if not pcall(checker.line, checker, line) then mistakes = mistakes + 1 end
  end
end
print(string.format("%d lines, %d mistakes", lines, mistakes))
