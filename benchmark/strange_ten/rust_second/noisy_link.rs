use std::mem;

const PACKETS: usize = 1500;
const WINDOWS: [usize; 4] = [1, 4, 12, 30];
const LOSSES: [usize; 5] = [0, 5, 15, 30, 50];
const RESEND_AFTER: usize = 20;
const SHORTEST_DELAY: usize = 4;
const DELAY_CHOICES: usize = 4;
const DELAY_SLOTS: usize = SHORTEST_DELAY + DELAY_CHOICES;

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
    slots: [Vec<usize>; DELAY_SLOTS],
}

impl Line {
    fn new(loss: usize) -> Self {
        Line {
            loss,
            slots: Default::default(),
        }
    }

    fn put(&mut self, packet: usize, tick: usize, random: &mut Random) {
        if random.next(100) < self.loss {
            return;
        }
        let arrival = tick + SHORTEST_DELAY + random.next(DELAY_CHOICES);
        self.slots[arrival % DELAY_SLOTS].push(packet);
    }

    fn take_arrivals(&mut self, tick: usize) -> Vec<usize> {
        mem::take(&mut self.slots[tick % DELAY_SLOTS])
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

    fn receive(&mut self, packet: usize) {
        if self.received[packet] {
            self.doubles += 1;
            return;
        }
        self.received[packet] = true;
        self.received_count += 1;
        while self.passed_on < PACKETS && self.received[self.passed_on] {
            self.passed_on += 1;
        }
        self.most_waiting = self.most_waiting.max(self.received_count - self.passed_on);
    }
}

struct Sender {
    window: usize,
    confirmed: Vec<bool>,
    last_sent: Vec<usize>,
    lowest_unconfirmed: usize,
    sent: usize,
    resent: usize,
}

impl Sender {
    fn new(window: usize) -> Self {
        Sender {
            window,
            confirmed: vec![false; PACKETS],
            last_sent: Vec::with_capacity(PACKETS),
            lowest_unconfirmed: 0,
            sent: 0,
            resent: 0,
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

    fn choose_packet(&mut self, tick: usize) -> Option<usize> {
        let next_new = self.last_sent.len();
        let overdue = (self.lowest_unconfirmed..next_new).find(|&packet| {
            !self.confirmed[packet] && tick - self.last_sent[packet] >= RESEND_AFTER
        });
        if let Some(packet) = overdue {
            self.last_sent[packet] = tick;
            self.sent += 1;
            self.resent += 1;
            return Some(packet);
        }
        if next_new < PACKETS.min(self.lowest_unconfirmed + self.window) {
            self.last_sent.push(tick);
            self.sent += 1;
            return Some(next_new);
        }
        None
    }
}

struct Report {
    ticks: usize,
    sent: usize,
    resent: usize,
    doubles: usize,
    most_waiting: usize,
}

fn transmit(window: usize, loss: usize, random: &mut Random) -> Report {
    let mut packet_line = Line::new(loss);
    let mut confirmation_line = Line::new(loss);
    let mut receiver = Receiver::new();
    let mut sender = Sender::new(window);
    let mut tick = 0;
    loop {
        for packet in packet_line.take_arrivals(tick) {
            receiver.receive(packet);
            confirmation_line.put(packet, tick, random);
        }
        for packet in confirmation_line.take_arrivals(tick) {
            sender.confirm(packet);
        }
        if sender.is_finished() {
            return Report {
                ticks: tick,
                sent: sender.sent,
                resent: sender.resent,
                doubles: receiver.doubles,
                most_waiting: receiver.most_waiting,
            };
        }
        if let Some(packet) = sender.choose_packet(tick) {
            packet_line.put(packet, tick, random);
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
            let report = transmit(window, loss, &mut random);
            total_ticks += report.ticks;
            println!(
                "{window:>6}{loss:>6}{:>8}{:>8}{:>8}{:>8}{:>8}{:>8.3}",
                report.ticks,
                report.sent,
                report.resent,
                report.doubles,
                report.most_waiting,
                PACKETS as f64 / report.ticks as f64
            );
        }
    }
    println!("ticks altogether: {total_ticks}");
}
