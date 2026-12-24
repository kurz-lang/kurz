const NAMES: [&str; 6] = ["AMBR", "BOLT", "CRUX", "DUNE", "ECHO", "FLUX"];
const DAYS: usize = 60000;

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

struct Trade {
    bought: usize,
    sold: usize,
    profit: i64,
}

fn make_prices(random: &mut Random) -> Vec<i64> {
    let mut price = 5000 + random.below(5000);
    let mut prices = Vec::with_capacity(DAYS);
    for _ in 0..DAYS {
        price = (price + random.below(201) - 100).max(100);
        prices.push(price);
    }
    prices
}

// The average of the last days, for each day; 0 while there are too few
fn averages(prices: &[i64], days: usize) -> Vec<i64> {
    let mut total = 0;
    let mut result = Vec::with_capacity(prices.len());
    for (i, price) in prices.iter().enumerate() {
        total += price;
        if i >= days {
            total -= prices[i - days];
        }
        result.push(if i >= days - 1 { total / days as i64 } else { 0 });
    }
    result
}

// Buys when the short average goes above the long one, and sells when it falls below
fn trade(prices: &[i64], short: &[i64], long: &[i64]) -> Vec<Trade> {
    let mut trades = Vec::new();
    let mut open = None;
    for i in 1..prices.len() {
        if long[i - 1] == 0 {
            continue;
        }
        match open {
            None if short[i - 1] <= long[i - 1] && short[i] > long[i] => open = Some(i),
            Some(bought) if short[i] < long[i] => {
                trades.push(Trade { bought, sold: i, profit: prices[i] - prices[bought] });
                open = None;
            }
            _ => {}
        }
    }
    trades
}

// The largest fall from a high, in thousandths
fn largest_fall(prices: &[i64]) -> i64 {
    let (mut high, mut fall) = (0, 0);
    for &price in prices {
        high = high.max(price);
        fall = fall.max((high - price) * 1000 / high);
    }
    fall
}

fn money(cents: i64) -> String {
    format!("{}{}.{:02}", if cents < 0 { "-" } else { "" }, cents.abs() / 100, cents.abs() % 100)
}

fn range(numbers: &[i64]) -> (i64, i64) {
    (*numbers.iter().min().unwrap(), *numbers.iter().max().unwrap())
}

fn sparkline(prices: &[i64], width: usize) -> String {
    let points: Vec<i64> = prices.chunks(prices.len() / width).map(|part| range(part).1).collect();
    let (low, high) = range(&points);
    points.iter().map(|point| b"_.-=*#"[((point - low) * 5 / (high - low).max(1)) as usize] as char).collect()
}

fn main() {
    let mut random = Random(17);
    let stocks: Vec<(&str, Vec<i64>)> = NAMES.iter().map(|&name| (name, make_prices(&mut random))).collect();
    println!("{:<7}{:>9}{:>9}{:>9}{:>9}{:>8}{:>8}{:>6}{:>11}", "stock", "first", "last", "low", "high", "fall", "trades", "won", "profit");
    let mut results = Vec::new();
    for (name, prices) in &stocks {
        let trades = trade(prices, &averages(prices, 20), &averages(prices, 50));
        let won = trades.iter().filter(|trade| trade.profit > 0).count() * 100 / trades.len();
        let profit: i64 = trades.iter().map(|trade| trade.profit).sum();
        let fall = largest_fall(prices);
        let (low, high) = range(prices);
        print!("{name:<7}{:>9}{:>9}{:>9}{:>9}", money(prices[0]), money(prices[DAYS - 1]), money(low), money(high));
        println!("{:>8}{:>8}{won:>5}%{:>11}", format!("{}.{}%", fall / 10, fall % 10), trades.len(), money(profit));
        results.push((profit, name, trades));
    }
    for (name, prices) in &stocks {
        println!("{name} {}", sparkline(prices, 60));
    }
    let (_, name, trades) = results.iter().max_by_key(|result| result.0).unwrap();
    let best = trades.iter().max_by_key(|trade| trade.profit).unwrap();
    println!("best: {name}, with {} from day {} to {}", money(best.profit), best.bought, best.sold);
    let index: Vec<i64> = (0..DAYS).map(|day| stocks.iter().map(|(_, prices)| prices[day]).sum::<i64>() / stocks.len() as i64).collect();
    println!("index: {} to {}, largest fall {}%", money(index[0]), money(index[DAYS - 1]), largest_fall(&index) / 10);
}
