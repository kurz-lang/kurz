-- Compares two texts line by line and shows the changes like diff -u
local CONTEXT = 3
local max, min = math.max, math.min

-- result[i][j] is the length of the longest common part of old from i and new from j
local function common_lengths(old, new)
  local result = {}
  for i = #old + 1, 1, -1 do
    local row, below = {}, result[i + 1]
    for j = 1, #new + 1 do row[j] = 0 end
    if below then
      for j = #new, 1, -1 do
        if old[i] == new[j] then
          row[j] = below[j + 1] + 1
        else
          row[j] = below[j] >= row[j + 1] and below[j] or row[j + 1]
        end
      end
    end
    result[i] = row
  end
  return result
end

-- A list of { sign, line }. Lua keeps each text once, so comparing lines is as fast as comparing numbers.
local function compare(old, new)
  local lengths = common_lengths(old, new)
  local changes, i, j = {}, 1, 1
  while i <= #old or j <= #new do
    if i <= #old and j <= #new and old[i] == new[j] then
      changes[#changes + 1] = { sign = " ", line = old[i] }
      i, j = i + 1, j + 1
    elseif j > #new or i <= #old and lengths[i + 1][j] >= lengths[i][j + 1] then
      changes[#changes + 1] = { sign = "-", line = old[i] }
      i = i + 1
    else
      changes[#changes + 1] = { sign = "+", line = new[j] }
      j = j + 1
    end
  end
  return changes
end

local function count(changes, first, last, sign)
  local result = 0
  for i = first, last do
    if changes[i].sign == sign then result = result + 1 end
  end
  return result
end

-- Prints each group of changes with the lines around it
local function show(changes)
  local changed = {}
  for i, change in ipairs(changes) do
    if change.sign ~= " " then changed[#changed + 1] = i end
  end
  local groups, old_line, new_line, at, next = 0, 1, 1, 1, 1
  while next <= #changed do
    local start = max(changed[next] - CONTEXT, 1)
    while next < #changed and changed[next + 1] - changed[next] <= 2 * CONTEXT do next = next + 1 end
    local last = min(changed[next] + CONTEXT, #changes)
    next = next + 1
    old_line, new_line = old_line + start - at, new_line + start - at
    local size = last - start + 1
    local old_count, new_count = size - count(changes, start, last, "+"), size - count(changes, start, last, "-")
    print(("@@ -%d,%d +%d,%d @@"):format(old_line, old_count, new_line, new_count))
    for i = start, last do print(changes[i].sign .. changes[i].line) end
    old_line, new_line = old_line + old_count, new_line + new_count
    at = last + 1
    groups = groups + 1
  end
  return groups
end

local old, new = {}, {}
local lines = old
for line in io.lines(arg[1]) do
  if line == "=====" then lines = new else lines[#lines + 1] = line end
end
local changes = compare(old, new)
local groups = show(changes)
local added, removed = count(changes, 1, #changes, "+"), count(changes, 1, #changes, "-")
print(("%d groups, %d lines added, %d removed, %d the same"):format(groups, added, removed, #changes - added - removed))
