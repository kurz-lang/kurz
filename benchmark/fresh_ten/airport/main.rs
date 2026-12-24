use std::cmp::Reverse;
use std::collections::{BinaryHeap, VecDeque};

const FLIGHTS: usize = 60000;
const RUNWAYS: i32 = 2;
const GATES: i32 = 22;
const AIRLINES: [&str; 6] = ["Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"];

struct Random {
    seed: i64,
}

impl Random {
    fn next(&mut self, limit: i64) -> i64 {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Flight {
    airline: usize,
    arrival: i64,
    deadline: i64,
    ready: i64,
    heavy: bool,
    landing: bool,
}

#[derive(Default)]
struct Airline {
    name: &'static str,
    landed: i64,
    diverted: i64,
    departed: i64,
    delay: i64,
}

impl Airline {
    fn average_delay(&self) -> i64 {
        self.delay * 100 / self.landed.max(1)
    }
}

#[derive(PartialEq, Eq, PartialOrd, Ord)]
enum Kind {
    Arrive(usize),
    RunwayFree(usize),
    Ready(usize),
    StormOver,
}

struct Airport {
    flights: Vec<Flight>,
    events: BinaryHeap<Reverse<(i64, usize, Kind)>>,
    order: usize,
    landing: Vec<usize>,
    leaving: VecDeque<usize>,
    runways: i32,
    gates: i32,
    airlines: Vec<Airline>,
    longest_queue: usize,
    time: i64,
}

impl Airport {
    fn new() -> Self {
        Airport {
            flights: Vec::new(),
            events: BinaryHeap::new(),
            order: 0,
            landing: Vec::new(),
            leaving: VecDeque::new(),
            runways: RUNWAYS,
            gates: GATES,
            airlines: AIRLINES.iter().map(|name| Airline { name, ..Default::default() }).collect(),
            longest_queue: 0,
            time: 0,
        }
    }

    fn schedule(&mut self, time: i64, kind: Kind) {
        self.events.push(Reverse((time, self.order, kind)));
        self.order += 1;
    }

    fn use_runway(&mut self, id: usize, landing: bool) {
        self.runways -= 1;
        self.flights[id].landing = landing;
        let busy = if self.flights[id].heavy { 3 } else { 2 };
        self.schedule(self.time + busy, Kind::RunwayFree(id));
    }

    fn runway_free(&mut self, id: usize) {
        self.runways += 1;
        let flight = &self.flights[id];
        if flight.landing {
            let service = if flight.heavy { 65 } else { 40 };
            self.schedule(self.time + service, Kind::Ready(id));
        } else {
            self.airlines[flight.airline].departed += 1;
        }
    }

    fn divert(&mut self) {
        self.landing.retain(|&id| {
            let flight = &self.flights[id];
            let late = flight.deadline < self.time;
            if late {
                self.airlines[flight.airline].diverted += 1;
            }
            !late
        });
    }

    fn land_next(&mut self) {
        let best = (0..self.landing.len()).min_by_key(|&i| self.flights[self.landing[i]].deadline).unwrap();
        let id = self.landing.remove(best);
        self.gates -= 1;
        let flight = &self.flights[id];
        let airline = &mut self.airlines[flight.airline];
        airline.landed += 1;
        airline.delay += self.time - flight.arrival;
        self.use_runway(id, true);
    }

    fn leave_next(&mut self, id: usize) {
        self.gates += 1;
        let flight = &self.flights[id];
        self.airlines[flight.airline].delay += self.time - flight.ready;
        self.use_runway(id, false);
    }

    fn assign(&mut self) {
        self.divert();
        self.longest_queue = self.longest_queue.max(self.landing.len());
        if self.time % 1000 < 50 {
            return;
        }
        while self.runways > 0 {
            if !self.landing.is_empty() && self.gates > 0 {
                self.land_next();
            } else if let Some(id) = self.leaving.pop_front() {
                self.leave_next(id);
            } else {
                break;
            }
        }
    }

    fn run(&mut self) {
        while let Some(Reverse((time, _, kind))) = self.events.pop() {
            self.time = time;
            match kind {
                Kind::Arrive(id) => self.landing.push(id),
                Kind::RunwayFree(id) => self.runway_free(id),
                Kind::Ready(id) => {
                    self.flights[id].ready = time;
                    self.leaving.push_back(id);
                }
                Kind::StormOver => {}
            }
            self.assign();
        }
    }
}

fn main() {
    let mut random = Random { seed: 42 };
    let mut airport = Airport::new();
    let mut time = 0;
    for id in 0..FLIGHTS {
        time += random.next(6);
        let airline = random.next(6) as usize;
        let deadline = time + 20 + random.next(40);
        let heavy = random.next(5) == 0;
        airport.flights.push(Flight { airline, arrival: time, deadline, ready: 0, heavy, landing: true });
        airport.schedule(time, Kind::Arrive(id));
    }
    for storm in 0..time / 1000 + 2 {
        airport.schedule(storm * 1000 + 50, Kind::StormOver);
    }
    airport.run();
    println!("{:<10}{:>8}{:>10}{:>10}{:>8}", "airline", "landed", "diverted", "departed", "delay");
    airport.airlines.sort_by_key(|a| (a.average_delay(), a.name));
    for a in &airport.airlines {
        let delay = a.average_delay() as f64 / 100.0;
        println!("{:<10}{:>8}{:>10}{:>10}{delay:>8.2}", a.name, a.landed, a.diverted, a.departed);
    }
    println!("longest queue {}", airport.longest_queue);
    println!("end {}", airport.time);
}
