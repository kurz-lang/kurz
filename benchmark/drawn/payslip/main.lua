local BRACKETS = { { 100000, 0 }, { 300000, 10 }, { 700000, 20 }, { 1500000, 32 }, { math.huge, 45 } }
local PENSION = 5
local HOURS = 160

local function percent_of(amount, percent)
  return math.floor(amount * percent / 100)
end

local function tax_on(amount)
  local tax, below = 0, 0
  for _, bracket in ipairs(BRACKETS) do
    local limit, percent = bracket[1], bracket[2]
    if amount <= limit then return tax + percent_of(amount - below, percent) end
    tax = tax + percent_of(limit - below, percent)
    below = limit
  end
end

local function make_payslip(person)
  local base = math.min(person.hours, HOURS) * person.rate
  local overtime = math.floor(math.max(0, person.hours - HOURS) * person.rate * 3 / 2)
  local gross = base + overtime
  local pension = percent_of(gross, PENSION)
  local tax = tax_on(gross - pension)
  local benefit = math.min(person.children, 3) * 5000
  local net = gross - pension - tax + benefit
  return { employee = person, base = base, overtime = overtime, gross = gross, pension = pension, tax = tax, benefit = benefit, net = net }
end

local function money(cents)
  local whole = string.format("%d", math.floor(cents / 100)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
  return string.format("%s.%02d", whole, cents % 100)
end

local function show(slip)
  local person = slip.employee
  print(string.format("%s (%s), %d hours at %s", person.name, person.department, person.hours, money(person.rate)))
  local lines = { { "base pay", slip.base }, { "overtime", slip.overtime }, { "pension", -slip.pension }, { "tax", -slip.tax }, { "children", slip.benefit } }
  for _, line in ipairs(lines) do
    local label, amount = line[1], line[2]
    if amount ~= 0 then print(string.format("  %-12s%s%12s", label, amount < 0 and "-" or " ", money(math.abs(amount)))) end
  end
  print(string.format("  %-12s %12s", "to pay", money(slip.net)))
end

local state = 11
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local FIRST = { "Ana", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal" }
local DEPARTMENTS = { "sales", "design", "support", "code", "cooking" }
local slips = {}
for i = 1, 60000 do
  slips[i] = make_payslip({
    name = FIRST[below(8) + 1] .. " " .. i,
    department = DEPARTMENTS[below(5) + 1],
    rate = 1200 + below(9000),
    hours = 100 + below(100),
    children = below(5),
  })
end
for i = 1, 3 do show(slips[i]) end
local ROW = "%-12s%7s%18s%16s%14s"
print(string.format(ROW, "department", "people", "gross", "tax", "average net"))
local departments = {}
for _, slip in ipairs(slips) do
  local name = slip.employee.department
  local sums = departments[name] or { people = 0, gross = 0, tax = 0, net = 0 }
  departments[name] = sums
  sums.people = sums.people + 1
  for _, field in ipairs({ "gross", "tax", "net" }) do sums[field] = sums[field] + slip[field] end
end
table.sort(DEPARTMENTS)
for _, name in ipairs(DEPARTMENTS) do
  local sums = departments[name]
  print(string.format(ROW, name, sums.people, money(sums.gross), money(sums.tax), money(math.floor(sums.net / sums.people))))
end
table.sort(slips, function(a, b)
  if a.net ~= b.net then return a.net > b.net end
  return a.employee.name < b.employee.name
end)
local best = {}
for i = 1, 3 do best[i] = slips[i].employee.name .. " " .. money(slips[i].net) end
print("best paid: " .. table.concat(best, ", "))
