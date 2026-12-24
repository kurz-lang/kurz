use std::collections::VecDeque;

const FLOORS: i64 = 24;
const CAPACITY: usize = 6;

#[derive(Clone, Copy)]
struct Person {
    time: i64,
    start: i64,
    target: i64,
}

#[derive(Default)]
struct Lift {
    floor: i64,
    direction: i64,
    riders: Vec<Person>,
    moved: i64,
}

struct Building {
    waiting: Vec<VecDeque<Person>>,
    lifts: Vec<Lift>,
    waits: Vec<i64>,
    trips: Vec<i64>,
}

impl Lift {
    // The floors where this lift has something to do
    fn goals(&self, waiting: &[VecDeque<Person>]) -> Vec<i64> {
        let mut goals: Vec<i64> = self.riders.iter().map(|person| person.target).collect();
        if self.riders.len() < CAPACITY {
            goals.extend((0..FLOORS).filter(|&floor| !waiting[floor as usize].is_empty()));
        }
        goals
    }

    // It goes on in its direction while there is a goal, and otherwise to the nearest one
    fn choose(&self, waiting: &[VecDeque<Person>]) -> i64 {
        let goals = self.goals(waiting);
        if goals.iter().any(|goal| (goal - self.floor) * self.direction > 0) {
            return self.direction;
        }
        let nearest = goals.iter().min_by_key(|&&goal| ((goal - self.floor).abs(), goal));
        nearest.map_or(0, |goal| (goal - self.floor).signum())
    }
}

impl Building {
    fn new(lifts: i64) -> Self {
        Building {
            waiting: vec![VecDeque::new(); FLOORS as usize],
            lifts: (0..lifts).map(|i| Lift { floor: i * 5, ..Default::default() }).collect(),
            waits: Vec::new(),
            trips: Vec::new(),
        }
    }

    fn run(&mut self, people: &[Person]) -> i64 {
        let mut time = 0;
        let mut arrived = 0;
        while self.trips.len() < people.len() {
            while arrived < people.len() && people[arrived].time <= time {
                self.waiting[people[arrived].start as usize].push_back(people[arrived]);
                arrived += 1;
            }
            for lift in &mut self.lifts {
                // People get out, then others get in while there is room
                self.trips.extend(lift.riders.iter().filter(|person| person.target == lift.floor).map(|person| time - person.time));
                lift.riders.retain(|person| person.target != lift.floor);
                while lift.riders.len() < CAPACITY {
                    let Some(person) = self.waiting[lift.floor as usize].pop_front() else { break };
                    self.waits.push(time - person.time);
                    lift.riders.push(person);
                }
                lift.direction = lift.choose(&self.waiting);
                lift.floor += lift.direction;
                lift.moved += lift.direction.abs();
            }
            time += 1;
        }
        time
    }
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

fn make_people(random: &mut Random, count: usize) -> Vec<Person> {
    let mut time = 0;
    let mut people = Vec::new();
    for _ in 0..count {
        time += random.below(5);
        let start = if random.below(3) == 0 { 0 } else { random.below(FLOORS) };
        let target = (start + 1 + random.below(FLOORS - 1)) % FLOORS;
        people.push(Person { time, start, target });
    }
    people
}

fn average(numbers: &[i64]) -> i64 {
    numbers.iter().sum::<i64>() / numbers.len() as i64
}

fn main() {
    let people = make_people(&mut Random(5), 4000);
    println!("{} people, the last one comes at {}", people.len(), people[people.len() - 1].time);
    for count in 2..=5 {
        let mut building = Building::new(count);
        let end = building.run(&people);
        let Building { mut waits, trips, lifts, .. } = building;
        waits.sort();
        println!("{count} lifts: done at {end}");
        println!("  wait: average {}, half below {}, longest {}", average(&waits), waits[waits.len() / 2], waits[waits.len() - 1]);
        println!("  trip: average {}, longest {}", average(&trips), trips.iter().max().unwrap());
        let moved: Vec<String> = lifts.iter().map(|lift| lift.moved.to_string()).collect();
        println!("  floors moved: {}", moved.join(" "));
    }
}
