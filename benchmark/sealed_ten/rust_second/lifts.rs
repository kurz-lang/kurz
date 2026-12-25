use std::collections::VecDeque;

const FLOORS: usize = 20;
const LIFT_CAPACITY: usize = 4;
const LIFT_STARTS: [usize; 3] = [0, 0, 10];
const ARRIVAL_SECONDS: usize = 40_000;
const REPORT_INTERVAL: usize = 10_000;
const DOOR_SECONDS: usize = 3;

struct Random {
    seed: u64,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        (self.seed * limit as u64 / 139968) as usize
    }
}

struct Person {
    came: usize,
    goal: usize,
}

#[derive(Clone, Copy, PartialEq)]
enum Direction {
    Up,
    Down,
}

impl Direction {
    fn reversed(self) -> Self {
        match self {
            Direction::Up => Direction::Down,
            Direction::Down => Direction::Up,
        }
    }

    fn towards(from: usize, to: usize) -> Self {
        if to > from { Direction::Up } else { Direction::Down }
    }
}

#[derive(Default)]
struct Statistics {
    people: usize,
    total_travel: usize,
    longest_travel: usize,
    longest_wait: usize,
    most_waiting: usize,
}

struct Lift {
    floor: usize,
    direction: Option<Direction>,
    passengers: Vec<Person>,
    can_act_from: usize,
    carried: usize,
    moved: usize,
    opened: usize,
    rested: usize,
}

impl Lift {
    fn new(floor: usize) -> Self {
        Self {
            floor,
            direction: None,
            passengers: Vec::new(),
            can_act_from: 0,
            carried: 0,
            moved: 0,
            opened: 0,
            rested: 0,
        }
    }

    fn is_full(&self) -> bool {
        self.passengers.len() == LIFT_CAPACITY
    }

    fn act(&mut self, now: usize, queues: &mut [VecDeque<Person>], statistics: &mut Statistics) {
        if now < self.can_act_from {
            return;
        }
        let somebody_gets_out = self.passengers.iter().any(|person| person.goal == self.floor);
        let somebody_gets_in = !self.is_full() && !queues[self.floor].is_empty();
        if somebody_gets_out || somebody_gets_in {
            self.open_doors(now, &mut queues[self.floor], statistics);
            return;
        }

        let targets = self.targets(queues);
        match self.choose_direction(&targets) {
            Some(direction) => self.move_one_floor(direction),
            None => {
                self.direction = None;
                self.rested += 1;
            }
        }
    }

    fn open_doors(
        &mut self,
        now: usize,
        queue: &mut VecDeque<Person>,
        statistics: &mut Statistics,
    ) {
        self.opened += 1;
        self.can_act_from = now + DOOR_SECONDS + 1;

        let floor = self.floor;
        for person in self.passengers.extract_if(.., |person| person.goal == floor) {
            let travel = now - person.came;
            statistics.total_travel += travel;
            statistics.longest_travel = statistics.longest_travel.max(travel);
            self.carried += 1;
        }
        while !self.is_full()
            && let Some(person) = queue.pop_front()
        {
            statistics.longest_wait = statistics.longest_wait.max(now - person.came);
            self.passengers.push(person);
        }
    }

    fn targets(&self, queues: &[VecDeque<Person>]) -> Vec<usize> {
        let mut targets: Vec<usize> = self.passengers.iter().map(|person| person.goal).collect();
        if !self.is_full() {
            targets.extend((0..FLOORS).filter(|&floor| !queues[floor].is_empty()));
        }
        targets
    }

    fn choose_direction(&self, targets: &[usize]) -> Option<Direction> {
        let nearest = *targets.iter().min_by_key(|&&target| (target.abs_diff(self.floor), target))?;
        let Some(direction) = self.direction else {
            return Some(Direction::towards(self.floor, nearest));
        };
        let has_target_ahead =
            targets.iter().any(|&target| Direction::towards(self.floor, target) == direction);
        Some(if has_target_ahead { direction } else { direction.reversed() })
    }

    fn move_one_floor(&mut self, direction: Direction) {
        match direction {
            Direction::Up => self.floor += 1,
            Direction::Down => self.floor -= 1,
        }
        self.direction = Some(direction);
        self.moved += 1;
    }
}

fn add_arrival(now: usize, random: &mut Random, queues: &mut [VecDeque<Person>]) -> bool {
    if random.next(5) != 0 {
        return false;
    }
    let floor = random.next(FLOORS);
    let mut goal = random.next(FLOORS - 1);
    if goal >= floor {
        goal += 1;
    }
    queues[floor].push_back(Person { came: now, goal });
    true
}

fn print_report(seconds: usize, lifts: &[Lift], waiting: usize) {
    let positions: Vec<String> = lifts
        .iter()
        .map(|lift| format!("{} ({})", lift.floor, lift.passengers.len()))
        .collect();
    println!("{seconds}: {}, waiting {waiting}", positions.join(", "));
}

fn main() {
    let mut random = Random::new();
    let mut queues: Vec<VecDeque<Person>> = (0..FLOORS).map(|_| VecDeque::new()).collect();
    let mut lifts = LIFT_STARTS.map(Lift::new);
    let mut statistics = Statistics::default();

    let mut seconds = 0;
    loop {
        if seconds < ARRIVAL_SECONDS && add_arrival(seconds, &mut random, &mut queues) {
            statistics.people += 1;
        }
        for lift in &mut lifts {
            lift.act(seconds, &mut queues, &mut statistics);
        }
        seconds += 1;

        let waiting = queues.iter().map(VecDeque::len).sum();
        statistics.most_waiting = statistics.most_waiting.max(waiting);
        if seconds % REPORT_INTERVAL == 0 {
            print_report(seconds, &lifts, waiting);
        }
        let all_empty = lifts.iter().all(|lift| lift.passengers.is_empty());
        if seconds >= ARRIVAL_SECONDS && waiting == 0 && all_empty {
            break;
        }
    }

    println!("{} {seconds}", statistics.people);
    println!("{:.2}", statistics.total_travel as f64 / statistics.people as f64);
    println!(
        "{} {} {}",
        statistics.longest_wait, statistics.longest_travel, statistics.most_waiting
    );
    for (i, lift) in lifts.iter().enumerate() {
        println!(
            "lift {}: carried {}, moved {}, opened {}, rested {}",
            i + 1,
            lift.carried,
            lift.moved,
            lift.opened,
            lift.rested
        );
    }
}
