-- Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
local LIMIT = 2
local min = math.min

local Trie = {}
Trie.__index = Trie

function Trie.new()
  local self = setmetatable({ next = {}, used = {} }, Trie)
  self:add_node()
  return self
end

-- next has 26 places for each node, where 0 is no node; used is how often the word that ends here is used
function Trie:add_node()
  local next, size = self.next, #self.next
  for i = 1, 26 do next[size + i] = 0 end
  self.used[#self.used + 1] = 0
end

function Trie:add(word, used)
  local node = 0
  for i = 1, #word do
    local place = node * 26 + word:byte(i) - 96
    if self.next[place] == 0 then
      self.next[place] = #self.used
      self:add_node()
    end
    node = self.next[place]
  end
  self.used[node + 1] = used
end

function Trie:has(word)
  local node = 0
  for i = 1, #word do
    node = self.next[node * 26 + word:byte(i) - 96]
    if node == 0 then return false end
  end
  return self.used[node + 1] > 0
end

-- row has the distances between the text of this node and each start of the word
function Trie:visit(node, text, word, row, found)
  local used, size = self.used[node + 1], #word
  if used > 0 and row[size + 1] <= LIMIT then
    found[#found + 1] = { distance = row[size + 1], used = used, word = text }
  end
  for letter = 1, 26 do
    local child = self.next[node * 26 + letter]
    if child ~= 0 then
      local last = row[1] + 1
      local below, nearest = { last }, last
      for i = 1, size do
        last = min(row[i + 1] + 1, last + 1, row[i] + (word[i] == letter and 0 or 1))
        below[i + 1] = last
        if last < nearest then nearest = last end
      end
      if nearest <= LIMIT then self:visit(child, text .. string.char(letter + 96), word, below, found) end
    end
  end
end

function Trie:suggest(word)
  local letters, row, found, best = { word:byte(1, -1) }, { 0 }, {}, {}
  for i = 1, #letters do letters[i], row[i + 1] = letters[i] - 96, i end
  self:visit(0, "", letters, row, found)
  table.sort(found, function(a, b)
    if a.distance ~= b.distance then return a.distance < b.distance end
    if a.used ~= b.used then return a.used > b.used end
    return a.word < b.word
  end)
  for i = 1, min(3, #found) do best[i] = found[i].word end
  return best
end

local trie = Trie.new()
local wrong, words = {}, {}
local total, all_wrong, number = 0, 0, nil
for line in io.lines(arg[1]) do
  if line == "=====" then
    number = 0
  elseif not number then
    local word, used = line:match("(%S+) (%d+)")
    trie:add(word, tonumber(used))
  else
    number = number + 1
    for word in line:gmatch("%S+") do
      total = total + 1
      if not trie:has(word) then
        all_wrong = all_wrong + 1
        if not wrong[word] then
          wrong[word] = 0
          words[#words + 1] = word
          local best = trie:suggest(word)
          print(("line %d: %s -> %s"):format(number, word, #best > 0 and table.concat(best, ", ") or "no idea"))
        end
        wrong[word] = wrong[word] + 1
      end
    end
  end
end
print(("%d words, %d wrong, %d different, %d nodes"):format(total, all_wrong, #words, #trie.used))
table.sort(words, function(a, b)
  if wrong[a] ~= wrong[b] then return wrong[a] > wrong[b] end
  return a < b
end)
for i = 1, 5 do print("  " .. words[i] .. " " .. wrong[words[i]]) end
