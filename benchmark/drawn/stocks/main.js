const NAMES = ["AMBR", "BOLT", "CRUX", "DUNE", "ECHO", "FLUX"];
const DAYS = 60000;

let state = 17;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

function makePrices() {
  let price = 5000 + below(5000);
  const prices = [];
  for (let i = 0; i < DAYS; i++) {
    price = Math.max(100, price + below(201) - 100);
    prices.push(price);
  }
  return prices;
}

// The average of the last days, for each day; 0 while there are too few
function averages(prices, days) {
  let total = 0;
  return prices.map((price, i) => {
    total += price;
    if (i >= days) total -= prices[i - days];
    return i >= days - 1 ? Math.floor(total / days) : 0;
  });
}

// Buys when the short average goes above the long one, and sells when it falls below
function trade(prices, short, long) {
  const trades = [];
  let bought = -1;
  for (let i = 1; i < prices.length; i++) {
    if (!long[i - 1]) continue;
    if (bought < 0 && short[i - 1] <= long[i - 1] && short[i] > long[i]) {
      bought = i;
    } else if (bought >= 0 && short[i] < long[i]) {
      trades.push({ bought, sold: i, profit: prices[i] - prices[bought] });
      bought = -1;
    }
  }
  return trades;
}

// The largest fall from a high, in thousandths
function largestFall(prices) {
  let high = 0, fall = 0;
  for (const price of prices) {
    high = Math.max(high, price);
    fall = Math.max(fall, Math.floor(((high - price) * 1000) / high));
  }
  return fall;
}

function money(cents) {
  const size = Math.abs(cents);
  return `${cents < 0 ? "-" : ""}${Math.floor(size / 100)}.${String(size % 100).padStart(2, "0")}`;
}

function sparkline(prices, width) {
  const step = Math.floor(prices.length / width);
  const points = Array.from({ length: width }, (_, i) => Math.max(...prices.slice(i * step, (i + 1) * step)));
  const low = Math.min(...points), high = Math.max(...points);
  return points.map((point) => "_.-=*#"[Math.floor(((point - low) * 5) / Math.max(1, high - low))]).join("");
}

const columns = (cells) => cells.map(([cell, width]) => String(cell).padStart(width)).join("");
const stocks = NAMES.map((name) => ({ name, prices: makePrices() }));
console.log("stock".padEnd(7) + columns([["first", 9], ["last", 9], ["low", 9], ["high", 9], ["fall", 8], ["trades", 8], ["won", 6], ["profit", 11]]));
for (const stock of stocks) {
  const { name, prices } = stock;
  const trades = trade(prices, averages(prices, 20), averages(prices, 50));
  const won = Math.floor((trades.filter(({ profit }) => profit > 0).length * 100) / trades.length);
  const profit = trades.reduce((sum, trade) => sum + trade.profit, 0);
  const fall = largestFall(prices);
  Object.assign(stock, { trades, profit });
  const low = money(Math.min(...prices)), high = money(Math.max(...prices));
  const cells = [[money(prices[0]), 9], [money(prices.at(-1)), 9], [low, 9], [high, 9], [`${Math.floor(fall / 10)}.${fall % 10}%`, 8]];
  console.log(name.padEnd(7) + columns([...cells, [trades.length, 8], [`${won}%`, 6], [money(profit), 11]]));
}
for (const { name, prices } of stocks) console.log(`${name} ${sparkline(prices, 60)}`);
const { name, trades } = stocks.reduce((a, b) => (b.profit > a.profit ? b : a));
const best = trades.reduce((a, b) => (b.profit > a.profit ? b : a));
console.log(`best: ${name}, with ${money(best.profit)} from day ${best.bought} to ${best.sold}`);
const index = stocks[0].prices.map((_, i) => Math.floor(stocks.reduce((sum, { prices }) => sum + prices[i], 0) / stocks.length));
console.log(`index: ${money(index[0])} to ${money(index.at(-1))}, largest fall ${Math.floor(largestFall(index) / 10)}%`);
