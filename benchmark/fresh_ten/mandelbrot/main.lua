local WIDTH, HEIGHT, LIMIT = 600, 400, 200

local function escape_time(cx, cy)
    local x, y = 0.0, 0.0
    for i = 0, LIMIT - 1 do
        local x2 = x * x
        local y2 = y * y
        if x2 + y2 > 4.0 then
            return i
        end
        y = 2.0 * x * y + cy
        x = x2 - y2 + cx
    end
    return LIMIT
end

local inside = 0
local total = 0
for row = 0, HEIGHT - 1 do
    for col = 0, WIDTH - 1 do
        local n = escape_time(col * 3.0 / WIDTH - 2.0, row * 2.0 / HEIGHT - 1.0)
        total = total + n
        if n == LIMIT then
            inside = inside + 1
        end
    end
end
print("inside " .. inside .. ", total " .. total)
