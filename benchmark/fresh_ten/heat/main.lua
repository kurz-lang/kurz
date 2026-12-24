local SIZE, STEPS = 200, 500

local function step(plate, new)
    for r = 2, SIZE - 1 do
        for c = 2, SIZE - 1 do
            new[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4
        end
    end
end

local function make_plate()
    local plate = {}
    for r = 1, SIZE do
        plate[r] = {}
        for c = 1, SIZE do
            plate[r][c] = r == 1 and 100.0 or 0.0
        end
    end
    return plate
end

local plate, new = make_plate(), make_plate()
for _ = 1, STEPS do
    step(plate, new)
    plate, new = new, plate
end
local total = 0
for _, row in ipairs(plate) do
    local row_total = 0
    for _, value in ipairs(row) do
        row_total = row_total + value
    end
    total = total + row_total
end
print(string.format("total %.3f", total))
for _, r in ipairs({1, 10, 50, 100}) do
    print(string.format("row %d: %.4f", r, plate[r + 1][SIZE // 2 + 1]))
end
