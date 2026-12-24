local SYLLABLES = {}
for syllable in ("ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze"):gmatch("%a+") do
    SYLLABLES[#SYLLABLES + 1] = syllable
end

local function new_node()
    return {children = {}, count = 0}
end

local seed = 42
local function random(limit)
    seed = (seed * 3877 + 29573) % 139968
    return seed * limit // 139968
end

local function make_word()
    local word = ""
    for _ = 1, 2 + random(3) do
        word = word .. SYLLABLES[random(20) + 1]
    end
    return word
end

local function insert(root, word)
    local node = root
    for letter in word:gmatch(".") do
        if not node.children[letter] then
            node.children[letter] = new_node()
        end
        node = node.children[letter]
    end
    node.count = node.count + 1
end

local function collect(node, word, found)
    if node.count > 0 then
        found[#found + 1] = {word = word, count = node.count}
    end
    for letter, child in pairs(node.children) do
        collect(child, word .. letter, found)
    end
end

local function complete(root, prefix)
    local node = root
    for letter in prefix:gmatch(".") do
        node = node.children[letter]
        if not node then
            return {}
        end
    end
    local found = {}
    collect(node, prefix, found)
    table.sort(found, function(a, b)
        if a.count ~= b.count then
            return a.count > b.count
        end
        return a.word < b.word
    end)
    return found
end

local root = new_node()
for _ = 1, 100000 do
    insert(root, make_word())
end
local matches, best_total = 0, 0
for i = 1, 3000 do
    local prefix = make_word():sub(1, 4)
    local found = complete(root, prefix)
    matches = matches + #found
    local best = {}
    for j = 1, math.min(3, #found) do
        best_total = best_total + found[j].count
        best[j] = found[j].word .. " " .. found[j].count
    end
    if i <= 5 then
        print(prefix .. ": " .. table.concat(best, ", "))
    end
end
print("matches " .. matches)
print("best " .. best_total)
