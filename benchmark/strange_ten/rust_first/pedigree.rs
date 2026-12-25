use std::cmp::Reverse;
use std::fmt;

const FOUNDERS: usize = 24;
const LAST_YEAR: usize = 28;
const CALVES_PER_YEAR: usize = 45;
const BREEDING_YEARS: usize = 4;

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

#[derive(Clone, Copy)]
struct Parents {
    father: usize,
    mother: usize,
}

struct Animal {
    number: usize,
    year: usize,
    male: bool,
    parents: Option<Parents>,
}

impl Animal {
    fn is_child_of(&self, index: usize) -> bool {
        self.parents
            .is_some_and(|p| p.father == index || p.mother == index)
    }
}

impl fmt::Display for Animal {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        let letter = if self.male { 'M' } else { 'F' };
        write!(f, "{letter}{}", self.number)
    }
}

fn breed_herd(random: &mut Random) -> Vec<Animal> {
    let mut herd: Vec<Animal> = (0..FOUNDERS)
        .map(|index| Animal {
            number: index + 1,
            year: 0,
            male: index % 2 == 0,
            parents: None,
        })
        .collect();
    for year in 1..=LAST_YEAR {
        let oldest_year = year.saturating_sub(BREEDING_YEARS);
        let (fathers, mothers): (Vec<usize>, Vec<usize>) = (0..herd.len())
            .filter(|&index| herd[index].year >= oldest_year)
            .partition(|&index| herd[index].male);
        for _ in 0..CALVES_PER_YEAR {
            let limit = random.next(fathers.len()) + 1;
            let father = fathers[random.next(limit)];
            let mother = mothers[random.next(mothers.len())];
            herd.push(Animal {
                number: herd.len() + 1,
                year,
                male: random.next(2) == 0,
                parents: Some(Parents { father, mother }),
            });
        }
    }
    herd
}

fn relationships(herd: &[Animal]) -> Vec<Vec<f64>> {
    let mut related = vec![vec![0.0; herd.len()]; herd.len()];
    for (i, animal) in herd.iter().enumerate() {
        let Some(Parents { father, mother }) = animal.parents else {
            related[i][i] = 1.0;
            continue;
        };
        for j in 0..i {
            let value = (related[father][j] + related[mother][j]) / 2.0;
            related[i][j] = value;
            related[j][i] = value;
        }
        related[i][i] = 1.0 + related[father][mother] / 2.0;
    }
    related
}

fn count_descendants(herd: &[Animal], ancestor: usize) -> usize {
    let mut descends = vec![false; herd.len()];
    for (index, animal) in herd.iter().enumerate() {
        descends[index] = animal.is_child_of(ancestor)
            || animal
                .parents
                .is_some_and(|p| descends[p.father] || descends[p.mother]);
    }
    descends.iter().filter(|&&d| d).count()
}

fn blood_shares(herd: &[Animal]) -> Vec<[f64; FOUNDERS]> {
    let mut shares: Vec<[f64; FOUNDERS]> = Vec::with_capacity(herd.len());
    for (index, animal) in herd.iter().enumerate() {
        let share = match animal.parents {
            Some(Parents { father, mother }) => std::array::from_fn(|founder| {
                (shares[father][founder] + shares[mother][founder]) / 2.0
            }),
            None => std::array::from_fn(|founder| if founder == index { 1.0 } else { 0.0 }),
        };
        shares.push(share);
    }
    shares
}

fn print_periods(herd: &[Animal], inbreeding: &[f64]) {
    for first_year in (1..=LAST_YEAR).step_by(4) {
        let last_year = first_year + 3;
        let calves: Vec<usize> = (0..herd.len())
            .filter(|&index| (first_year..=last_year).contains(&herd[index].year))
            .collect();
        let males = calves.iter().filter(|&&index| herd[index].male).count();
        let total: f64 = calves.iter().map(|&index| inbreeding[index]).sum();
        let highest = calves
            .iter()
            .map(|&index| inbreeding[index])
            .fold(0.0, f64::max);
        println!(
            "years {first_year:>2}-{last_year:>2}{males:>6}{:>6}{:>9.3}%{:>9.3}%",
            calves.len() - males,
            total / calves.len() as f64 * 100.0,
            highest * 100.0
        );
    }
}

fn print_most_inbred(herd: &[Animal], inbreeding: &[f64]) {
    let mut calves: Vec<(usize, Parents)> = herd
        .iter()
        .enumerate()
        .filter_map(|(index, animal)| Some((index, animal.parents?)))
        .collect();
    calves.sort_by(|(a, _), (b, _)| inbreeding[*b].total_cmp(&inbreeding[*a]));
    for &(index, Parents { father, mother }) in calves.iter().take(4) {
        println!(
            "{} from {} and {}: {:.3}%",
            herd[index],
            herd[father],
            herd[mother],
            inbreeding[index] * 100.0
        );
    }
}

fn print_most_fertile(herd: &[Animal]) {
    let mut calf_counts = vec![0; herd.len()];
    for parents in herd.iter().filter_map(|animal| animal.parents) {
        calf_counts[parents.father] += 1;
        calf_counts[parents.mother] += 1;
    }
    let mut by_calves: Vec<usize> = (0..herd.len()).collect();
    by_calves.sort_by_key(|&index| Reverse(calf_counts[index]));
    for &index in by_calves.iter().take(4) {
        println!(
            "{} born {}: {} calves, {} descendants",
            herd[index],
            herd[index].year,
            calf_counts[index],
            count_descendants(herd, index)
        );
    }
}

fn print_top_founders(herd: &[Animal]) {
    let shares = blood_shares(herd);
    let last_calves = &shares[herd.len() - CALVES_PER_YEAR..];
    let mut gifts: Vec<(usize, f64)> = (0..FOUNDERS)
        .map(|founder| {
            let total: f64 = last_calves.iter().map(|share| share[founder]).sum();
            (founder, total / CALVES_PER_YEAR as f64)
        })
        .collect();
    gifts.sort_by(|(_, a), (_, b)| b.total_cmp(a));
    for (founder, gift) in gifts.iter().take(5) {
        println!(
            "{} gave {:.3}% of the last year",
            herd[*founder],
            gift * 100.0
        );
    }
}

fn main() {
    let mut random = Random { seed: 42 };
    let herd = breed_herd(&mut random);
    let related = relationships(&herd);
    let inbreeding: Vec<f64> = (0..herd.len()).map(|i| related[i][i] - 1.0).collect();

    println!("animals: {}", herd.len());
    print_periods(&herd, &inbreeding);
    print_most_inbred(&herd, &inbreeding);
    print_most_fertile(&herd);
    print_top_founders(&herd);

    let first_of_last_year = &herd[herd.len() - CALVES_PER_YEAR];
    let fathers: Vec<String> = std::iter::successors(Some(first_of_last_year), |animal| {
        animal.parents.map(|p| &herd[p.father])
    })
    .map(Animal::to_string)
    .collect();
    println!("fathers: {}", fathers.join(" "));
}
