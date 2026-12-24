local WORDS = [[cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx]]

-- The words that differ in one letter, for each word
local function neighbours(words)
  local groups, near = {}, {}
  for _, word in ipairs(words) do
    near[word] = {}
    for i = 1, #word do
      local key = word:sub(1, i - 1) .. "_" .. word:sub(i + 1)
      groups[key] = groups[key] or {}
      table.insert(groups[key], word)
    end
  end
  for _, group in pairs(groups) do
    for _, a in ipairs(group) do
      for _, b in ipairs(group) do
        if a ~= b then table.insert(near[a], b) end
      end
    end
  end
  for _, others in pairs(near) do table.sort(others) end
  return near
end

-- Every word that can be reached, with the word before it, and the words in order
local function explore(near, start)
  local before, queue = { [start] = "" }, { start }
  for _, word in ipairs(queue) do
    for _, other in ipairs(near[word]) do
      if not before[other] then
        before[other] = word
        table.insert(queue, other)
      end
    end
  end
  return before, queue
end

local function ladder(before, word)
  local path = {}
  while word ~= "" do
    table.insert(path, 1, word)
    word = before[word]
  end
  return path
end

local function show(near, start, finish)
  local before = explore(near, start)
  if before[finish] then
    local path = ladder(before, finish)
    print(string.format("%s to %s in %d: %s", start, finish, #path - 1, table.concat(path, " ")))
  else
    print(start .. " to " .. finish .. ": no way")
  end
end

local state = 3
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local words = {}
for word in WORDS:gmatch("%a+") do table.insert(words, word) end
local near = neighbours(words)
for _, pair in ipairs({ { "cold", "warm" }, { "lead", "gold" }, { "wise", "fool" }, { "zebu", "onyx" } }) do
  show(near, pair[1], pair[2])
end
local seen, sizes = {}, {}
for _, word in ipairs(words) do
  if not seen[word] then
    local _, group = explore(near, word)
    for _, other in ipairs(group) do seen[other] = true end
    table.insert(sizes, #group)
  end
end
table.sort(sizes, function(a, b) return a > b end)
print("groups: " .. table.concat(sizes, " "))

local letters = "aeiolnrst"
local made, known = {}, {}
for _ = 1, 6000 do
  local word = ""
  for _ = 1, 5 do
    local i = below(9) + 1
    word = word .. letters:sub(i, i)
  end
  if not known[word] then
    known[word] = true
    table.insert(made, word)
  end
end
near = neighbours(made)
local links = 0
for _, others in pairs(near) do links = links + #others end
print(string.format("%d made words, %d pairs", #made, links / 2))
local longest = {}
for i = 1, 40 do
  local before, queue = explore(near, made[i])
  local path = ladder(before, queue[#queue])
  if #path > #longest then longest = path end
end
print("longest: " .. table.concat(longest, " "))
