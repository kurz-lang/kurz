NAMES = %w[AMBR BOLT CRUX DUNE ECHO FLUX]
DAYS = 60_000

Trade = Struct.new(:bought, :sold, :profit)

class Dice
  def initialize(state)
    @state = state
  end

  def below(limit)
    @state = @state * 48271 % 2147483647
    @state % limit
  end
end

def make_prices(dice)
  price = 5000 + dice.below(5000)
  Array.new(DAYS) { price = [100, price + dice.below(201) - 100].max }
end

# The average of the last days, for each day; 0 while there are too few
def averages(prices, days)
  total = 0
  prices.each_with_index.map do |price, i|
    total += price
    total -= prices[i - days] if i >= days
    i >= days - 1 ? total / days : 0
  end
end

# Buys when the short average goes above the long one, and sells when it falls below
def trade(prices, short, long)
  trades = []
  bought = nil
  (1...prices.size).each do |i|
    next if long[i - 1] == 0
    if !bought && short[i - 1] <= long[i - 1] && short[i] > long[i]
      bought = i
    elsif bought && short[i] < long[i]
      trades << Trade.new(bought, i, prices[i] - prices[bought])
      bought = nil
    end
  end
  trades
end

# The largest fall from a high, in thousandths
def largest_fall(prices)
  high = fall = 0
  prices.each do |price|
    high = price if price > high
    fall = [fall, (high - price) * 1000 / high].max
  end
  fall
end

def money(cents) = format("%s%d.%02d", cents < 0 ? "-" : "", *cents.abs.divmod(100))

def sparkline(prices, width)
  points = prices.each_slice(prices.size / width).map(&:max)
  low, high = points.minmax
  points.map { |point| "_.-=*#"[(point - low) * 5 / [1, high - low].max] }.join
end

dice = Dice.new(17)
stocks = NAMES.to_h { |name| [name, make_prices(dice)] }
puts format("%-7s%9s%9s%9s%9s%8s%8s%6s%11s", "stock", "first", "last", "low", "high", "fall", "trades", "won", "profit")
results = stocks.map do |name, prices|
  trades = trade(prices, averages(prices, 20), averages(prices, 50))
  won = trades.count { |trade| trade.profit > 0 } * 100 / trades.size
  profit = trades.sum(&:profit)
  prices_shown = [prices.first, prices.last, prices.min, prices.max].map { |price| money(price) }
  fall = format("%d.%d%%", *largest_fall(prices).divmod(10))
  puts format("%-7s%9s%9s%9s%9s%8s%8d%5d%%%11s", name, *prices_shown, fall, trades.size, won, money(profit))
  [profit, name, trades]
end
stocks.each { |name, prices| puts "#{name} #{sparkline(prices, 60)}" }
_, name, trades = results.max_by(&:first)
best = trades.max_by(&:profit)
puts "best: #{name}, with #{money(best.profit)} from day #{best.bought} to #{best.sold}"
index = stocks.values.transpose.map { |prices| prices.sum / prices.size }
puts "index: #{money(index.first)} to #{money(index.last)}, largest fall #{largest_fall(index) / 10}%"
