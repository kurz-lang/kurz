use std::cmp::Reverse;
use std::fmt;

const FOUNDERS: usize = 24;
const YEARS: usize = 28;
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

#[derive(Clone, Copy, PartialEq)]
enum Sex {
    Male,
    Female,
}

#[derive(Clone, Copy)]
struct Parents {
    father: usize,
    mother: usize,
}

impl Parents {
    fn include(self, animal: usize) -> bool {
        self.father == animal || self.mother == animal
    }
}

struct Animal {
    index: usize,
    sex: Sex,
    year: usize,
    parents: Option<Parents>,
}

impl fmt::Display for Animal {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        let letter = match self.sex {
            Sex::Male => 'M',
            Sex::Female => 'F',
        };
        write!(f, "{letter}{}", self.index + 1)
    }
}

fn possible_parents(herd: &[Animal], sex: Sex, year: usize) -> Vec<usize> {
    let birth_years = year.saturating_sub(BREEDING_YEARS)..year;
    herd.iter()
        .filter(|animal| animal.sex == sex && birth_years.contains(&animal.year))
        .map(|animal| animal.index)
        .collect()
}

fn breed_herd(random: &mut Random) -> Vec<Animal> {
    let mut herd: Vec<Animal> = (0..FOUNDERS)
        .map(|index| Animal {
            index,
            sex: if index % 2 == 0 { Sex::Male } else { Sex::Female },
            year: 0,
            parents: None,
        })
        .collect();
    for year in 1..=YEARS {
        let fathers = possible_parents(&herd, Sex::Male, year);
        let mothers = possible_parents(&herd, Sex::Female, year);
        for _ in 0..CALVES_PER_YEAR {
            let last_choice = random.next(fathers.len());
            let father = fathers[random.next(last_choice + 1)];
            let mother = mothers[random.next(mothers.len())];
            let sex = if random.next(2) == 0 { Sex::Male } else { Sex::Female };
            herd.push(Animal {
                index: herd.len(),
                sex,
                year,
                parents: Some(Parents { father, mother }),
            });
        }
    }
    herd
}

fn relationships(herd: &[Animal]) -> Vec<Vec<f64>> {
    let mut related = vec![vec![0.0; herd.len()]; herd.len()];
    for animal in herd {
        let i = animal.index;
        related[i][i] = 1.0;
        if let Some(Parents { father, mother }) = animal.parents {
            for j in 0..i {
                let value = (related[father][j] + related[mother][j]) / 2.0;
                related[i][j] = value;
                related[j][i] = value;
            }
            related[i][i] += related[father][mother] / 2.0;
        }
    }
    related
}

fn count_descendants(herd: &[Animal], ancestor: usize) -> usize {
    let mut descends = vec![false; herd.len()];
    descends[ancestor] = true;
    for animal in &herd[ancestor + 1..] {
        if let Some(Parents { father, mother }) = animal.parents {
            descends[animal.index] = descends[father] || descends[mother];
        }
    }
    descends.iter().filter(|&&descends| descends).count() - 1
}

fn founder_shares(herd: &[Animal]) -> Vec<[f64; FOUNDERS]> {
    let mut shares: Vec<[f64; FOUNDERS]> = Vec::with_capacity(herd.len());
    for animal in herd {
        let mut share = [0.0; FOUNDERS];
        match animal.parents {
            Some(Parents { father, mother }) => {
                for (founder, part) in share.iter_mut().enumerate() {
                    *part = (shares[father][founder] + shares[mother][founder]) / 2.0;
                }
            }
            None => share[animal.index] = 1.0,
        }
        shares.push(share);
    }
    shares
}

fn print_periods(herd: &[Animal], inbreeding: &[f64]) {
    for first_year in (1..=YEARS).step_by(4) {
        let last_year = first_year + 3;
        let calves: Vec<&Animal> = herd
            .iter()
            .filter(|animal| (first_year..=last_year).contains(&animal.year))
            .collect();
        let males = calves.iter().filter(|calf| calf.sex == Sex::Male).count();
        let females = calves.len() - males;
        let percentages = calves.iter().map(|calf| inbreeding[calf.index] * 100.0);
        let average = percentages.clone().sum::<f64>() / calves.len() as f64;
        let highest = percentages.fold(0.0, f64::max);
        println!(
            "years {first_year:>2}-{last_year:>2}{males:>6}{females:>6}{average:>9.3}%{highest:>9.3}%"
        );
    }
}

fn print_most_inbred(herd: &[Animal], inbreeding: &[f64]) {
    let mut calves: Vec<(&Animal, Parents)> = herd
        .iter()
        .filter_map(|animal| animal.parents.map(|parents| (animal, parents)))
        .collect();
    calves.sort_by(|(a, _), (b, _)| inbreeding[b.index].total_cmp(&inbreeding[a.index]));
    for (calf, parents) in calves.into_iter().take(4) {
        println!(
            "{calf} from {} and {}: {:.3}%",
            herd[parents.father],
            herd[parents.mother],
            inbreeding[calf.index] * 100.0
        );
    }
}

fn print_most_calves(herd: &[Animal]) {
    let mut ranking: Vec<(&Animal, usize)> = herd
        .iter()
        .map(|animal| {
            let calves = herd
                .iter()
                .filter_map(|calf| calf.parents)
                .filter(|parents| parents.include(animal.index))
                .count();
            (animal, calves)
        })
        .collect();
    ranking.sort_by_key(|&(_, calves)| Reverse(calves));
    for (animal, calves) in ranking.into_iter().take(4) {
        println!(
            "{animal} born {}: {calves} calves, {} descendants",
            animal.year,
            count_descendants(herd, animal.index)
        );
    }
}

fn print_founder_gifts(herd: &[Animal]) {
    let shares = founder_shares(herd);
    let last_shares = &shares[herd.len() - CALVES_PER_YEAR..];
    let mut gifts: Vec<(&Animal, f64)> = herd[..FOUNDERS]
        .iter()
        .map(|founder| {
            let total: f64 = last_shares.iter().map(|share| share[founder.index]).sum();
            (founder, total / CALVES_PER_YEAR as f64)
        })
        .collect();
    gifts.sort_by(|(_, a), (_, b)| b.total_cmp(a));
    for (founder, gift) in gifts.into_iter().take(5) {
        println!("{founder} gave {:.3}% of the last year", gift * 100.0);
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
    print_most_calves(&herd);
    print_founder_gifts(&herd);

    let first_calf = &herd[herd.len() - CALVES_PER_YEAR];
    let line: Vec<String> = std::iter::successors(Some(first_calf), |animal| {
        animal.parents.map(|parents| &herd[parents.father])
    })
    .map(Animal::to_string)
    .collect();
    println!("fathers: {}", line.join(" "));
}
