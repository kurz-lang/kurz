// A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
const ORDERS = 60000;
const TRADERS = 40;
const BIG = 1000000;

let state = 42;
function below(limit) {
  state = (state * 16807) % 2147483647;
  return state % limit;
}

// Numbers with the smallest first
class Heap {
  items = [];

  push(value) {
    let i = this.items.length;
    while (i > 0) {
      const parent = (i - 1) >> 1;
      if (this.items[parent] <= value) break;
      this.items[i] = this.items[parent];
      i = parent;
    }
    this.items[i] = value;
  }

  pop() {
    const { items } = this;
    const value = items.pop();
    if (items.length === 0) return;
    let i = 0;
    for (;;) {
      let child = i * 2 + 1;
      if (child >= items.length) break;
      if (child + 1 < items.length && items[child + 1] < items[child]) child++;
      if (items[child] >= value) break;
      items[i] = items[child];
      i = child;
    }
    items[i] = value;
  }
}

const newCandle = (price) => ({ open: price, high: price, low: price, close: price, volume: 0 });

class Exchange {
  orders = [];
  buys = new Heap(); // price * BIG + number, where buys use the negative price
  sells = new Heap();
  traders = Array.from({ length: TRADERS }, () => ({ cash: 0, shares: 0, trades: 0 }));
  trades = 0;
  volume = 0;
  last = 1000;
  candle = newCandle(1000);

  // The best order that is still open, or undefined
  best(heap) {
    while (heap.items.length > 0) {
      const order = this.orders[heap.items[0] % BIG];
      if (order.left > 0) return order;
      heap.pop();
    }
  }

  add(order) {
    const number = this.orders.length;
    this.orders.push(order);
    while (order.left > 0) {
      const other = this.best(order.isBuy ? this.sells : this.buys);
      if (!other || (order.isBuy ? order.price < other.price : order.price > other.price)) break;
      this.trade(order, other);
    }
    if (order.left > 0) {
      if (order.isBuy) this.buys.push((BIG - order.price) * BIG + number);
      else this.sells.push(order.price * BIG + number);
    }
  }

  trade(order, other) {
    const amount = Math.min(order.left, other.left);
    const { price } = other;
    for (const { trader, isBuy } of [order, other]) {
      const account = this.traders[trader];
      const shares = isBuy ? amount : -amount;
      account.cash -= shares * price;
      account.shares += shares;
      account.trades++;
    }
    order.left -= amount;
    other.left -= amount;
    this.trades++;
    this.volume += amount;
    this.last = price;
    const { candle } = this;
    candle.high = Math.max(candle.high, price);
    candle.low = Math.min(candle.low, price);
    candle.close = price;
    candle.volume += amount;
  }
}

const row = (values, widths) => values.map((x, i) => String(x).padStart(widths[i])).join("");
const exchange = new Exchange();
let cancelled = 0;
console.log("  open  high   low close  volume");
for (let i = 1; i <= ORDERS; i++) {
  const kind = below(10);
  if (kind === 0 && exchange.orders.length > 0) {
    const order = exchange.orders[below(exchange.orders.length)];
    if (order.left > 0) {
      order.left = 0;
      cancelled++;
    }
  } else {
    const isBuy = below(2) === 0;
    let price = exchange.last + below(41) - 20;
    if (kind === 1) price = isBuy ? BIG - 1 : 1; // at any price
    const order = { trader: below(TRADERS), isBuy, price: Math.max(price, 1), left: below(100) + 1 };
    exchange.add(order);
    if (kind === 1) order.left = 0;
  }
  if (i % 5000 === 0) {
    const { open, high, low, close, volume } = exchange.candle;
    console.log(row([open, high, low, close, volume], [6, 6, 6, 6, 8]));
    exchange.candle = newCandle(close);
  }
}
console.log(`${exchange.trades} trades, ${exchange.volume} shares, ${cancelled} cancelled`);
const [buy, sell] = [exchange.best(exchange.buys), exchange.best(exchange.sells)];
console.log(`best buy ${buy.price}, best sell ${sell.price}, last ${exchange.last}`);
const ranking = exchange.traders.map((t, i) => ({ ...t, i, worth: t.cash + t.shares * exchange.last }));
const total = ranking.reduce((sum, t) => sum + t.worth, 0);
ranking.sort((a, b) => b.worth - a.worth || a.i - b.i);
for (const t of ranking.slice(0, 5)) {
  console.log(`trader ${row([t.i], [2])}: ${row([t.worth], [9])}, ${row([t.shares], [6])} shares, ${row([t.trades], [5])} trades`);
}
console.log(`total ${total}`);
