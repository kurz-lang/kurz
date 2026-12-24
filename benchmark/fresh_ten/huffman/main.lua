local function make_text(length)
    local seed = 42
    local letters = {}
    for i = 1, length do
        seed = (seed * 3877 + 29573) % 139968
        local a = seed % 26
        seed = (seed * 3877 + 29573) % 139968
        local b = seed % 26
        letters[i] = string.char(97 + math.min(a, b))
    end
    return table.concat(letters)
end

local function take_smallest(nodes)
    local best = 1
    for i = 2, #nodes do
        local a, b = nodes[i], nodes[best]
        if a.count < b.count or (a.count == b.count and a.order < b.order) then
            best = i
        end
    end
    return table.remove(nodes, best)
end

local function build_tree(counts, letters)
    local nodes = {}
    for i, letter in ipairs(letters) do
        nodes[i] = {count = counts[letter], order = i, letter = letter}
    end
    local order = #nodes
    while #nodes > 1 do
        local left = take_smallest(nodes)
        local right = take_smallest(nodes)
        order = order + 1
        nodes[#nodes + 1] = {count = left.count + right.count, order = order, left = left, right = right}
    end
    return nodes[1]
end

local function fill_codes(node, code, codes)
    if node.letter then
        codes[node.letter] = code
    else
        fill_codes(node.left, code .. "0", codes)
        fill_codes(node.right, code .. "1", codes)
    end
end

local function decode(bits, root)
    local letters = {}
    local node = root
    for i = 1, #bits do
        if bits:byte(i) == 48 then
            node = node.left
        else
            node = node.right
        end
        if node.letter then
            letters[#letters + 1] = node.letter
            node = root
        end
    end
    return table.concat(letters)
end

local text = make_text(1000000)
local counts = {}
for letter in text:gmatch(".") do
    counts[letter] = (counts[letter] or 0) + 1
end
local letters = {}
for letter in pairs(counts) do
    letters[#letters + 1] = letter
end
table.sort(letters)
local root = build_tree(counts, letters)
local codes = {}
fill_codes(root, "", codes)
local parts = {}
for i = 1, #text do
    parts[i] = codes[text:sub(i, i)]
end
local bits = table.concat(parts)
for _, letter in ipairs(letters) do
    print(letter .. " " .. counts[letter] .. " " .. codes[letter])
end
print("bits " .. #bits)
print("same " .. (decode(bits, root) == text and "yes" or "no"))
