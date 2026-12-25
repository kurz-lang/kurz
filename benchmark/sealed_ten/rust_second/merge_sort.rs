use std::fmt;

const PEOPLE_COUNT: usize = 20_000;
const TOWNS: [&str; 7] = ["Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon"];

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
    number: usize,
    name: String,
    town: &'static str,
    year: usize,
    points: usize,
}

impl Person {
    fn generate(number: usize, random: &mut Random) -> Self {
        Self {
            number,
            name: (0..4).map(|_| char::from(b'a' + random.next(26) as u8)).collect(),
            town: TOWNS[random.next(TOWNS.len())],
            year: 1950 + random.next(60),
            points: random.next(1000),
        }
    }
}

impl fmt::Display for Person {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{} {} {} {} {}", self.number, self.name, self.town, self.year, self.points)
    }
}

#[derive(Default)]
struct SortCounts {
    comparisons: usize,
    jumps: usize,
}

fn merge<T: Copy>(
    left: &[T],
    right: &[T],
    merged: &mut Vec<T>,
    comes_before: impl Fn(T, T) -> bool,
    counts: &mut SortCounts,
) {
    let mut left_taken = 0;
    let mut right_taken = 0;
    while left_taken < left.len() && right_taken < right.len() {
        counts.comparisons += 1;
        if comes_before(right[right_taken], left[left_taken]) {
            counts.jumps += left.len() - left_taken;
            merged.push(right[right_taken]);
            right_taken += 1;
        } else {
            merged.push(left[left_taken]);
            left_taken += 1;
        }
    }
    merged.extend_from_slice(&left[left_taken..]);
    merged.extend_from_slice(&right[right_taken..]);
}

fn merge_sort<T: Copy>(items: &mut Vec<T>, comes_before: impl Fn(T, T) -> bool) -> SortCounts {
    let mut counts = SortCounts::default();
    let mut width = 1;
    while width < items.len() {
        let mut merged = Vec::with_capacity(items.len());
        for pair in items.chunks(2 * width) {
            let (left, right) = pair.split_at(width.min(pair.len()));
            merge(left, right, &mut merged, &comes_before, &mut counts);
        }
        *items = merged;
        width *= 2;
    }
    counts
}

fn has_more_points(a: &Person, b: &Person) -> bool {
    a.points > b.points
}

fn comes_before_by_town(a: &Person, b: &Person) -> bool {
    a.town
        .cmp(b.town)
        .then_with(|| b.year.cmp(&a.year))
        .then_with(|| a.name.cmp(&b.name))
        .is_lt()
}

fn main() {
    let mut random = Random::new();
    let people: Vec<Person> =
        (1..=PEOPLE_COUNT).map(|number| Person::generate(number, &mut random)).collect();
    let mut sorted: Vec<&Person> = people.iter().collect();

    for comes_before in [has_more_points, comes_before_by_town, has_more_points] {
        let counts = merge_sort(&mut sorted, comes_before);
        println!("{} {}", counts.comparisons, counts.jumps);
        for person in sorted[..4].iter().chain(&sorted[sorted.len() - 2..]) {
            println!("{person}");
        }
    }
}
