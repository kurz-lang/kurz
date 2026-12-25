use std::cmp::Reverse;

const NAMES: [&str; 12] = [
    "Adler", "Brook", "Cedar", "Dunes", "Ember", "Frost", "Grove", "Heath", "Islet", "Junco",
    "Knoll", "Larch",
];
const CANDIDATES: usize = NAMES.len();
const SEATS: usize = 5;
const BALLOTS: usize = 30000;
const UNITS_PER_VOTE: u64 = 10000;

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
    first_places: usize,
}

fn make_ballot(random: &mut Random) -> Vec<usize> {
    let mut ballot = Vec::new();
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

fn votes(units: u64) -> String {
    format!(
        "{}.{:04}",
        units / UNITS_PER_VOTE,
        units % UNITS_PER_VOTE
    )
}

fn hold_election(ballots: &[Vec<usize>], quota: u64) -> Vec<usize> {
    let mut values = vec![UNITS_PER_VOTE; ballots.len()];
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

        let leader = running
            .iter()
            .copied()
            .min_by_key(|&c| Reverse(totals[c]))
            .expect("somebody is running");
        let leader_total = totals[leader];
        let (leaving, outcome) = if leader_total >= quota {
            let surplus = leader_total - quota;
            for (choice, value) in choices.iter().zip(&mut values) {
                if *choice == Some(leader) {
                    *value = *value * surplus / leader_total;
                }
            }
            elected.push(leader);
            (leader, "elected")
        } else {
            let last = running
                .iter()
                .copied()
                .min_by_key(|&c| totals[c])
                .expect("somebody is running");
            (last, "out")
        };
        running.retain(|&c| c != leaving);
        println!(
            "round {round}: {} {outcome} with {}, lost {}",
            NAMES[leaving],
            votes(totals[leaving]),
            votes(lost)
        );
    }
    elected
}

fn compare_directly(ballots: &[Vec<usize>]) -> Vec<Standing> {
    let mut preferred = [[0i64; CANDIDATES]; CANDIDATES];
    let mut first_places = [0; CANDIDATES];
    for ballot in ballots {
        first_places[ballot[0]] += 1;
        let mut places = [CANDIDATES; CANDIDATES];
        for (place, &candidate) in ballot.iter().enumerate() {
            places[candidate] = place;
        }
        for a in 0..CANDIDATES {
            for b in 0..CANDIDATES {
                if places[a] < places[b] {
                    preferred[a][b] += 1;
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
                wins: differences.iter().filter(|&&d| d > 0).count(),
                smallest_difference: differences.into_iter().min().unwrap_or(0),
                first_places: first_places[candidate],
            }
        })
        .collect()
}

fn main() {
    let mut random = Random { seed: 42 };
    let ballots: Vec<Vec<usize>> = (0..BALLOTS).map(|_| make_ballot(&mut random)).collect();

    let quota = (BALLOTS / (SEATS + 1) + 1) as u64;
    println!("quota {quota}");
    let elected = hold_election(&ballots, quota * UNITS_PER_VOTE);
    let names: Vec<&str> = elected.iter().map(|&c| NAMES[c]).collect();
    println!("elected: {}", names.join(" "));

    let mut standings = compare_directly(&ballots);
    standings.sort_by_key(|standing| Reverse(standing.wins));
    for standing in standings {
        println!(
            "{:<8}{:>4}{:>8}{:>8}",
            NAMES[standing.candidate],
            standing.wins,
            standing.smallest_difference,
            standing.first_places
        );
    }
}
