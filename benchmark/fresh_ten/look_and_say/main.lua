local function next_term(term)
    local parts = {}
    local i = 1
    while i <= #term do
        local digit = term:byte(i)
        local j = i
        while term:byte(j) == digit do
            j = j + 1
        end
        parts[#parts + 1] = (j - i) .. string.char(digit)
        i = j
    end
    return table.concat(parts)
end

local term = "1"
for _ = 1, 49 do
    term = next_term(term)
end
print("length " .. #term)
for _, digit in ipairs({"1", "2", "3"}) do
    local _, count = term:gsub(digit, "")
    print(digit .. " " .. count)
end
