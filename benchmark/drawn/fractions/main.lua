local unpack = table.unpack or unpack

local function largest_divider(a, b)
  while b ~= 0 do a, b = b, a % b end
  return math.abs(a)
end

local Fraction = {}
Fraction.__index = Fraction

local function fraction(top, bottom)
  bottom = bottom or 1
  local by = largest_divider(top, bottom)
  if bottom < 0 then by = -by end
  return setmetatable({ top = top / by, bottom = bottom / by }, Fraction)
end

function Fraction.__add(a, b) return fraction(a.top * b.bottom + b.top * a.bottom, a.bottom * b.bottom) end
function Fraction.__sub(a, b) return fraction(a.top * b.bottom - b.top * a.bottom, a.bottom * b.bottom) end
function Fraction.__mul(a, b) return fraction(a.top * b.top, a.bottom * b.bottom) end
function Fraction.__div(a, b) return fraction(a.top * b.bottom, a.bottom * b.top) end
function Fraction.__unm(a) return fraction(-a.top, a.bottom) end
function Fraction.__tostring(a)
  return a.bottom == 1 and string.format("%d", a.top) or string.format("%d/%d", a.top, a.bottom)
end

local state = 21
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local function map(list, f)
  local result = {}
  for i, x in ipairs(list) do result[i] = f(x, i) end
  return result
end

-- Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
local function reduce(rows)
  local determinant = fraction(1)
  for i = 1, #rows do
    local pivot = i
    while rows[pivot] and rows[pivot][i].top == 0 do pivot = pivot + 1 end
    if pivot > #rows then return fraction(0) end
    if pivot ~= i then
      rows[i], rows[pivot] = rows[pivot], rows[i]
      determinant = -determinant
    end
    local first = rows[i][i]
    determinant = determinant * first
    rows[i] = map(rows[i], function(x) return x / first end)
    for r = 1, #rows do
      local times = rows[r][i]
      if r ~= i and times.top ~= 0 then
        rows[r] = map(rows[r], function(x, j) return x - times * rows[i][j] end)
      end
    end
  end
  return determinant
end

local function solve(matrix, right)
  local rows = map(matrix, function(row, i)
    local copy = map(row, function(x) return x end)
    table.insert(copy, right[i])
    return copy
  end)
  local determinant = reduce(rows)
  return determinant, map(rows, function(row) return row[#row] end)
end

local function inverse(matrix)
  local size = #matrix
  local rows = map(matrix, function(row, i)
    local copy = map(row, function(x) return x end)
    for j = 1, size do copy[size + j] = fraction(i == j and 1 or 0) end
    return copy
  end)
  local determinant = reduce(rows)
  return determinant, map(rows, function(row) return { unpack(row, size + 1) } end)
end

local function multiply(a, b)
  return map(a, function(row)
    return map(b[1], function(_, j)
      local sum = fraction(0)
      for i, x in ipairs(row) do sum = sum + x * b[i][j] end
      return sum
    end)
  end)
end

local function show(matrix)
  local width = 0
  for _, row in ipairs(matrix) do
    for _, x in ipairs(row) do width = math.max(width, #tostring(x)) end
  end
  for _, row in ipairs(matrix) do
    print("  " .. table.concat(map(row, function(x) return (" "):rep(width - #tostring(x)) .. tostring(x) end), " "))
  end
end

local function fractions(numbers)
  return map(numbers, function(x) return fraction(x) end)
end

local function numbers(text)
  local rows = {}
  for line in text:gmatch("[^/]+") do
    local row = {}
    for x in line:gmatch("%S+") do table.insert(row, tonumber(x)) end
    table.insert(rows, fractions(row))
  end
  return rows
end

local determinant, answer = solve(numbers("2 1 -1/-3 -1 2/-2 1 2"), fractions({ 8, -11, -3 }))
print("determinant " .. tostring(determinant) .. ", answer " .. table.concat(map(answer, tostring), " "))
local matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2")
local scale, other = inverse(matrix)
print("determinant " .. tostring(scale) .. ", inverse:")
show(other)
print("times the matrix:")
show(multiply(matrix, other))
print("determinant " .. tostring((solve(numbers("1 2/2 4"), fractions({ 1, 2 })))))

local total, singular, largest = fraction(0), 0, 0
for _ = 1, 3000 do
  local made, right = {}, {}
  for i = 1, 4 do
    made[i] = {}
    for j = 1, 4 do made[i][j] = fraction(below(9) - 4) end
  end
  for i = 1, 4 do right[i] = fraction(below(9)) end
  determinant, answer = solve(made, right)
  if determinant.top == 0 then
    singular = singular + 1
  else
    for _, x in ipairs(answer) do largest = math.max(largest, x.bottom) end
    total = total + (determinant.top < 0 and -determinant or determinant)
  end
end
print(string.format("%d without an answer, largest denominator %d, determinants together %s", singular, largest, tostring(total)))
