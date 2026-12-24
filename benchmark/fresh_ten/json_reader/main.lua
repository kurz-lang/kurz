local seed = 42
local function random(limit)
    seed = (seed * 3877 + 29573) % 139968
    return seed * limit // 139968
end

local function make_json(count)
    local records = {}
    for i = 0, count - 1 do
        local name = i % 10 == 0 and 'the \\"' .. i .. '\\"' or "user" .. i
        local score = random(1000) - 500
        local tags = {}
        for j = 1, random(4) do
            tags[j] = '"t' .. random(50) .. '"'
        end
        local active = random(2) == 1
        local boss = "null"
        if i % 3 ~= 0 then
            boss = string.format('{"id": %d, "since": %d}', random(i), 1990 + random(30))
        end
        records[#records + 1] = string.format('{"id": %d, "name": "%s", "score": %d, "tags": [%s], "active": %s, "boss": %s}',
            i, name, score, table.concat(tags, ", "), active, boss)
    end
    return "[" .. table.concat(records, ", ") .. "]"
end

local null = {kind = "null"}

local Parser = {}
Parser.__index = Parser

function Parser:peek()
    return self.text:sub(self.pos, self.pos)
end

function Parser:skip_spaces()
    while self:peek() == " " do
        self.pos = self.pos + 1
    end
end

function Parser:value()
    self:skip_spaces()
    local letter = self:peek()
    if letter == "[" then
        return self:list()
    elseif letter == "{" then
        return self:object()
    elseif letter == '"' then
        return self:string()
    elseif letter == "t" then
        self.pos = self.pos + 4
        return true
    elseif letter == "f" then
        self.pos = self.pos + 5
        return false
    elseif letter == "n" then
        self.pos = self.pos + 4
        return null
    end
    return self:number()
end

function Parser:list()
    local items = {}
    self.pos = self.pos + 1
    self:skip_spaces()
    while self:peek() ~= "]" do
        items[#items + 1] = self:value()
        self:skip_spaces()
        if self:peek() == "," then
            self.pos = self.pos + 1
        end
    end
    self.pos = self.pos + 1
    return {kind = "list", items = items}
end

function Parser:object()
    local keys, items = {}, {}
    self.pos = self.pos + 1
    self:skip_spaces()
    while self:peek() ~= "}" do
        self:skip_spaces()
        keys[#keys + 1] = self:string()
        self:skip_spaces()
        self.pos = self.pos + 1
        items[#items + 1] = self:value()
        self:skip_spaces()
        if self:peek() == "," then
            self.pos = self.pos + 1
        end
    end
    self.pos = self.pos + 1
    return {kind = "object", keys = keys, items = items}
end

function Parser:string()
    local letters = {}
    self.pos = self.pos + 1
    while self:peek() ~= '"' do
        if self:peek() == "\\" then
            self.pos = self.pos + 1
        end
        letters[#letters + 1] = self:peek()
        self.pos = self.pos + 1
    end
    self.pos = self.pos + 1
    return table.concat(letters)
end

function Parser:number()
    local digits = self.text:match("^-?%d+", self.pos)
    self.pos = self.pos + #digits
    return math.tointeger(digits)
end

local stats = {values = 0, total = 0, letters = 0, depth = 0}
local function add_stats(value, depth)
    stats.values = stats.values + 1
    stats.depth = math.max(stats.depth, depth)
    if type(value) == "string" then
        stats.letters = stats.letters + #value
    elseif type(value) == "number" then
        stats.total = stats.total + value
    elseif type(value) == "table" and value ~= null then
        for _, item in ipairs(value.items) do
            add_stats(item, depth + 1)
        end
    end
end

local function quote(text)
    return '"' .. text:gsub('"', '\\"') .. '"'
end

local function to_json(value)
    if type(value) == "string" then
        return quote(value)
    elseif value == null then
        return "null"
    elseif type(value) ~= "table" then
        return tostring(value)
    end
    local parts = {}
    for i, item in ipairs(value.items) do
        parts[i] = to_json(item)
        if value.kind == "object" then
            parts[i] = quote(value.keys[i]) .. ": " .. parts[i]
        end
    end
    local inner = table.concat(parts, ", ")
    if value.kind == "list" then
        return "[" .. inner .. "]"
    end
    return "{" .. inner .. "}"
end

local text = make_json(30000)
local data = setmetatable({text = text, pos = 1}, Parser):value()
add_stats(data, 1)
print("size " .. #text)
print("values " .. stats.values)
print("depth " .. stats.depth)
print("total " .. stats.total)
print("letters " .. stats.letters)
print(to_json(data.items[11]))
print("same " .. (to_json(data) == text and "yes" or "no"))
