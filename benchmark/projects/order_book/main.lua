-- A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
local ORDERS, TRADERS, BIG = 60000, 40, 1000000
local floor, min, max = math.floor, math.min, math.max

local state = 42
local function below(limit)
  state = state * 16807 % 2147483647
  return state % limit
end

-- A heap of numbers with the smallest first
local function push(heap, value)
  local i = #heap + 1
  while i > 1 do
    local parent = floor(i / 2)
    if heap[parent] <= value then break end
    heap[i] = heap[parent]
    i = parent
  end
  heap[i] = value
end

local function pop(heap)
  local value = table.remove(heap)
  local size, i = #heap, 1
  if size == 0 then return end
  while true do
    local child = i * 2
    if child > size then break end
    if child < size and heap[child + 1] < heap[child] then child = child + 1 end
    if heap[child] >= value then break end
    heap[i] = heap[child]
    i = child
  end
  heap[i] = value
end

local orders, traders = {}, {}
local buys, sells = {}, {} -- heaps of price * BIG + number, where buys use the negative price
local trades, volume, last = 0, 0, 1000

local function new_candle(price)
  return { open = price, high = price, low = price, close = price, volume = 0 }
end
local candle = new_candle(last)

-- The best order that is still open, or nil
local function best(heap)
  while heap[1] do
    local order = orders[heap[1] % BIG]
    if order.left > 0 then return order end
    pop(heap)
  end
end

local function change(trader, shares, price)
  local account = traders[trader]
  account.cash = account.cash - shares * price
  account.shares = account.shares + shares
  account.trades = account.trades + 1
end

local function trade(order, other)
  local amount, price = min(order.left, other.left), other.price
  order.left = order.left - amount
  other.left = other.left - amount
  change(order.trader, order.is_buy and amount or -amount, price)
  change(other.trader, other.is_buy and amount or -amount, price)
  trades = trades + 1
  volume = volume + amount
  last = price
  candle.high = max(candle.high, price)
  candle.low = min(candle.low, price)
  candle.close = price
  candle.volume = candle.volume + amount
end

local function add_order(order)
  orders[#orders + 1] = order
  while order.left > 0 do
    local other = best(order.is_buy and sells or buys)
    if not other then break end
    if order.is_buy and order.price < other.price or not order.is_buy and order.price > other.price then break end
    trade(order, other)
  end
  if order.left > 0 then
    if order.is_buy then
      push(buys, (BIG - order.price) * BIG + #orders)
    else
      push(sells, order.price * BIG + #orders)
    end
  end
end

for i = 0, TRADERS - 1 do traders[i] = { cash = 0, shares = 0, trades = 0, number = i } end
local cancelled = 0
print("  open  high   low close  volume")
for i = 1, ORDERS do
  local kind = below(10)
  if kind == 0 and #orders > 0 then
    local order = orders[below(#orders) + 1]
    if order.left > 0 then
      order.left = 0
      cancelled = cancelled + 1
    end
  else
    local is_buy = below(2) == 0
    local price = last + below(41) - 20
    if kind == 1 then price = is_buy and BIG - 1 or 1 end -- at any price
    local order = { trader = below(TRADERS), is_buy = is_buy, price = max(price, 1), left = below(100) + 1 }
    add_order(order)
    if kind == 1 then order.left = 0 end
  end
  if i % 5000 == 0 then
    print(("%6d%6d%6d%6d%8d"):format(candle.open, candle.high, candle.low, candle.close, candle.volume))
    candle = new_candle(candle.close)
  end
end
print(("%d trades, %d shares, %d cancelled"):format(trades, volume, cancelled))
print(("best buy %d, best sell %d, last %d"):format(best(buys).price, best(sells).price, last))
local ranking, total = {}, 0
for i = 0, TRADERS - 1 do
  local trader = traders[i]
  trader.worth = trader.cash + trader.shares * last
  total = total + trader.worth
  ranking[i + 1] = trader
end
table.sort(ranking, function(a, b)
  if a.worth ~= b.worth then return a.worth > b.worth end
  return a.number < b.number
end)
for i = 1, 5 do
  local t = ranking[i]
  print(("trader %2d: %9d, %6d shares, %5d trades"):format(t.number, t.worth, t.shares, t.trades))
end
print("total " .. total)
