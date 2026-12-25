use std::cmp::Reverse;
use std::fmt;

const PERSON_COUNT: usize = 20_000;
const NAME_LENGTH: usize = 4;
const TOWNS: [&str; 7] = [
    "Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon",
];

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
            name: (0..NAME_LENGTH)
                .map(|_| char::from(b'a' + random.next(26) as u8))
                .collect(),
            town: TOWNS[random.next(TOWNS.len())],
            year: 1950 + random.next(60),
            points: random.next(1000),
        }
    }
}

impl fmt::Display for Person {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(
            f,
            "{} {} {} {} {}",
            self.number, self.name, self.town, self.year, self.points
        )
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
    let (mut l, mut r) = (0, 0);
    while l < left.len() && r < right.len() {
        counts.comparisons += 1;
        if comes_before(right[r], left[l]) {
            merged.push(right[r]);
            r += 1;
            counts.jumps += left.len() - l;
        } else {
            merged.push(left[l]);
            l += 1;
        }
    }
    merged.extend_from_slice(&left[l..]);
    merged.extend_from_slice(&right[r..]);
}

fn merge_sort<T: Copy>(items: &mut Vec<T>, comes_before: impl Fn(T, T) -> bool) -> SortCounts {
    let mut counts = SortCounts::default();
    let mut merged = Vec::with_capacity(items.len());
    let mut width = 1;
    while width < items.len() {
        merged.clear();
        for pair in items.chunks(2 * width) {
            let (left, right) = pair.split_at(width.min(pair.len()));
            merge(left, right, &mut merged, &comes_before, &mut counts);
        }
        std::mem::swap(items, &mut merged);
        width *= 2;
    }
    counts
}

fn more_points(a: &Person, b: &Person) -> bool {
    a.points > b.points
}

fn earlier_by_town_year_name(a: &Person, b: &Person) -> bool {
    let key = |person: &Person| (person.town, Reverse(person.year));
    key(a)
        .cmp(&key(b))
        .then_with(|| a.name.cmp(&b.name))
        .is_lt()
}

fn print_result(counts: &SortCounts, people: &[&Person]) {
    println!("{} {}", counts.comparisons, counts.jumps);
    for person in people[..4].iter().chain(&people[people.len() - 2..]) {
        println!("{person}");
    }
}

fn main() {
    let mut random = Random::new();
    let everyone: Vec<Person> = (1..=PERSON_COUNT)
        .map(|number| Person::generate(number, &mut random))
        .collect();
    let mut people: Vec<&Person> = everyone.iter().collect();

    for comes_before in [more_points, earlier_by_town_year_name, more_points] {
        let counts = merge_sort(&mut people, comes_before);
        print_result(&counts, &people);
    }
}
