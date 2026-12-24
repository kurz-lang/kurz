-- Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
local BASE = 10000
local floor = math.floor

local function trim(parts)
  while #parts > 1 and parts[#parts] == 0 do parts[#parts] = nil end
  return parts
end

local function add(a, b)
  if #a < #b then a, b = b, a end
  local result, carry = {}, 0
  for i = 1, #a do
    carry = carry + a[i] + (b[i] or 0)
    result[i] = carry % BASE
    carry = floor(carry / BASE)
  end
  if carry > 0 then result[#a + 1] = carry end
  return result
end

-- a - b, where a is not smaller than b
local function subtract(a, b)
  local result, borrow = {}, 0
  for i = 1, #a do
    local part = a[i] - borrow - (b[i] or 0)
    borrow = part < 0 and 1 or 0
    result[i] = part + BASE * borrow
  end
  return trim(result)
end

local function multiply(a, b)
  local result = {}
  for i = 1, #a + #b do result[i] = 0 end
  for i = 1, #a do
    local x, carry = a[i], 0
    for j = 1, #b do
      carry = carry + result[i + j - 1] + x * b[j]
      result[i + j - 1] = carry % BASE
      carry = floor(carry / BASE)
    end
    result[i + #b] = carry
  end
  return trim(result)
end

local function divide(a, small)
  local result, rest = {}, 0
  for i = 1, #a do result[i] = 0 end
  for i = #a, 1, -1 do
    rest = rest * BASE + a[i]
    result[i] = floor(rest / small)
    rest = rest % small
  end
  return trim(result)
end

local function is_zero(a)
  return #a == 1 and a[1] == 0
end

local function power(a, times)
  local result = { 1 }
  while times > 0 do
    if times % 2 == 1 then result = multiply(result, a) end
    a = multiply(a, a)
    times = floor(times / 2)
  end
  return result
end

local function text(a)
  local parts = { tostring(a[#a]) }
  for i = #a - 1, 1, -1 do parts[#parts + 1] = ("%04d"):format(a[i]) end
  return table.concat(parts)
end

local function factorial(n)
  local result = { 1 }
  for i = 2, n do result = multiply(result, { i }) end
  return result
end

local function fibonacci(n)
  local a, b = { 0 }, { 1 }
  for _ = 1, n do a, b = b, add(a, b) end
  return a
end

-- The arctangent of 1/x, times one
local function arctangent(x, one)
  local term = divide(one, x)
  local total, n, is_minus = term, 1, false
  while not is_zero(term) do
    term = divide(term, x * x)
    n = n + 2
    is_minus = not is_minus
    total = (is_minus and subtract or add)(total, divide(term, n))
  end
  return total
end

local function pi(digits)
  local one = power({ 10 }, digits + 8)
  return text(subtract(multiply(arctangent(5, one), { 16 }), multiply(arctangent(239, one), { 4 }))):sub(1, digits + 1)
end

local function show(name, number)
  local sum = 0
  for digit in number:gmatch("%d") do sum = sum + tonumber(digit) end
  print(("%s: %d digits, sum %d, %s...%s"):format(name, #number, sum, number:sub(1, 20), number:sub(-20)))
end

show("900!", text(factorial(900)))
show("fibonacci 6000", text(fibonacci(6000)))
show("7^3000", text(power({ 7 }, 3000)))
show("pi", pi(1000))
local digits = pi(300)
for i = 2, 301, 50 do
  local parts = {}
  for k = 0, 40, 10 do parts[#parts + 1] = digits:sub(i + k, i + k + 9) end
  print(table.concat(parts, " "))
end
local left = multiply(factorial(60), power({ 3 }, 100))
local right = add(subtract(left, fibonacci(300)), fibonacci(300))
print((text(left) == text(right) and "same " or "different ") .. text(divide(left, 9999)))
