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

    fn put(&mut self, packet: usize, tick: usize, random: &mut Random) {
        if random.next(100) >= self.loss {
            let arrival = tick + 4 + random.next(4);
            self.arrivals.entry(arrival).or_default().push(packet);
        }
    }

    fn take(&mut self, tick: usize) -> Vec<usize> {
        self.arrivals.remove(&tick).unwrap_or_default()
    }
}

struct Receiver {
    received: Vec<bool>,
    received_count: usize,
    passed_on: usize,
    doubles: usize,
    most_waiting: usize,
}

impl Receiver {
    fn new() -> Self {
        Receiver {
            received: vec![false; PACKETS],
            received_count: 0,
            passed_on: 0,
            doubles: 0,
            most_waiting: 0,
        }
    }

    fn handle(&mut self, packet: usize) {
        if self.received[packet] {
            self.doubles += 1;
            return;
        }
        self.received[packet] = true;
        self.received_count += 1;
        while self.received.get(self.passed_on) == Some(&true) {
            self.passed_on += 1;
        }
        let waiting = self.received_count - self.passed_on;
        self.most_waiting = self.most_waiting.max(waiting);
    }
}

struct Sender {
    window: usize,
    confirmed: Vec<bool>,
    last_sent: Vec<usize>,
    lowest_unconfirmed: usize,
    sent: usize,
    sent_again: usize,
}

impl Sender {
    fn new(window: usize) -> Self {
        Sender {
            window,
            confirmed: vec![false; PACKETS],
            last_sent: Vec::with_capacity(PACKETS),
            lowest_unconfirmed: 0,
            sent: 0,
            sent_again: 0,
        }
    }

    fn confirm(&mut self, packet: usize) {
        self.confirmed[packet] = true;
        while self.confirmed.get(self.lowest_unconfirmed) == Some(&true) {
            self.lowest_unconfirmed += 1;
        }
    }

    fn is_done(&self) -> bool {
        self.lowest_unconfirmed == PACKETS
    }

    fn choose_packet(&mut self, tick: usize) -> Option<usize> {
        let never_sent = self.last_sent.len();
        let overdue = (self.lowest_unconfirmed..never_sent).find(|&packet| {
            !self.confirmed[packet] && tick - self.last_sent[packet] >= RESEND_AFTER
        });
        if let Some(packet) = overdue {
            self.last_sent[packet] = tick;
            self.sent += 1;
            self.sent_again += 1;
            return Some(packet);
        }
        if never_sent < PACKETS.min(self.lowest_unconfirmed + self.window) {
            self.last_sent.push(tick);
            self.sent += 1;
            return Some(never_sent);
        }
        None
    }
}

struct Outcome {
    ticks: usize,
    sent: usize,
    sent_again: usize,
    doubles: usize,
    most_waiting: usize,
}

fn run(window: usize, loss: usize, random: &mut Random) -> Outcome {
    let mut sender = Sender::new(window);
    let mut receiver = Receiver::new();
    let mut packets = Line::new(loss);
    let mut confirmations = Line::new(loss);
    let mut tick = 0;
    loop {
        for packet in packets.take(tick) {
            receiver.handle(packet);
            confirmations.put(packet, tick, random);
        }
        for packet in confirmations.take(tick) {
            sender.confirm(packet);
        }
        if sender.is_done() {
            return Outcome {
                ticks: tick,
                sent: sender.sent,
                sent_again: sender.sent_again,
                doubles: receiver.doubles,
                most_waiting: receiver.most_waiting,
            };
        }
        if let Some(packet) = sender.choose_packet(tick) {
            packets.put(packet, tick, random);
        }
        tick += 1;
    }
}

fn main() {
    let mut random = Random { seed: 42 };
    let mut total_ticks = 0;
    println!("window  loss   ticks    sent   again  double    most   speed");
    for window in WINDOWS {
        for loss in LOSSES {
            let outcome = run(window, loss, &mut random);
            total_ticks += outcome.ticks;
            println!(
                "{window:>6}{loss:>6}{:>8}{:>8}{:>8}{:>8}{:>8}{:>8.3}",
                outcome.ticks,
                outcome.sent,
                outcome.sent_again,
                outcome.doubles,
                outcome.most_waiting,
                PACKETS as f64 / outcome.ticks as f64
            );
        }
    }
    println!("ticks altogether: {total_ticks}");
}
