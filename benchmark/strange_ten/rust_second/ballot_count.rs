use std::cmp::Reverse;

const NAMES: [&str; 12] = [
    "Adler", "Brook", "Cedar", "Dunes", "Ember", "Frost", "Grove", "Heath", "Islet", "Junco",
    "Knoll", "Larch",
];
const CANDIDATES: usize = NAMES.len();
const SEATS: usize = 5;
const BALLOTS: usize = 30000;
const VOTE: u64 = 10000;

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Standing {
    candidate: usize,
    wins: usize,
    smallest_difference: i64,
    firsts: usize,
}

fn make_ballot(random: &mut Random) -> Vec<usize> {
    let mut ballot: Vec<usize> = Vec::new();
    for _ in 0..1 + random.next(6) {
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

fn format_votes(value: u64) -> String {
    format!("{}.{:04}", value / VOTE, value % VOTE)
}

fn hold_election(ballots: &[Vec<usize>], quota: u64) -> Vec<usize> {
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
            .map(|ballot| ballot.iter().copied().find(|choice| running.contains(choice)))
            .collect();
        let mut totals = [0u64; CANDIDATES];
        let mut lost = 0u64;
        for (choice, value) in choices.iter().zip(&values) {
            match choice {
                Some(candidate) => totals[*candidate] += value,
                None => lost += value,
            }
        }

        let leader = running
            .iter()
            .copied()
            .min_by_key(|&candidate| Reverse(totals[candidate]))
            .expect("somebody is running");
        let (leaving, outcome) = if totals[leader] >= quota {
            let total = totals[leader];
            let surplus = total - quota;
            for (choice, value) in choices.iter().zip(&mut values) {
                if *choice == Some(leader) {
                    *value = *value * surplus / total;
                }
            }
            elected.push(leader);
            (leader, "elected")
        } else {
            let last = running
                .iter()
                .copied()
                .min_by_key(|&candidate| totals[candidate])
                .expect("somebody is running");
            (last, "out")
        };
        running.retain(|&candidate| candidate != leaving);
        println!(
            "round {round}: {} {outcome} with {}, lost {}",
            NAMES[leaving],
            format_votes(totals[leaving]),
            format_votes(lost)
        );
    }
    elected
}

fn compare_directly(ballots: &[Vec<usize>]) -> Vec<Standing> {
    let mut preferred = [[0i64; CANDIDATES]; CANDIDATES];
    let mut firsts = [0; CANDIDATES];
    for ballot in ballots {
        firsts[ballot[0]] += 1;
        for (position, &candidate) in ballot.iter().enumerate() {
            for other in 0..CANDIDATES {
                if !ballot[..=position].contains(&other) {
                    preferred[candidate][other] += 1;
                }
            }
        }
    }
    (0..CANDIDATES)
        .map(|candidate| {
            let differences: Vec<i64> = (0..CANDIDATES)
                .filter(|&other| other != candidate)
                .map(|other| preferred[candidate][other] - preferred[other][candidate])
                .collect();
            Standing {
                candidate,
                wins: differences.iter().filter(|&&difference| difference > 0).count(),
                smallest_difference: differences.into_iter().min().unwrap_or(0),
                firsts: firsts[candidate],
            }
        })
        .collect()
}

fn main() {
    let mut random = Random { seed: 42 };
    let ballots: Vec<Vec<usize>> = (0..BALLOTS).map(|_| make_ballot(&mut random)).collect();
    let quota = (BALLOTS / (SEATS + 1) + 1) as u64;
    println!("quota {quota}");

    let elected = hold_election(&ballots, quota * VOTE);
    let names: Vec<&str> = elected.iter().map(|&candidate| NAMES[candidate]).collect();
    println!("elected: {}", names.join(" "));

    let mut standings = compare_directly(&ballots);
    standings.sort_by_key(|standing| Reverse(standing.wins));
    for standing in standings {
        println!(
            "{:<8}{:>4}{:>8}{:>8}",
            NAMES[standing.candidate],
            standing.wins,
            standing.smallest_difference,
            standing.firsts
        );
    }
}
