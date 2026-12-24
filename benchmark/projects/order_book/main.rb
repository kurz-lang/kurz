# A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
ORDERS = 60000
TRADERS = 40
BIG = 1000000

class SmallRandom
  def initialize(seed) = @state = seed

  def below(limit)
    @state = @state * 16807 % 2147483647
    @state % limit
  end
end

# Numbers with the smallest first
class Heap
  def initialize = @items = []
  def first = @items[0]

  def push(value)
    i = @items.size
    while i > 0
      parent = (i - 1) / 2
      break if @items[parent] <= value
      @items[i] = @items[parent]
      i = parent
    end
    @items[i] = value
  end

  def pop
    value, i = @items.pop, 0
    return if @items.empty?
    while (child = i * 2 + 1) < @items.size
      child += 1 if child + 1 < @items.size && @items[child + 1] < @items[child]
      break if @items[child] >= value
      @items[i] = @items[child]
      i = child
    end
    @items[i] = value
  end
end

Order = Struct.new(:trader, :is_buy, :price, :left)
Trader = Struct.new(:cash, :shares, :trades)
Candle = Struct.new(:open, :high, :low, :close, :volume)

class Exchange
  attr_reader :orders, :buys, :sells, :traders, :trades, :volume, :last
  attr_accessor :candle

  def initialize
    @orders = []
    @buys, @sells = Heap.new, Heap.new # price * BIG + number, where buys use the negative price
    @traders = Array.new(TRADERS) { Trader.new(0, 0, 0) }
    @trades = @volume = 0
    @last = 1000
    @candle = Candle.new(1000, 1000, 1000, 1000, 0)
  end

  # The best order that is still open, or nil
  def best(heap)
    while (key = heap.first)
      order = @orders[key % BIG]
      return order if order.left > 0
      heap.pop
    end
  end

  def add(order)
    number = @orders.size
    @orders << order
    others = order.is_buy ? @sells : @buys
    while order.left > 0 && (other = best(others))
      break if order.is_buy ? order.price < other.price : order.price > other.price
      trade(order, other)
    end
    return if order.left == 0
    if order.is_buy
      @buys.push((BIG - order.price) * BIG + number)
    else
      @sells.push(order.price * BIG + number)
    end
  end

  def trade(order, other)
    amount, price = [order.left, other.left].min, other.price
    [order, other].each do |side|
      side.left -= amount
      account, shares = @traders[side.trader], side.is_buy ? amount : -amount
      account.cash -= shares * price
      account.shares += shares
      account.trades += 1
    end
    @trades += 1
    @volume += amount
    @last = price
    @candle.high = [@candle.high, price].max
    @candle.low = [@candle.low, price].min
    @candle.close = price
    @candle.volume += amount
  end
end

random = SmallRandom.new(42)
exchange = Exchange.new
cancelled = 0
puts "  open  high   low close  volume"
(1..ORDERS).each do |i|
  kind = random.below(10)
  if kind == 0 && !exchange.orders.empty?
    order = exchange.orders[random.below(exchange.orders.size)]
    if order.left > 0
      order.left = 0
      cancelled += 1
    end
  else
    is_buy = random.below(2) == 0
    price = exchange.last + random.below(41) - 20
    price = is_buy ? BIG - 1 : 1 if kind == 1 # at any price
    order = Order.new(random.below(TRADERS), is_buy, [price, 1].max, random.below(100) + 1)
    exchange.add(order)
    order.left = 0 if kind == 1
  end
  if i % 5000 == 0
    puts format("%6d%6d%6d%6d%8d", *exchange.candle)
    exchange.candle = Candle.new(*[exchange.candle.close] * 4, 0)
  end
end
puts "#{exchange.trades} trades, #{exchange.volume} shares, #{cancelled} cancelled"
buy, sell = exchange.best(exchange.buys), exchange.best(exchange.sells)
puts "best buy #{buy.price}, best sell #{sell.price}, last #{exchange.last}"
worth = exchange.traders.map { |t| t.cash + t.shares * exchange.last }
worth.each_with_index.sort_by { |value, i| [-value, i] }.first(5).each do |value, i|
  trader = exchange.traders[i]
  puts format("trader %2d: %9d, %6d shares, %5d trades", i, value, trader.shares, trader.trades)
end
puts "total #{worth.sum}"
