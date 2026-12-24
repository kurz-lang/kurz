local SETTINGS = [[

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
]]
local DATA = [[id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25]]

local function read_settings(text)
  local settings, section = {}, nil
  for line in text:gmatch("[^\n]+") do
    local title = line:match("^%[(.+)%]$")
    local name, value = line:match("^(%w+) *= *(.*)$")
    if title then
      section = {}
      settings[title] = section
    elseif name then
      section[name] = value
    end
  end
  return settings
end

local function read_columns(settings)
  local columns = {}
  for section, part in pairs(settings) do
    local name = section:match("^column (.+)$")
    if name then
      columns[name] = { name = name, type = part.type, required = part.required == "yes", low = tonumber(part.min), high = tonumber(part.max) }
    end
  end
  return columns
end

-- The values of a line; a value in quotes can hold commas, and "" for a quote
local function split_row(line)
  local values, pos = {}, 1
  while true do
    local value
    if line:sub(pos, pos) == '"' then
      local start = pos + 1
      pos = start
      repeat
        pos = line:find('"', pos, true) + 1
        local again = line:sub(pos, pos) == '"'
        if again then pos = pos + 1 end
      until not again
      value = line:sub(start, pos - 2):gsub('""', '"')
    else
      local comma = line:find(",", pos, true) or #line + 1
      value = line:sub(pos, comma - 1)
      pos = comma
    end
    table.insert(values, value)
    if pos > #line then return values end
    pos = pos + 1
  end
end

-- What is wrong with a value, or nil
local function problem_with(column, value)
  local name = column.name
  if value == "" then return column.required and name .. " is empty" or nil end
  if column.type == "text" then return nil end
  local number = tonumber(value)
  if column.type == "int" then
    if not number or number % 1 ~= 0 then return name .. " is not a whole number: " .. value end
  elseif not number then
    return name .. " is not a number: " .. value
  end
  if column.low and number < column.low then return string.format("%s is below %g: %s", name, column.low, value) end
  if column.high and number > column.high then return string.format("%s is above %g: %s", name, column.high, value) end
end

local function check(text, columns)
  local good, problems, names, number = {}, {}, nil, 0
  for line in text:gmatch("[^\n]+") do
    number = number + 1
    local row = split_row(line)
    if not names then
      names = row
    elseif #row ~= #names then
      table.insert(problems, string.format("line %d: %d values instead of %d", number, #row, #names))
    else
      local found, values = {}, {}
      for i, name in ipairs(names) do
        found[#found + 1] = problem_with(columns[name], row[i])
        values[name] = row[i]
      end
      if #found > 0 then
        table.insert(problems, string.format("line %d: %s", number, table.concat(found, "; ")))
      else
        table.insert(good, values)
      end
    end
  end
  return good, problems
end

local function report(rows, settings)
  print(settings.title)
  print(("-"):rep(#settings.title))
  local names, groups = {}, {}
  for _, row in ipairs(rows) do
    local name = row[settings.group]
    if not groups[name] then
      groups[name] = { count = 0, sum = 0 }
      table.insert(names, name)
    end
    groups[name].count = groups[name].count + 1
    groups[name].sum = groups[name].sum + tonumber(row[settings.sum])
  end
  table.sort(names)
  for _, name in ipairs(names) do print(string.format("%-8s%6d%14.2f", name, groups[name].count, groups[name].sum)) end
end

local state = 9
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local settings = read_settings(SETTINGS)
local columns = read_columns(settings)
local rows, problems = check(DATA, columns)
report(rows, settings.report)
for _, problem in ipairs(problems) do print(problem) end
local items = {}
for i, row in ipairs(rows) do items[i] = row.item end
print("items: " .. table.concat(items, " / "))

local CITIES = { "Oslo", "Lima", "Rome", "Bonn", "" }
local lines = { "id,city,item,total" }
for i = 1, 60000 do
  local city = CITIES[below(5) + 1]
  local thing = below(100)
  table.insert(lines, string.format('%d,%s,"Thing ""%d"", new",%d.25', i, city, thing, math.floor(below(60000) / 100)))
end
rows, problems = check(table.concat(lines, "\n"), columns)
report(rows, settings.report)
print(string.format("%d good rows, %d problems, the last one: %s", #rows, #problems, problems[#problems]))
