use std::cmp::Reverse;
use std::fmt;

const PERSON_COUNT: usize = 20000;
const TOWNS: [&str; 7] = ["Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon"];
const ALPHABET: &[u8] = b"abcdefghijklmnopqrstuvwxyz";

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
    fn new(number: usize, random: &mut Random) -> Self {
        Self {
            number,
            name: (0..4).map(|_| char::from(ALPHABET[random.next(ALPHABET.len())])).collect(),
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
struct Effort {
    comparisons: usize,
    jumps: usize,
}

fn merge<T: Copy>(
    mut left: &[T],
    mut right: &[T],
    merged: &mut Vec<T>,
    comes_before: impl Fn(T, T) -> bool,
    effort: &mut Effort,
) {
    while let ([first_left, rest_left @ ..], [first_right, rest_right @ ..]) = (left, right) {
        effort.comparisons += 1;
        if comes_before(*first_right, *first_left) {
            effort.jumps += left.len();
            merged.push(*first_right);
            right = rest_right;
        } else {
            merged.push(*first_left);
            left = rest_left;
        }
    }
    merged.extend_from_slice(left);
    merged.extend_from_slice(right);
}

fn merge_sort<T: Copy>(items: &mut Vec<T>, comes_before: impl Fn(T, T) -> bool) -> Effort {
    let mut effort = Effort::default();
    let mut merged = Vec::with_capacity(items.len());
    let mut width = 1;
    while width < items.len() {
        merged.clear();
        for pair in items.chunks(2 * width) {
            let (left, right) = pair.split_at(width.min(pair.len()));
            merge(left, right, &mut merged, &comes_before, &mut effort);
        }
        std::mem::swap(items, &mut merged);
        width *= 2;
    }
    effort
}

fn has_more_points(a: &Person, b: &Person) -> bool {
    a.points > b.points
}

fn is_before_by_town_year_name(a: &Person, b: &Person) -> bool {
    (a.town, Reverse(a.year), &a.name) < (b.town, Reverse(b.year), &b.name)
}

fn print_result(effort: &Effort, people: &[&Person]) {
    println!("{} {}", effort.comparisons, effort.jumps);
    for person in people[..4].iter().chain(&people[people.len() - 2..]) {
        println!("{person}");
    }
}

fn main() {
    let mut random = Random::new();
    let people: Vec<Person> = (1..=PERSON_COUNT)
        .map(|number| Person::new(number, &mut random))
        .collect();
    let mut sorted: Vec<&Person> = people.iter().collect();

    for comes_before in [has_more_points, is_before_by_town_year_name, has_more_points] {
        let effort = merge_sort(&mut sorted, comes_before);
        print_result(&effort, &sorted);
    }
}
