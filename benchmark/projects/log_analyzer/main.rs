// Report about a web server log: status codes, paths, addresses, hours, sessions
use std::collections::{BTreeMap, HashMap};

const SESSION_GAP: u32 = 1800;

fn number(text: &str) -> u32 {
    text.parse().unwrap()
}

fn seconds(time: &str) -> u32 {
    ((number(&time[8..10]) * 24 + number(&time[11..13])) * 60 + number(&time[14..16])) * 60 + number(&time[17..19])
}

fn percentile(ordered: &[u32], percent: usize) -> u32 {
    ordered[(ordered.len() - 1) * percent / 100]
}

/// The largest counts; those with the same count in order of their names
fn top<'a>(counts: impl Iterator<Item = (&'a str, u64)>, many: usize) -> Vec<(&'a str, u64)> {
    let mut list: Vec<_> = counts.collect();
    list.sort_by(|a, b| b.1.cmp(&a.1).then(a.0.cmp(b.0)));
    list.truncate(many);
    list
}

#[derive(Default)]
struct Visitor {
    sent: u64,
    last_seen: Option<u32>,
    session: u32,
}

fn main() {
    let log = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let (mut broken, mut sessions, mut longest) = (0, 0, 0);
    let mut statuses: BTreeMap<&str, u32> = BTreeMap::new();
    let mut visitors: HashMap<&str, Visitor> = HashMap::new();
    let mut times: HashMap<&str, Vec<u32>> = HashMap::new();
    let mut hours = [0; 24];
    for line in log.lines() {
        let parts: Vec<&str> = line.split_whitespace().collect();
        let [time, ip, _, path, status, size, took] = parts[..] else {
            broken += 1;
            continue;
        };
        *statuses.entry(status).or_default() += 1;
        hours[number(&time[11..13]) as usize] += 1;
        let path = path.split('?').next().unwrap();
        times.entry(path).or_default().push(number(took));
        let now = seconds(time);
        let visitor = visitors.entry(ip).or_default();
        visitor.sent += u64::from(number(size));
        if visitor.last_seen.is_none_or(|last| now - last > SESSION_GAP) {
            sessions += 1;
            visitor.session = 0;
        }
        visitor.last_seen = Some(now);
        visitor.session += 1;
        longest = longest.max(visitor.session);
    }

    let mut everything: Vec<u32> = times.values().flatten().copied().collect();
    everything.sort_unstable();
    println!("{} requests, {broken} broken lines", everything.len());
    for (status, count) in &statuses {
        println!("  {status} {count:>7}");
    }
    let parts = [50, 90, 99].map(|p| format!("{p}% {} ms", percentile(&everything, p)));
    println!("time taken: {}", parts.join(", "));
    println!("most used paths");
    for (path, count) in top(times.iter().map(|(path, list)| (*path, list.len() as u64)), 10) {
        let sum: u64 = times[path].iter().map(|&t| u64::from(t)).sum();
        println!("  {path:<18}{count:>7}{:>6} ms", sum / count);
    }
    println!("slowest paths");
    for list in times.values_mut() {
        list.sort_unstable();
    }
    let slow = times.iter().filter(|(_, list)| list.len() >= 100).map(|(path, list)| (*path, u64::from(percentile(list, 95))));
    for (path, took) in top(slow, 5) {
        println!("  {path:<18}{took:>7} ms");
    }
    println!("most data");
    for (ip, size) in top(visitors.iter().map(|(ip, v)| (*ip, v.sent)), 5) {
        println!("  {ip:<16}{:>8} KB", size / 1024);
    }
    println!("hours");
    let most = hours.iter().max().unwrap();
    for (hour, count) in hours.iter().enumerate() {
        println!("  {hour:02} {} {count}", "#".repeat(count * 40 / most));
    }
    println!("{sessions} sessions, the longest has {longest} requests");
}
