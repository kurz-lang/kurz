-- A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
-- Numbers, booleans and built-in functions are those of Lua; the others are tables with a kind
local EMPTY = { kind = "list" }

local symbols = {}
local function symbol(name)
  symbols[name] = symbols[name] or { kind = "symbol", name = name }
  return symbols[name]
end

local function pair(first, rest)
  return { kind = "list", first = first, rest = rest }
end

local function items(list)
  local result = {}
  while list ~= EMPTY do
    result[#result + 1] = list.first
    list = list.rest
  end
  return result
end

local function make_list(...)
  local result = EMPTY
  for i = select("#", ...), 1, -1 do result = pair((select(i, ...)), result) end
  return result
end

local tokens, pos = {}, 1

local function parse()
  local token = tokens[pos]
  pos = pos + 1
  if token == "(" then
    local values = {}
    while tokens[pos] ~= ")" do values[#values + 1] = parse() end
    pos = pos + 1
    return make_list((table.unpack or unpack)(values))
  end
  if token == "true" or token == "false" then return token == "true" end
  return tonumber(token) or symbol(token)
end

-- A scope is a table that looks in the one around it for names that it does not have
local top = {
  ["+"] = function(a, b) return a + b end,
  ["-"] = function(a, b) return a - b end,
  ["*"] = function(a, b) return a * b end,
  ["/"] = function(a, b) return math.floor(a / b) end,
  mod = function(a, b) return a % b end,
  ["<"] = function(a, b) return a < b end,
  ["="] = function(a, b) return a == b end,
  ["not"] = function(a) return not a end,
  cons = pair,
  first = function(a) return a.first end,
  rest = function(a) return a.rest end,
  ["empty?"] = function(a) return a == EMPTY end,
  list = make_list,
}

local function evaluate(code, scope)
  while true do -- a call in the last place goes round again instead of deeper
    if type(code) ~= "table" or code == EMPTY then return code end
    if code.kind == "symbol" then
      local value = scope[code.name]
      if value == nil then error(code.name .. " is not defined") end
      return value
    end
    local name, rest = code.first.name, code.rest
    if name == "quote" then
      return rest.first
    elseif name == "if" then
      local choices = rest.rest
      if not evaluate(rest.first, scope) then choices = choices.rest end
      code = choices.first
    elseif name == "define" then
      scope[rest.first.name] = evaluate(rest.rest.first, scope)
      return EMPTY
    elseif name == "lambda" then
      return { kind = "function", names = items(rest.first), body = rest.rest.first, scope = { __index = scope } }
    else
      local called = evaluate(code.first, scope)
      local inputs = {}
      while rest ~= EMPTY do
        inputs[#inputs + 1] = evaluate(rest.first, scope)
        rest = rest.rest
      end
      if type(called) == "function" then return called((table.unpack or unpack)(inputs)) end
      scope = setmetatable({}, called.scope)
      for i, input in ipairs(called.names) do scope[input.name] = inputs[i] end
      code = called.body
    end
  end
end

local function show(value)
  if type(value) ~= "table" then return tostring(value) end
  if value.kind == "symbol" then return value.name end
  local parts = items(value)
  for i, part in ipairs(parts) do parts[i] = show(part) end
  return "(" .. table.concat(parts, " ") .. ")"
end

local file = assert(io.open(arg[1]))
for token in file:read("*a"):gsub("[()]", " %0 "):gmatch("%S+") do tokens[#tokens + 1] = token end
file:close()
while pos <= #tokens do
  local code = parse()
  local result = evaluate(code, top)
  if not (type(code) == "table" and code.first == symbol("define")) then print(show(result)) end
end
