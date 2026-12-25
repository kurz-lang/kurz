use std::cmp::Reverse;

const NAMES: [&str; 12] = [
    "Adler", "Brook", "Cedar", "Dunes", "Ember", "Frost", "Grove", "Heath", "Islet", "Junco",
    "Knoll", "Larch",
];
const CANDIDATES: usize = NAMES.len();
const SEATS: usize = 5;
const BALLOTS: usize = 30000;
const VOTE: usize = 10000;

type Ballot = Vec<usize>;

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Comparison {
    candidate: usize,
    wins: usize,
    smallest_difference: i64,
    firsts: usize,
}

fn make_ballot(random: &mut Random) -> Ballot {
    let mut ballot = Vec::new();
    for _ in 0..=random.next(6) {
        let a = random.next(CANDIDATES);
        let b = random.next(CANDIDATES);
        let mut choice = a.min(b);
        if let Some(last) = ballot.last()
            && random.next(2) == 0
        {
            choice = (last + 4) % CANDIDATES;
        }
        if !ballot.contains(&choice) {
            ballot.push(choice);
        }
    }
    ballot
}

fn in_votes(value: usize) -> String {
    format!("{}.{:04}", value / VOTE, value % VOTE)
}

fn hold_election(ballots: &[Ballot], quota: usize) -> Vec<usize> {
    let mut values = vec![VOTE; ballots.len()];
    let mut running: Vec<usize> = (0..CANDIDATES).collect();
    let mut elected = Vec::new();
    let mut round = 0;
    while elected.len() < SEATS {
        round += 1;
        if running.len() == SEATS - elected.len() {
            for &candidate in &running {
                println!("round {round}: {} elected without a count", NAMES[candidate]);
            }
            elected.append(&mut running);
            break;
        }

        let choices: Vec<Option<usize>> = ballots
            .iter()
            .map(|ballot| ballot.iter().copied().find(|c| running.contains(c)))
            .collect();
        let mut totals = [0; CANDIDATES];
        let mut lost = 0;
        for (choice, value) in choices.iter().zip(&values) {
            match choice {
                Some(candidate) => totals[*candidate] += value,
                None => lost += value,
            }
        }

        let most = *running
            .iter()
            .min_by_key(|&&c| Reverse(totals[c]))
            .expect("somebody is running");
        let least = *running
            .iter()
            .min_by_key(|&&c| totals[c])
            .expect("somebody is running");
        let total = totals[most];
        let (leaving, outcome) = if total >= quota {
            let surplus = total - quota;
            for (choice, value) in choices.iter().zip(&mut values) {
                if *choice == Some(most) {
                    *value = *value * surplus / total;
                }
            }
            elected.push(most);
            (most, "elected")
        } else {
            (least, "out")
        };
        running.retain(|&candidate| candidate != leaving);
        println!(
            "round {round}: {} {outcome} with {}, lost {}",
            NAMES[leaving],
            in_votes(totals[leaving]),
            in_votes(lost)
        );
    }
    elected
}

fn count_preferences(ballots: &[Ballot]) -> [[i64; CANDIDATES]; CANDIDATES] {
    let mut preferences = [[0; CANDIDATES]; CANDIDATES];
    for ballot in ballots {
        for (place, &better) in ballot.iter().enumerate() {
            for (worse, count) in preferences[better].iter_mut().enumerate() {
                if !ballot[..=place].contains(&worse) {
                    *count += 1;
                }
            }
        }
    }
    preferences
}

fn compare_candidates(ballots: &[Ballot]) -> Vec<Comparison> {
    let preferences = count_preferences(ballots);
    let mut comparisons: Vec<Comparison> = (0..CANDIDATES)
        .map(|candidate| {
            let differences: Vec<i64> = (0..CANDIDATES)
                .filter(|&other| other != candidate)
                .map(|other| preferences[candidate][other] - preferences[other][candidate])
                .collect();
            Comparison {
                candidate,
                wins: differences.iter().filter(|&&d| d > 0).count(),
                smallest_difference: differences.into_iter().min().expect("there are others"),
                firsts: ballots.iter().filter(|b| b[0] == candidate).count(),
            }
        })
        .collect();
    comparisons.sort_by_key(|comparison| Reverse(comparison.wins));
    comparisons
}

fn main() {
    let mut random = Random { seed: 42 };
    let ballots: Vec<Ballot> = (0..BALLOTS).map(|_| make_ballot(&mut random)).collect();
    let quota = BALLOTS / (SEATS + 1) + 1;
    println!("quota {quota}");

    let elected = hold_election(&ballots, quota * VOTE);
    let names: Vec<&str> = elected.iter().map(|&candidate| NAMES[candidate]).collect();
    println!("elected: {}", names.join(" "));

    for comparison in compare_candidates(&ballots) {
        println!(
            "{:<8}{:4}{:8}{:8}",
            NAMES[comparison.candidate],
            comparison.wins,
            comparison.smallest_difference,
            comparison.firsts
        );
    }
}
