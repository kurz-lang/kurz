-- A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
local function split(text, sign)
  local list = {}
  for part in (text .. sign):gmatch("(.-)%" .. sign) do list[#list + 1] = part end
  return list
end

-- A list of { kind, text }, where kind is text, value or tag
local function split_parts(source)
  local parts, pos = {}, 1
  while pos <= #source do
    local start = source:find("{[{%%]", pos) or #source + 1
    if start > pos then parts[#parts + 1] = { kind = "text", text = source:sub(pos, start - 1) } end
    if start > #source then break end
    local is_value = source:sub(start + 1, start + 1) == "{"
    local stop = source:find(is_value and "}}" or "%}", start, true)
    parts[#parts + 1] = { kind = is_value and "value" or "tag", text = source:sub(start + 2, stop - 1):match("^%s*(.-)%s*$") }
    pos = stop + 2
  end
  return parts
end

local Parser = {}
Parser.__index = Parser

-- The nodes up to an else, an end, or the end of the template
function Parser:block()
  local nodes = {}
  while self.pos <= #self.parts do
    local part = self.parts[self.pos]
    local text = part.text
    if part.kind == "tag" and (text == "else" or text == "end") then break end
    self.pos = self.pos + 1
    if part.kind == "text" then
      nodes[#nodes + 1] = part
    elseif part.kind == "value" then
      local filters = split(text, "|")
      local path = split(table.remove(filters, 1), ".")
      nodes[#nodes + 1] = { kind = "value", path = path, filters = filters }
    else
      local words = split(text, " ")
      local body, other = self:block(), {}
      if self.parts[self.pos].text == "else" then
        self.pos = self.pos + 1
        other = self:block()
      end
      self.pos = self.pos + 1
      if words[1] == "for" then
        nodes[#nodes + 1] = { kind = "for", name = words[2], path = split(words[4], "."), body = body }
      elseif words[1] == "if" then
        nodes[#nodes + 1] = { kind = "if", path = split(words[2], "."), body = body, other = other }
      else
        error("unknown tag " .. text)
      end
    end
  end
  return nodes
end

-- Each scope looks in the one around it for names that it does not have
local function look_up(path, scope)
  local value = scope[path[1]]
  for i = 2, #path do value = value and value[path[i]] end
  return value or ""
end

local filters = { upper = string.upper }
function filters.escape(text)
  return (text:gsub("[&<>]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" }))
end
function filters.money(cents)
  return ("%d.%02d"):format(math.floor(cents / 100), cents % 100)
end

local function render(nodes, scope, out)
  for _, node in ipairs(nodes) do
    if node.kind == "text" then
      out[#out + 1] = node.text
    elseif node.kind == "value" then
      local value = look_up(node.path, scope)
      for _, name in ipairs(node.filters) do value = filters[name](value) end
      out[#out + 1] = value
    elseif node.kind == "for" then
      for i, item in ipairs(look_up(node.path, scope)) do
        render(node.body, setmetatable({ [node.name] = item, index = tostring(i) }, { __index = scope }), out)
      end
    else
      local value = look_up(node.path, scope)
      local is_true = value ~= "" and value ~= "0" and #value > 0
      render(is_true and node.body or node.other, scope, out)
    end
  end
end

local function fill(template, data)
  local out = {}
  render(template, data, out)
  return table.concat(out)
end

local function new_random(state)
  return function(limit)
    state = state * 16807 % 2147483647
    return state % limit
  end
end

local NAMES = { "Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio" }
local TAGS = { "new", "sale", "eco", "gift" }

local function make_shop(below, sections, products)
  local shop = { title = "Shop " .. below(1000), owner = "Ana", sections = {} }
  for i = 1, sections do
    local section = { name = "Part <" .. i - 1 .. ">", products = {} }
    for k = 1, below(products) do
      local product = {
        name = NAMES[below(#NAMES) + 1],
        price = tostring(below(9000) + 100),
        stock = tostring(below(5)),
        tags = {},
      }
      for t = 1, below(3) do product.tags[t] = TAGS[below(#TAGS) + 1] end
      section.products[k] = product
    end
    shop.sections[i] = section
  end
  return shop
end

local file = assert(io.open(arg[1]))
local template = setmetatable({ parts = split_parts(file:read("*a")), pos = 1 }, Parser):block()
file:close()
print(fill(template, make_shop(new_random(7), 3, 4)))
local size, check = 0, 0
for seed = 1, 60 do
  local page = fill(template, make_shop(new_random(seed), 20, 30))
  size = size + #page
  for i = 1, #page do check = (check * 31 + page:byte(i)) % 1000000007 end
end
print("60 pages, " .. size .. " letters, check " .. check)
