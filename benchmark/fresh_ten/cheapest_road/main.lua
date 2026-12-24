local SIZE = 700
local CELLS = SIZE * SIZE

local function push(heap, item)
    local i = #heap + 1
    while i > 1 do
        local parent = i // 2
        if heap[parent] <= item then
            break
        end
        heap[i] = heap[parent]
        i = parent
    end
    heap[i] = item
end

local function pop(heap)
    local top = heap[1]
    local last = table.remove(heap)
    local size = #heap
    if size == 0 then
        return top
    end
    local i = 1
    while 2 * i <= size do
        local child = 2 * i
        if child < size and heap[child + 1] < heap[child] then
            child = child + 1
        end
        if heap[child] >= last then
            break
        end
        heap[i] = heap[child]
        i = child
    end
    heap[i] = last
    return top
end

local function make_costs()
    local seed = 42
    local costs = {}
    for cell = 0, CELLS - 1 do
        seed = (seed * 3877 + 29573) % 139968
        costs[cell] = 1 + seed % 9
    end
    return costs
end

local function neighbours(cell)
    local row, col = cell // SIZE, cell % SIZE
    local found = {}
    if row > 0 then found[#found + 1] = cell - SIZE end
    if row < SIZE - 1 then found[#found + 1] = cell + SIZE end
    if col > 0 then found[#found + 1] = cell - 1 end
    if col < SIZE - 1 then found[#found + 1] = cell + 1 end
    return found
end

local function find_road(costs)
    local distance, previous = {}, {}
    for cell = 0, CELLS - 1 do
        distance[cell] = -1
        previous[cell] = -1
    end
    distance[0] = costs[0]
    local heap = {costs[0] * CELLS}
    local settled = 0
    while #heap > 0 do
        local key = pop(heap)
        local dist, cell = key // CELLS, key % CELLS
        if dist <= distance[cell] then
            settled = settled + 1
            if cell == CELLS - 1 then
                break
            end
            for _, other in ipairs(neighbours(cell)) do
                local new = dist + costs[other]
                if distance[other] == -1 or new < distance[other] then
                    distance[other] = new
                    previous[other] = cell
                    push(heap, new * CELLS + other)
                end
            end
        end
    end
    return distance, previous, settled
end

local distance, previous, settled = find_road(make_costs())
local length, turns, last_move = 0, 0, 0
local cell = CELLS - 1
while cell ~= -1 do
    length = length + 1
    if previous[cell] ~= -1 then
        local move = cell - previous[cell]
        if last_move ~= 0 and move ~= last_move then
            turns = turns + 1
        end
        last_move = move
    end
    cell = previous[cell]
end
print("cost " .. distance[CELLS - 1])
print("cells " .. length)
print("turns " .. turns)
print("settled " .. settled)
