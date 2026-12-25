use std::cmp::Reverse;
use std::fmt;

const FOUNDERS: usize = 24;
const YEARS: usize = 28;
const CALVES: usize = 45;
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

impl Parents {
    fn include(&self, animal: usize) -> bool {
        self.father == animal || self.mother == animal
    }
}

struct Animal {
    number: usize,
    male: bool,
    born: usize,
    parents: Option<Parents>,
}

impl fmt::Display for Animal {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{}{}", if self.male { 'M' } else { 'F' }, self.number)
    }
}

fn breed_herd() -> Vec<Animal> {
    let mut random = Random { seed: 42 };
    let mut herd: Vec<Animal> = (0..FOUNDERS)
        .map(|index| Animal {
            number: index + 1,
            male: index % 2 == 0,
            born: 0,
            parents: None,
        })
        .collect();
    for year in 1..=YEARS {
        let (fathers, mothers): (Vec<usize>, Vec<usize>) = (0..herd.len())
            .filter(|&index| herd[index].born + BREEDING_YEARS >= year)
            .partition(|&index| herd[index].male);
        for _ in 0..CALVES {
            let bound = random.next(fathers.len());
            let father = fathers[random.next(bound + 1)];
            let mother = mothers[random.next(mothers.len())];
            herd.push(Animal {
                number: herd.len() + 1,
                male: random.next(2) == 0,
                born: year,
                parents: Some(Parents { father, mother }),
            });
        }
    }
    herd
}

fn relationships(herd: &[Animal]) -> Vec<Vec<f64>> {
    let mut related = vec![vec![0.0; herd.len()]; herd.len()];
    for (index, animal) in herd.iter().enumerate() {
        related[index][index] = 1.0;
        if let Some(Parents { father, mother }) = animal.parents {
            for older in 0..index {
                let value = (related[father][older] + related[mother][older]) / 2.0;
                related[index][older] = value;
                related[older][index] = value;
            }
            related[index][index] += related[father][mother] / 2.0;
        }
    }
    related
}

fn count_descendants(herd: &[Animal], ancestor: usize) -> usize {
    let mut in_family = vec![false; herd.len()];
    in_family[ancestor] = true;
    let mut count = 0;
    for (index, animal) in herd.iter().enumerate().skip(ancestor + 1) {
        if let Some(Parents { father, mother }) = animal.parents
            && (in_family[father] || in_family[mother])
        {
            in_family[index] = true;
            count += 1;
        }
    }
    count
}

fn founder_shares(herd: &[Animal]) -> Vec<[f64; FOUNDERS]> {
    let mut shares: Vec<[f64; FOUNDERS]> = Vec::with_capacity(herd.len());
    for (index, animal) in herd.iter().enumerate() {
        let mut share = [0.0; FOUNDERS];
        match animal.parents {
            None => share[index] = 1.0,
            Some(Parents { father, mother }) => {
                for (founder, part) in share.iter_mut().enumerate() {
                    *part = (shares[father][founder] + shares[mother][founder]) / 2.0;
                }
            }
        }
        shares.push(share);
    }
    shares
}

fn print_years(herd: &[Animal], inbreeding: &[f64]) {
    for first in (1..=YEARS).step_by(4) {
        let last = first + 3;
        let calves: Vec<usize> = (0..herd.len())
            .filter(|&index| (first..=last).contains(&herd[index].born))
            .collect();
        let males = calves.iter().filter(|&&index| herd[index].male).count();
        let sum: f64 = calves.iter().map(|&index| inbreeding[index]).sum();
        let highest = calves
            .iter()
            .map(|&index| inbreeding[index])
            .fold(0.0, f64::max);
        println!(
            "years {first:2}-{last:2}{males:6}{:6}{:9.3}%{:9.3}%",
            calves.len() - males,
            100.0 * sum / calves.len() as f64,
            100.0 * highest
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
    for (index, parents) in calves.into_iter().take(4) {
        println!(
            "{} from {} and {}: {:.3}%",
            herd[index],
            herd[parents.father],
            herd[parents.mother],
            100.0 * inbreeding[index]
        );
    }
}

fn print_most_calves(herd: &[Animal]) {
    let mut calf_counts: Vec<(usize, usize)> = (0..herd.len())
        .map(|index| {
            let calves = herd
                .iter()
                .filter_map(|animal| animal.parents)
                .filter(|parents| parents.include(index))
                .count();
            (index, calves)
        })
        .collect();
    calf_counts.sort_by_key(|&(_, calves)| Reverse(calves));
    for &(index, calves) in calf_counts.iter().take(4) {
        println!(
            "{} born {}: {calves} calves, {} descendants",
            herd[index],
            herd[index].born,
            count_descendants(herd, index)
        );
    }
}

fn print_top_founders(herd: &[Animal]) {
    let shares = founder_shares(herd);
    let last_year = &shares[herd.len() - CALVES..];
    let mut gifts: Vec<(usize, f64)> = (0..FOUNDERS)
        .map(|founder| {
            let sum: f64 = last_year.iter().map(|share| share[founder]).sum();
            (founder, sum / CALVES as f64)
        })
        .collect();
    gifts.sort_by(|(_, a), (_, b)| b.total_cmp(a));
    for &(founder, gift) in gifts.iter().take(5) {
        println!(
            "{} gave {:.3}% of the last year",
            herd[founder],
            100.0 * gift
        );
    }
}

fn main() {
    let herd = breed_herd();
    let related = relationships(&herd);
    let inbreeding: Vec<f64> = (0..herd.len())
        .map(|index| related[index][index] - 1.0)
        .collect();

    println!("animals: {}", herd.len());
    print_years(&herd, &inbreeding);
    print_most_inbred(&herd, &inbreeding);
    print_most_calves(&herd);
    print_top_founders(&herd);

    let first_calf = &herd[herd.len() - CALVES];
    let line = std::iter::successors(Some(first_calf), |animal| {
        animal.parents.map(|parents| &herd[parents.father])
    });
    let names: Vec<String> = line.map(Animal::to_string).collect();
    println!("fathers: {}", names.join(" "));
}
