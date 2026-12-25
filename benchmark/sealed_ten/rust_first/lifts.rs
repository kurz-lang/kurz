use std::collections::VecDeque;

const FLOORS: usize = 20;
const LIFT_CAPACITY: usize = 4;
const LIFT_STARTS: [usize; 3] = [0, 0, 10];
const ARRIVAL_SECONDS: usize = 40000;
const SECONDS_PER_REPORT: usize = 10000;
const DOOR_SECONDS: usize = 3;

struct Random {
    seed: usize,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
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
    fn between(from: usize, to: usize) -> Self {
        if to > from { Direction::Up } else { Direction::Down }
    }

    fn reversed(self) -> Self {
        match self {
            Direction::Up => Direction::Down,
            Direction::Down => Direction::Up,
        }
    }
}

#[derive(Default)]
struct Statistics {
    arrived: usize,
    total_travel: usize,
    longest_wait: usize,
    longest_travel: usize,
    most_waiting: usize,
}

struct Lift {
    floor: usize,
    direction: Option<Direction>,
    passengers: Vec<Person>,
    closed_from: usize,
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
            closed_from: 0,
            carried: 0,
            moved: 0,
            opened: 0,
            rested: 0,
        }
    }

    fn is_full(&self) -> bool {
        self.passengers.len() == LIFT_CAPACITY
    }

    fn act(&mut self, second: usize, queues: &mut [VecDeque<Person>], statistics: &mut Statistics) {
        if second < self.closed_from {
            return;
        }
        let somebody_gets_out = self.passengers.iter().any(|person| person.goal == self.floor);
        let somebody_gets_in = !self.is_full() && !queues[self.floor].is_empty();
        if somebody_gets_out || somebody_gets_in {
            self.open_doors(second, &mut queues[self.floor], statistics);
            return;
        }
        match self.choose_direction(&self.targets(queues)) {
            Some(direction) => self.go(direction),
            None => {
                self.direction = None;
                self.rested += 1;
            }
        }
    }

    fn open_doors(
        &mut self,
        second: usize,
        queue: &mut VecDeque<Person>,
        statistics: &mut Statistics,
    ) {
        self.opened += 1;
        self.closed_from = second + DOOR_SECONDS + 1;

        for person in self.passengers.extract_if(.., |person| person.goal == self.floor) {
            let travel = second - person.came;
            statistics.total_travel += travel;
            statistics.longest_travel = statistics.longest_travel.max(travel);
            self.carried += 1;
        }
        while !self.is_full()
            && let Some(person) = queue.pop_front()
        {
            statistics.longest_wait = statistics.longest_wait.max(second - person.came);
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
        let nearest = *targets
            .iter()
            .min_by_key(|&&target| (target.abs_diff(self.floor), target))?;
        let Some(direction) = self.direction else {
            return Some(Direction::between(self.floor, nearest));
        };
        let has_target_ahead = targets
            .iter()
            .any(|&target| Direction::between(self.floor, target) == direction);
        Some(if has_target_ahead { direction } else { direction.reversed() })
    }

    fn go(&mut self, direction: Direction) {
        match direction {
            Direction::Up => self.floor += 1,
            Direction::Down => self.floor -= 1,
        }
        self.direction = Some(direction);
        self.moved += 1;
    }
}

fn add_arrival(second: usize, queues: &mut [VecDeque<Person>], random: &mut Random) {
    let floor = random.next(FLOORS);
    let mut goal = random.next(FLOORS - 1);
    if goal >= floor {
        goal += 1;
    }
    queues[floor].push_back(Person { came: second, goal });
}

fn print_progress(seconds: usize, lifts: &[Lift], waiting: usize) {
    let states: Vec<String> = lifts
        .iter()
        .map(|lift| format!("{} ({})", lift.floor, lift.passengers.len()))
        .collect();
    println!("{seconds}: {}, waiting {waiting}", states.join(", "));
}

fn main() {
    let mut random = Random::new();
    let mut queues: Vec<VecDeque<Person>> = (0..FLOORS).map(|_| VecDeque::new()).collect();
    let mut lifts = LIFT_STARTS.map(Lift::new);
    let mut statistics = Statistics::default();
    let mut seconds = 0;

    loop {
        if seconds < ARRIVAL_SECONDS && random.next(5) == 0 {
            add_arrival(seconds, &mut queues, &mut random);
            statistics.arrived += 1;
        }
        for lift in &mut lifts {
            lift.act(seconds, &mut queues, &mut statistics);
        }
        seconds += 1;

        let waiting = queues.iter().map(VecDeque::len).sum();
        statistics.most_waiting = statistics.most_waiting.max(waiting);
        if seconds % SECONDS_PER_REPORT == 0 {
            print_progress(seconds, &lifts, waiting);
        }
        let all_empty = lifts.iter().all(|lift| lift.passengers.is_empty());
        if seconds >= ARRIVAL_SECONDS && waiting == 0 && all_empty {
            break;
        }
    }

    println!("{} {seconds}", statistics.arrived);
    println!("{:.2}", statistics.total_travel as f64 / statistics.arrived as f64);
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
