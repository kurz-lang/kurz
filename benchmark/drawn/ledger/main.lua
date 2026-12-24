local DAILY_LIMIT = 90000

local Bank = {}
Bank.__index = Bank

function Bank.new()
  return setmetatable({ accounts = {}, list = {} }, Bank)
end

function Bank:open(name, overdraft, balance)
  local account = { name = name, overdraft = overdraft, balance = balance, sent_today = 0, last_day = 0, moves = {} }
  self.accounts[name] = account
  table.insert(self.list, account)
end

function Bank:find(name)
  return self.accounts[name] or error("unknown account", 0)
end

function Bank:total()
  local total = 0
  for _, account in ipairs(self.list) do total = total + account.balance end
  return total
end

function Bank:transfer(day, source, target, amount)
  local a, b = self:find(source), self:find(target)
  if a == b then error("same account", 0) end
  if a.balance - amount < -a.overdraft then error("not enough money", 0) end
  if a.last_day ~= day then
    a.last_day, a.sent_today = day, 0
  end
  if a.sent_today + amount > DAILY_LIMIT then error("daily limit", 0) end
  a.sent_today = a.sent_today + amount
  a.balance = a.balance - amount
  b.balance = b.balance + amount
  table.insert(a.moves, { day = day, text = "to " .. target, amount = -amount, balance = a.balance })
  table.insert(b.moves, { day = day, text = "from " .. source, amount = amount, balance = b.balance })
end

local function money(cents)
  local size = math.abs(cents)
  return string.format("%s%d.%02d", cents < 0 and "-" or "", math.floor(size / 100), size % 100)
end

local function statement(account, count)
  print("Statement for " .. account.name)
  local moves = account.moves
  for i = math.max(1, #moves - count + 1), #moves do
    local move = moves[i]
    print(string.format("  day %-4d%-12s%10s%12s", move.day, move.text, money(move.amount), money(move.balance)))
  end
  local received, sent = 0, 0
  for _, move in ipairs(moves) do
    if move.amount > 0 then received = received + move.amount else sent = sent - move.amount end
  end
  print(string.format("  %d moves, received %s, sent %s", #moves, money(received), money(sent)))
end

local state = 7
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local bank = Bank.new()
for i = 0, 39 do bank:open("acc" .. i, below(5) * 10000, 50000 + below(100000)) end
local start = bank:total()
local refused, reasons, done = {}, {}, 0
for i = 0, 199999 do
  local source, target = "acc" .. below(41), "acc" .. below(40)
  local ok, problem = pcall(bank.transfer, bank, math.floor(i / 400) + 1, source, target, below(30000) + 1)
  if ok then
    done = done + 1
  else
    if not refused[problem] then
      refused[problem] = 0
      table.insert(reasons, problem)
    end
    refused[problem] = refused[problem] + 1
  end
end
print(done .. " transfers done")
table.sort(reasons)
for _, reason in ipairs(reasons) do print(string.format("%6d refused: %s", refused[reason], reason)) end
statement(bank:find("acc7"), 5)
statement(bank:find("acc12"), 3)
table.sort(bank.list, function(a, b)
  if a.balance ~= b.balance then return a.balance > b.balance end
  return a.name < b.name
end)
local richest = {}
for i = 1, 3 do richest[i] = bank.list[i].name .. " " .. money(bank.list[i].balance) end
print("richest: " .. table.concat(richest, ", "))
print("money is " .. (bank:total() == start and "all there" or "lost"))
