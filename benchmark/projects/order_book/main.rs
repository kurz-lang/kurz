// A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
use std::cmp::Reverse;
use std::collections::BinaryHeap;

const ORDERS: usize = 60000;
const TRADERS: usize = 40;
const HIGHEST: i64 = 999999;

struct Random(u64);

impl Random {
    fn below(&mut self, limit: usize) -> usize {
        self.0 = self.0 * 16807 % 2147483647;
        self.0 as usize % limit
    }
}

struct Order {
    trader: usize,
    is_buy: bool,
    price: i64,
    left: i64,
}

#[derive(Clone, Default)]
struct Trader {
    cash: i64,
    shares: i64,
    trades: u32,
}

struct Candle {
    open: i64,
    high: i64,
    low: i64,
    close: i64,
    volume: i64,
}

impl Candle {
    fn new(price: i64) -> Candle {
        Candle { open: price, high: price, low: price, close: price, volume: 0 }
    }
}

type Heap = BinaryHeap<Reverse<(i64, usize)>>; // price and number, where buys use the negative price

struct Exchange {
    orders: Vec<Order>,
    buys: Heap,
    sells: Heap,
    traders: Vec<Trader>,
    trades: u32,
    volume: i64,
    last: i64,
    candle: Candle,
}

/// The number of the best order that is still open
fn best(heap: &mut Heap, orders: &[Order]) -> Option<usize> {
    while let Some(&Reverse((_, number))) = heap.peek() {
        if orders[number].left > 0 {
            return Some(number);
        }
        heap.pop();
    }
    None
}

impl Exchange {
    fn add(&mut self, order: Order) {
        let (number, is_buy, price) = (self.orders.len(), order.is_buy, order.price);
        self.orders.push(order);
        while self.orders[number].left > 0 {
            let others = if is_buy { &mut self.sells } else { &mut self.buys };
            let Some(other) = best(others, &self.orders) else { break };
            let limit = self.orders[other].price;
            if if is_buy { price < limit } else { price > limit } {
                break;
            }
            self.trade(number, other);
        }
        if self.orders[number].left > 0 {
            if is_buy {
                self.buys.push(Reverse((-price, number)));
            } else {
                self.sells.push(Reverse((price, number)));
            }
        }
    }

    fn trade(&mut self, number: usize, other: usize) {
        let amount = self.orders[number].left.min(self.orders[other].left);
        let price = self.orders[other].price;
        for side in [number, other] {
            let order = &mut self.orders[side];
            order.left -= amount;
            let shares = if order.is_buy { amount } else { -amount };
            let account = &mut self.traders[order.trader];
            account.cash -= shares * price;
            account.shares += shares;
            account.trades += 1;
        }
        self.trades += 1;
        self.volume += amount;
        self.last = price;
        let candle = &mut self.candle;
        candle.high = candle.high.max(price);
        candle.low = candle.low.min(price);
        candle.close = price;
        candle.volume += amount;
    }
}

fn main() {
    let mut random = Random(42);
    let mut exchange = Exchange {
        orders: Vec::new(),
        buys: Heap::new(),
        sells: Heap::new(),
        traders: vec![Trader::default(); TRADERS],
        trades: 0,
        volume: 0,
        last: 1000,
        candle: Candle::new(1000),
    };
    let mut cancelled = 0;
    println!("  open  high   low close  volume");
    for i in 1..=ORDERS {
        let kind = random.below(10);
        if kind == 0 && !exchange.orders.is_empty() {
            let number = random.below(exchange.orders.len());
            if exchange.orders[number].left > 0 {
                exchange.orders[number].left = 0;
                cancelled += 1;
            }
        } else {
            let is_buy = random.below(2) == 0;
            let mut price = exchange.last + random.below(41) as i64 - 20;
            if kind == 1 { // at any price
                price = if is_buy { HIGHEST } else { 1 };
            }
            let trader = random.below(TRADERS);
            exchange.add(Order { trader, is_buy, price: price.max(1), left: random.below(100) as i64 + 1 });
            if kind == 1 {
                exchange.orders.last_mut().unwrap().left = 0;
            }
        }
        if i % 5000 == 0 {
            let c = &exchange.candle;
            println!("{:>6}{:>6}{:>6}{:>6}{:>8}", c.open, c.high, c.low, c.close, c.volume);
            exchange.candle = Candle::new(c.close);
        }
    }
    println!("{} trades, {} shares, {cancelled} cancelled", exchange.trades, exchange.volume);
    let buy = best(&mut exchange.buys, &exchange.orders).unwrap();
    let sell = best(&mut exchange.sells, &exchange.orders).unwrap();
    println!("best buy {}, best sell {}, last {}", exchange.orders[buy].price, exchange.orders[sell].price, exchange.last);
    let mut worth: Vec<(i64, usize)> = exchange.traders.iter().enumerate().map(|(i, t)| (t.cash + t.shares * exchange.last, i)).collect();
    worth.sort_by_key(|&(value, i)| (Reverse(value), i));
    for &(value, i) in &worth[..5] {
        let trader = &exchange.traders[i];
        println!("trader {i:>2}: {value:>9}, {:>6} shares, {:>5} trades", trader.shares, trader.trades);
    }
    println!("total {}", worth.iter().map(|x| x.0).sum::<i64>());
}
