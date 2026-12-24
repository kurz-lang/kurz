-- Solves sudokus: always tries the empty cell with the fewest possible digits
local floor = math.floor

local function empty_table()
  local result = {}
  for i = 0, 8 do result[i] = {} end
  return result
end

local Sudoku = {}
Sudoku.__index = Sudoku

function Sudoku.new(text)
  local self = setmetatable({ cells = {}, rows = empty_table(), columns = empty_table(), boxes = empty_table(), tries = 0 }, Sudoku)
  for cell = 0, 80 do
    local digit = tonumber(text:sub(cell + 1, cell + 1))
    self.cells[cell] = 0
    if digit > 0 then self:put(cell, digit, true) end
  end
  return self
end

local function place(cell)
  local row, column = floor(cell / 9), cell % 9
  return row, column, floor(row / 3) * 3 + floor(column / 3)
end

function Sudoku:put(cell, digit, is_there)
  local row, column, box = place(cell)
  self.cells[cell] = is_there and digit or 0
  self.rows[row][digit], self.columns[column][digit], self.boxes[box][digit] = is_there, is_there, is_there
end

function Sudoku:possible(cell)
  local row, column, box = place(cell)
  local in_row, in_column, in_box = self.rows[row], self.columns[column], self.boxes[box]
  local digits = {}
  for d = 1, 9 do
    if not (in_row[d] or in_column[d] or in_box[d]) then digits[#digits + 1] = d end
  end
  return digits
end

-- How many solutions there are, but at most 2
function Sudoku:solve()
  local best_cell, best
  for cell = 0, 80 do
    if self.cells[cell] == 0 then
      local digits = self:possible(cell)
      if not best or #digits < #best then
        best_cell, best = cell, digits
        if #digits < 2 then break end
      end
    end
  end
  if not best then
    self.solution = self.cells[0] .. table.concat(self.cells)
    return 1
  end
  local found = 0
  for _, digit in ipairs(best) do
    self.tries = self.tries + 1
    self:put(best_cell, digit, true)
    found = found + self:solve()
    self:put(best_cell, digit, false)
    if found > 1 then break end
  end
  return found
end

local total, number = 0, 0
for line in io.lines(arg[1]) do
  number = number + 1
  local sudoku = Sudoku.new(line)
  local found = sudoku:solve()
  total = total + sudoku.tries
  if number == 1 then
    for row = 0, 8 do
      if row == 3 or row == 6 then print("------+-------+------") end
      local digits = sudoku.solution:sub(row * 9 + 1, row * 9 + 9)
      print((digits:gsub("(.)(.)(.)", "%1 %2 %3 | "):sub(1, -4)))
    end
  end
  print(("%2d %s %s, %d tries"):format(number, sudoku.solution, found == 1 and "one solution" or "more solutions", sudoku.tries))
end
print(total .. " tries")
