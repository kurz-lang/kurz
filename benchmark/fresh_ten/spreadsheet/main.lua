local ROWS = 200

local Parser = {}
Parser.__index = Parser

local Sheet = {}
Sheet.__index = Sheet

function Sheet:set(name, formula)
    if not self.cells[name] then
        self.names[#self.names + 1] = name
    end
    self.cells[name] = {formula = formula, state = "new", value = 0}
end

function Sheet:clear()
    for _, cell in pairs(self.cells) do
        cell.state = "new"
    end
end

function Sheet:get(name)
    local cell = self.cells[name]
    if cell.state == "new" then
        cell.state = "busy"
        local parser = setmetatable({sheet = self, text = cell.formula, pos = 1, bad = false}, Parser)
        cell.value = parser:sum()
        cell.state = parser.bad and "bad" or "done"
    elseif cell.state == "busy" then
        cell.state = "bad"
    end
    return cell
end

function Parser:peek()
    return self.text:sub(self.pos, self.pos)
end

function Parser:sum()
    local total = self:product()
    while self:peek() == "+" or self:peek() == "-" do
        local sign = self:peek()
        self.pos = self.pos + 1
        local value = self:product()
        if sign == "+" then
            total = total + value
        else
            total = total - value
        end
    end
    return total
end

function Parser:product()
    local total = self:atom()
    while self:peek() == "*" do
        self.pos = self.pos + 1
        total = total * self:atom()
    end
    return total
end

function Parser:atom()
    if self:peek() == "(" then
        self.pos = self.pos + 1
        local value = self:sum()
        self.pos = self.pos + 1
        return value
    end
    local word = self:word()
    if word:match("^%d") then
        return math.tointeger(word)
    end
    if self:peek() == "(" then
        self.pos = self.pos + 1
        return self:call(word)
    end
    return self:read(word)
end

function Parser:word()
    local word = self.text:match("^%w+", self.pos)
    self.pos = self.pos + #word
    return word
end

function Parser:read(name)
    local cell = self.sheet:get(name)
    if cell.state == "bad" then
        self.bad = true
    end
    return cell.value
end

function Parser:call(name)
    local first = self:word()
    self.pos = self.pos + 1
    local last = self:word()
    self.pos = self.pos + 1
    local values = {}
    for column = first:byte(1), last:byte(1) do
        for row = math.tointeger(first:sub(2)), math.tointeger(last:sub(2)) do
            values[#values + 1] = self:read(string.char(column) .. row)
        end
    end
    local result = values[1]
    for i = 2, #values do
        if name == "SUM" then
            result = result + values[i]
        elseif name == "MAX" then
            result = math.max(result, values[i])
        else
            result = math.min(result, values[i])
        end
    end
    return result
end

local function column_name(column)
    return string.char(65 + column)
end

local function make_formula(column, row)
    if column == 0 then
        return tostring(row * 37 % 101)
    end
    local before = column_name(column - 1)
    local kind = (column + row) % 4
    if kind == 0 and row > 1 then
        return before .. row .. "+" .. before .. (row - 1)
    elseif kind == 1 then
        local range = "(A" .. row .. ":" .. before .. row .. ")"
        return "MAX" .. range .. "-MIN" .. range .. "+" .. column
    elseif kind == 2 then
        return "SUM(A1:A" .. row .. ")-" .. before .. row
    end
    return "(" .. before .. row .. "+3)*2-A" .. row
end

local sheet = setmetatable({cells = {}, names = {}}, Sheet)
for column = 0, 25 do
    for row = 1, ROWS do
        sheet:set(column_name(column) .. row, make_formula(column, row))
    end
end
sheet:set("X9", "Y9+1")
sheet:set("Y9", "X9*2")
local checksum, total, errors = 0, 0, 0
for round = 0, 29 do
    sheet:set("A1", tostring(round * 10))
    sheet:clear()
    total = 0
    errors = 0
    for _, name in ipairs(sheet.names) do
        local cell = sheet:get(name)
        if cell.state == "bad" then
            errors = errors + 1
        else
            total = total + cell.value
        end
    end
    checksum = (checksum * 31 + math.abs(total)) % 1000007
end
print("last total " .. total)
print("errors " .. errors)
print("checksum " .. checksum)
for _, name in ipairs({"A1", "E7", "M100", "Z200", "X9", "Z9"}) do
    local cell = sheet:get(name)
    print(name .. " " .. (cell.state == "bad" and "CYCLE" or cell.value))
end
