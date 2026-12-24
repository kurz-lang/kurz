local COMMANDS = {
  { name = "add", about = "Add a task", inputs = { "title" }, options = {
    { name = "level", short = "l", kind = "low|normal|high", about = "How urgent it is", other = "normal" },
    { name = "days", short = "d", kind = "int", about = "Days until it is due", other = "7" },
    { name = "quiet", short = "q", kind = "flag", about = "Show nothing" },
  } },
  { name = "list", about = "Show the tasks", inputs = {}, options = {
    { name = "find", short = "f", kind = "text", about = "Only tasks with this text" },
    { name = "all", short = "a", kind = "flag", about = "Also those that are done" },
    { name = "count", short = "c", kind = "int", about = "At most this many", other = "20" },
  } },
  { name = "move", about = "Move a task to another place", inputs = { "from", "to" }, options = {} },
}

local function wrong(...)
  error(string.format(...), 0)
end

-- Splits a line at spaces, but not inside quotes
local function split_line(line)
  local parts, now, quoted, started = {}, "", false, false
  for c in line:gmatch(".") do
    if c == '"' then
      quoted, started = not quoted, true
    elseif c == " " and not quoted then
      if started then table.insert(parts, now) end
      now, started = "", false
    else
      now = now .. c
      started = true
    end
  end
  if quoted then wrong("a quote is not closed") end
  if started then table.insert(parts, now) end
  return parts
end

local function read_value(option, value)
  if option.kind == "int" then
    if not value:match("^%d+$") then wrong("--%s needs a number, not %s", option.name, value) end
    return string.format("%d", tonumber(value))
  end
  if option.kind:find("|", 1, true) then
    for choice in option.kind:gmatch("[^|]+") do
      if value == choice then return value end
    end
    wrong("--%s must be %s, not %s", option.name, option.kind:gsub("|", " or "), value)
  end
  return value
end

local function find_option(command, part)
  for _, option in ipairs(command.options) do
    if part == "--" .. option.name or part == "-" .. option.short then return option end
  end
  wrong("%s has no option %s", command.name, part)
end

local function find_command(name)
  for _, command in ipairs(COMMANDS) do
    if command.name == name then return command end
  end
  wrong("unknown command %s", name)
end

-- The name of the command, and a list of names and values
local function parse(line)
  local parts = split_line(line)
  if #parts == 0 then wrong("no command") end
  local command = find_command(parts[1])
  local values, inputs, i = {}, {}, 2
  for _, option in ipairs(command.options) do values[option.name] = option.kind == "flag" and "no" or option.other or "" end
  while i <= #parts do
    local part = parts[i]
    i = i + 1
    if part:sub(1, 1) ~= "-" or part == "-" then
      table.insert(inputs, part)
    else
      local name, value = part:match("^([^=]*)=(.*)$")
      local option = find_option(command, name or part)
      if option.kind == "flag" then
        if value then wrong("--%s takes no value", option.name) end
        values[option.name] = "yes"
      else
        if not value then
          value = parts[i] or wrong("--%s needs a value", option.name)
          i = i + 1
        end
        values[option.name] = read_value(option, value)
      end
    end
  end
  if #inputs ~= #command.inputs then wrong("%s needs %d inputs, not %d", command.name, #command.inputs, #inputs) end
  local all = {}
  for n, name in ipairs(command.inputs) do table.insert(all, { name = name, value = inputs[n] }) end
  for _, option in ipairs(command.options) do table.insert(all, { name = option.name, value = values[option.name] }) end
  return command.name, all
end

local function show_help(command)
  local inputs = ""
  for _, name in ipairs(command.inputs) do inputs = inputs .. " <" .. name .. ">" end
  print(command.name .. inputs .. ": " .. command.about)
  for _, option in ipairs(command.options) do
    local kind = option.kind == "flag" and "" or " <" .. option.kind .. ">"
    local other = option.other and " (" .. option.other .. ")" or ""
    print(string.format("  %-34s%s%s", "-" .. option.short .. ", --" .. option.name .. kind, option.about, other))
  end
end

for _, command in ipairs(COMMANDS) do show_help(command) end
local LINES = [[add "Buy tea" --level high -d 2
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
move - 4]]
for line in LINES:gmatch("[^\n]+") do
  local ok, name, values = pcall(parse, line)
  if ok then
    local shown = {}
    for i, x in ipairs(values) do shown[i] = x.name .. "=" .. x.value end
    print(name .. ": " .. table.concat(shown, ", "))
  else
    print("error: " .. name)
  end
end
local good, letters = 0, 0
for i = 0, 7999 do
  for line in LINES:gmatch("[^\n]+") do
    local ok, name, values = pcall(parse, line .. " " .. i)
    if ok then
      good = good + 1
      for _, x in ipairs(values) do letters = letters + #x.value end
    else
      letters = letters + #name
    end
  end
end
print(string.format("%d good lines, %d letters", good, letters))
