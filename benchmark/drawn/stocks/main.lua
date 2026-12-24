local NAMES = { "AMBR", "BOLT", "CRUX", "DUNE", "ECHO", "FLUX" }
local DAYS = 60000

local state = 17
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local function make_prices()
  local price, prices = 5000 + below(5000), {}
  for i = 1, DAYS do
    price = math.max(100, price + below(201) - 100)
    prices[i] = price
  end
  return prices
end

-- The average of the last days, for each day; 0 while there are too few
local function averages(prices, days)
  local result, total = {}, 0
  for i, price in ipairs(prices) do
    total = total + price
    if i > days then total = total - prices[i - days] end
    result[i] = i >= days and math.floor(total / days) or 0
  end
  return result
end

-- Buys when the short average goes above the long one, and sells when it falls below
local function trade(prices, short, long)
  local trades, bought = {}, nil
  for i = 2, #prices do
    if long[i - 1] ~= 0 then
      if not bought and short[i - 1] <= long[i - 1] and short[i] > long[i] then
        bought = i
      elseif bought and short[i] < long[i] then
        table.insert(trades, { bought = bought - 1, sold = i - 1, profit = prices[i] - prices[bought] })
        bought = nil
      end
    end
  end
  return trades
end

-- The largest fall from a high, in thousandths
local function largest_fall(prices)
  local high, fall = 0, 0
  for _, price in ipairs(prices) do
    high = math.max(high, price)
    fall = math.max(fall, math.floor((high - price) * 1000 / high))
  end
  return fall
end

local function money(cents)
  local size = math.abs(cents)
  return string.format("%s%d.%02d", cents < 0 and "-" or "", math.floor(size / 100), size % 100)
end

local function range(numbers)
  local low, high = numbers[1], numbers[1]
  for _, x in ipairs(numbers) do
    low, high = math.min(low, x), math.max(high, x)
  end
  return low, high
end

local function sparkline(prices, width)
  local step, points = math.floor(#prices / width), {}
  for i = 1, width do
    points[i] = 0
    for j = (i - 1) * step + 1, i * step do points[i] = math.max(points[i], prices[j]) end
  end
  local low, high = range(points)
  local marks = "_.-=*#"
  for i, point in ipairs(points) do
    local level = math.floor((point - low) * 5 / math.max(1, high - low)) + 1
    points[i] = marks:sub(level, level)
  end
  return table.concat(points)
end

local stocks = {}
for i, name in ipairs(NAMES) do stocks[i] = { name = name, prices = make_prices() } end
print(string.format("%-7s%9s%9s%9s%9s%8s%8s%6s%11s", "stock", "first", "last", "low", "high", "fall", "trades", "won", "profit"))
local top
for _, stock in ipairs(stocks) do
  local prices = stock.prices
  local trades = trade(prices, averages(prices, 20), averages(prices, 50))
  local won, profit = 0, 0
  for _, t in ipairs(trades) do
    if t.profit > 0 then won = won + 1 end
    profit = profit + t.profit
  end
  stock.trades, stock.profit = trades, profit
  if not top or profit > top.profit then top = stock end
  local fall = largest_fall(prices)
  local low, high = range(prices)
  print(string.format("%-7s%9s%9s%9s%9s%8s%8d%5d%%%11s", stock.name, money(prices[1]), money(prices[#prices]), money(low), money(high),
    string.format("%d.%d%%", math.floor(fall / 10), fall % 10), #trades, math.floor(won * 100 / #trades), money(profit)))
end
for _, stock in ipairs(stocks) do print(stock.name .. " " .. sparkline(stock.prices, 60)) end
local best = top.trades[1]
for _, t in ipairs(top.trades) do
  if t.profit > best.profit then best = t end
end
print(string.format("best: %s, with %s from day %d to %d", top.name, money(best.profit), best.bought, best.sold))
local index = {}
for day = 1, DAYS do
  local sum = 0
  for _, stock in ipairs(stocks) do sum = sum + stock.prices[day] end
  index[day] = math.floor(sum / #stocks)
end
print(string.format("index: %s to %s, largest fall %d%%", money(index[1]), money(index[DAYS]), math.floor(largest_fall(index) / 10)))
