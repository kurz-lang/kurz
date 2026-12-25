use std::collections::HashMap;

const PACKETS: usize = 1500;
const RESEND_AFTER: usize = 20;
const WINDOWS: [usize; 4] = [1, 4, 12, 30];
const LOSSES: [usize; 5] = [0, 5, 15, 30, 50];

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Line {
    loss: usize,
    arrivals: HashMap<usize, Vec<usize>>,
}

impl Line {
    fn new(loss: usize) -> Self {
        Line {
            loss,
            arrivals: HashMap::new(),
        }
    }

    fn put(&mut self, number: usize, tick: usize, random: &mut Random) {
        if random.next(100) >= self.loss {
            let arrival = tick + 4 + random.next(4);
            self.arrivals.entry(arrival).or_default().push(number);
        }
    }

    fn take(&mut self, tick: usize) -> Vec<usize> {
        self.arrivals.remove(&tick).unwrap_or_default()
    }
}

struct Receiver {
    received: Vec<bool>,
    passed_on: usize,
    waiting: usize,
    most_waiting: usize,
    doubles: usize,
}

impl Receiver {
    fn new() -> Self {
        Receiver {
            received: vec![false; PACKETS],
            passed_on: 0,
            waiting: 0,
            most_waiting: 0,
            doubles: 0,
        }
    }

    fn handle(&mut self, packet: usize) {
        if self.received[packet] {
            self.doubles += 1;
            return;
        }
        self.received[packet] = true;
        self.waiting += 1;
        while self.passed_on < PACKETS && self.received[self.passed_on] {
            self.passed_on += 1;
            self.waiting -= 1;
        }
        self.most_waiting = self.most_waiting.max(self.waiting);
    }
}

struct Sender {
    window: usize,
    confirmed: Vec<bool>,
    lowest_unconfirmed: usize,
    last_sent: Vec<usize>,
    sent: usize,
    sent_again: usize,
}

impl Sender {
    fn new(window: usize) -> Self {
        Sender {
            window,
            confirmed: vec![false; PACKETS],
            lowest_unconfirmed: 0,
            last_sent: Vec::with_capacity(PACKETS),
            sent: 0,
            sent_again: 0,
        }
    }

    fn confirm(&mut self, packet: usize) {
        self.confirmed[packet] = true;
        while self.lowest_unconfirmed < PACKETS && self.confirmed[self.lowest_unconfirmed] {
            self.lowest_unconfirmed += 1;
        }
    }

    fn is_finished(&self) -> bool {
        self.lowest_unconfirmed == PACKETS
    }

    fn choose(&mut self, tick: usize) -> Option<usize> {
        let never_sent = self.last_sent.len();
        let overdue = (self.lowest_unconfirmed..never_sent).find(|&packet| {
            !self.confirmed[packet] && tick - self.last_sent[packet] >= RESEND_AFTER
        });
        let packet = if let Some(packet) = overdue {
            self.sent_again += 1;
            self.last_sent[packet] = tick;
            packet
        } else if never_sent < PACKETS.min(self.lowest_unconfirmed + self.window) {
            self.last_sent.push(tick);
            never_sent
        } else {
            return None;
        };
        self.sent += 1;
        Some(packet)
    }
}

fn simulate(window: usize, loss: usize, random: &mut Random) -> usize {
    let mut packets = Line::new(loss);
    let mut confirmations = Line::new(loss);
    let mut receiver = Receiver::new();
    let mut sender = Sender::new(window);
    let mut tick = 0;
    loop {
        for packet in packets.take(tick) {
            receiver.handle(packet);
            confirmations.put(packet, tick, random);
        }
        for packet in confirmations.take(tick) {
            sender.confirm(packet);
        }
        if sender.is_finished() {
            break;
        }
        if let Some(packet) = sender.choose(tick) {
            packets.put(packet, tick, random);
        }
        tick += 1;
    }
    println!(
        "{window:6}{loss:6}{tick:8}{:8}{:8}{:8}{:8}{:8.3}",
        sender.sent,
        sender.sent_again,
        receiver.doubles,
        receiver.most_waiting,
        PACKETS as f64 / tick as f64
    );
    tick
}

fn main() {
    let mut random = Random { seed: 42 };
    let mut total = 0;
    println!("window  loss   ticks    sent   again  double    most   speed");
    for window in WINDOWS {
        for loss in LOSSES {
            total += simulate(window, loss, &mut random);
        }
    }
    println!("ticks altogether: {total}");
}
