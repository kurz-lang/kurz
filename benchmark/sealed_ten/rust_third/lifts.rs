use std::collections::VecDeque;

const FLOOR_COUNT: usize = 20;
const LIFT_CAPACITY: usize = 4;
const LIFT_STARTS: [usize; 3] = [0, 0, 10];
const ARRIVAL_SECONDS: usize = 40_000;
const REPORT_INTERVAL: usize = 10_000;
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
    goal: usize,
    arrival: usize,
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
}

#[derive(Default)]
struct Statistics {
    arrived: usize,
    delivered: usize,
    total_travel: usize,
    longest_travel: usize,
    longest_wait: usize,
    most_waiting: usize,
}

struct Lift {
    floor: usize,
    passengers: Vec<Person>,
    direction: Option<Direction>,
    door_seconds_left: usize,
    carried: usize,
    moved: usize,
    opened: usize,
    rested: usize,
}

impl Lift {
    fn new(floor: usize) -> Self {
        Self {
            floor,
            passengers: Vec::new(),
            direction: None,
            door_seconds_left: 0,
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
        if self.door_seconds_left > 0 {
            self.door_seconds_left -= 1;
        } else if self.should_open(&queues[self.floor]) {
            self.open(second, &mut queues[self.floor], statistics);
        } else {
            self.direction = self.choose_direction(&self.targets(queues));
            self.advance();
        }
    }

    fn should_open(&self, queue: &VecDeque<Person>) -> bool {
        let somebody_leaves = self
            .passengers
            .iter()
            .any(|person| person.goal == self.floor);
        somebody_leaves || (!queue.is_empty() && !self.is_full())
    }

    fn open(&mut self, second: usize, queue: &mut VecDeque<Person>, statistics: &mut Statistics) {
        self.opened += 1;
        self.door_seconds_left = DOOR_SECONDS;

        for person in self
            .passengers
            .extract_if(.., |person| person.goal == self.floor)
        {
            let travel = second - person.arrival;
            self.carried += 1;
            statistics.delivered += 1;
            statistics.total_travel += travel;
            statistics.longest_travel = statistics.longest_travel.max(travel);
        }
        while !self.is_full()
            && let Some(person) = queue.pop_front()
        {
            statistics.longest_wait = statistics.longest_wait.max(second - person.arrival);
            self.passengers.push(person);
        }
    }

    fn targets(&self, queues: &[VecDeque<Person>]) -> Vec<usize> {
        let mut targets: Vec<usize> = self.passengers.iter().map(|person| person.goal).collect();
        if !self.is_full() {
            targets.extend((0..FLOOR_COUNT).filter(|&floor| !queues[floor].is_empty()));
        }
        targets
    }

    fn choose_direction(&self, targets: &[usize]) -> Option<Direction> {
        let nearest = *targets
            .iter()
            .min_by_key(|&&target| (target.abs_diff(self.floor), target))?;
        let Some(direction) = self.direction else {
            return Some(self.direction_to(nearest));
        };
        let has_target_ahead = targets
            .iter()
            .any(|&target| self.direction_to(target) == direction);
        Some(if has_target_ahead {
            direction
        } else {
            direction.reversed()
        })
    }

    fn direction_to(&self, target: usize) -> Direction {
        if target > self.floor {
            Direction::Up
        } else {
            Direction::Down
        }
    }

    fn advance(&mut self) {
        match self.direction {
            Some(Direction::Up) => self.floor += 1,
            Some(Direction::Down) => self.floor -= 1,
            None => {
                self.rested += 1;
                return;
            }
        }
        self.moved += 1;
    }
}

struct House {
    random: Random,
    queues: Vec<VecDeque<Person>>,
    lifts: [Lift; LIFT_STARTS.len()],
    statistics: Statistics,
}

impl House {
    fn new() -> Self {
        Self {
            random: Random::new(),
            queues: (0..FLOOR_COUNT).map(|_| VecDeque::new()).collect(),
            lifts: LIFT_STARTS.map(Lift::new),
            statistics: Statistics::default(),
        }
    }

    fn waiting_count(&self) -> usize {
        self.queues.iter().map(VecDeque::len).sum()
    }

    fn is_empty(&self) -> bool {
        self.waiting_count() == 0 && self.lifts.iter().all(|lift| lift.passengers.is_empty())
    }

    fn maybe_add_person(&mut self, second: usize) {
        if self.random.next(5) != 0 {
            return;
        }
        let floor = self.random.next(FLOOR_COUNT);
        let mut goal = self.random.next(FLOOR_COUNT - 1);
        if goal >= floor {
            goal += 1;
        }
        self.queues[floor].push_back(Person {
            goal,
            arrival: second,
        });
        self.statistics.arrived += 1;
    }

    fn run_second(&mut self, second: usize) {
        if second < ARRIVAL_SECONDS {
            self.maybe_add_person(second);
        }
        for lift in &mut self.lifts {
            lift.act(second, &mut self.queues, &mut self.statistics);
        }
        self.statistics.most_waiting = self.statistics.most_waiting.max(self.waiting_count());
    }

    fn run(&mut self) -> usize {
        let mut seconds = 0;
        while seconds < ARRIVAL_SECONDS || !self.is_empty() {
            self.run_second(seconds);
            seconds += 1;
            if seconds.is_multiple_of(REPORT_INTERVAL) {
                self.print_state(seconds);
            }
        }
        seconds
    }

    fn print_state(&self, seconds: usize) {
        let lifts = self
            .lifts
            .each_ref()
            .map(|lift| format!("{} ({})", lift.floor, lift.passengers.len()))
            .join(", ");
        println!("{seconds}: {lifts}, waiting {}", self.waiting_count());
    }

    fn print_summary(&self, seconds: usize) {
        let statistics = &self.statistics;
        println!("{} {seconds}", statistics.arrived);
        println!(
            "{:.2}",
            statistics.total_travel as f64 / statistics.delivered as f64
        );
        println!(
            "{} {} {}",
            statistics.longest_wait, statistics.longest_travel, statistics.most_waiting
        );
        for (i, lift) in self.lifts.iter().enumerate() {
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
}

fn main() {
    let mut house = House::new();
    let seconds = house.run();
    house.print_summary(seconds);
}
