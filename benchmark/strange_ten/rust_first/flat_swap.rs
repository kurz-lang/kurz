use std::cmp::Reverse;
use std::collections::BTreeMap;

const TENANTS: usize = 700;

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Flat {
    size: usize,
    floor: usize,
    rent: usize,
    district: usize,
}

impl Flat {
    fn random(random: &mut Random) -> Self {
        let size = 20 + random.next(100);
        Flat {
            size,
            floor: random.next(10),
            rent: 5 * size + random.next(300),
            district: random.next(6),
        }
    }
}

struct Wish {
    size: usize,
    floor: usize,
    district: usize,
}

impl Wish {
    fn random(random: &mut Random) -> Self {
        Wish {
            size: 20 + random.next(100),
            floor: random.next(10),
            district: random.next(6),
        }
    }

    fn mismatch(&self, flat: &Flat) -> usize {
        let district_penalty = if flat.district == self.district { 0 } else { 60 };
        3 * flat.size.abs_diff(self.size)
            + 10 * flat.floor.abs_diff(self.floor)
            + flat.rent / 4
            + district_penalty
    }

    fn rank(&self, flats: &[Flat]) -> Vec<usize> {
        let mut ranking: Vec<usize> = (0..flats.len()).collect();
        ranking.sort_by_cached_key(|&flat| self.mismatch(&flats[flat]));
        ranking
    }
}

struct Swaps {
    remaining_before_round: Vec<usize>,
    rings: Vec<Vec<usize>>,
}

fn find_rings(targets: &[Option<usize>]) -> Vec<Vec<usize>> {
    let mut rings = Vec::new();
    let mut visited_from = vec![None; targets.len()];
    for start in 0..targets.len() {
        let mut path = Vec::new();
        let mut tenant = start;
        while let Some(target) = targets[tenant]
            && visited_from[tenant].is_none()
        {
            visited_from[tenant] = Some(start);
            path.push(tenant);
            tenant = target;
        }
        if visited_from[tenant] == Some(start)
            && let Some(ring_start) = path.iter().position(|&t| t == tenant)
        {
            let mut ring = path.split_off(ring_start);
            let lowest = (0..ring.len()).min_by_key(|&i| ring[i]).unwrap_or(0);
            ring.rotate_left(lowest);
            rings.push(ring);
        }
    }
    rings
}

fn swap_flats(rankings: &[Vec<usize>]) -> Swaps {
    let mut present = vec![true; TENANTS];
    let mut remaining = TENANTS;
    let mut swaps = Swaps {
        remaining_before_round: Vec::new(),
        rings: Vec::new(),
    };
    while remaining > 0 {
        swaps.remaining_before_round.push(remaining);
        let targets: Vec<Option<usize>> = rankings
            .iter()
            .enumerate()
            .map(|(tenant, ranking)| {
                present[tenant]
                    .then(|| ranking.iter().copied().find(|&flat| present[flat]))
                    .flatten()
            })
            .collect();
        for ring in find_rings(&targets) {
            for &tenant in &ring {
                present[tenant] = false;
            }
            remaining -= ring.len();
            swaps.rings.push(ring);
        }
    }
    swaps
}

fn place_of(ranking: &[usize], flat: usize) -> usize {
    ranking
        .iter()
        .position(|&f| f == flat)
        .map(|index| index + 1)
        .expect("every flat is on every list")
}

fn average(places: &[usize]) -> f64 {
    places.iter().sum::<usize>() as f64 / places.len() as f64
}

fn join<T: ToString>(values: impl IntoIterator<Item = T>) -> String {
    let texts: Vec<String> = values.into_iter().map(|value| value.to_string()).collect();
    texts.join(" ")
}

fn main() {
    let mut random = Random { seed: 42 };
    let flats: Vec<Flat> = (0..TENANTS).map(|_| Flat::random(&mut random)).collect();
    let rankings: Vec<Vec<usize>> = (0..TENANTS)
        .map(|_| Wish::random(&mut random).rank(&flats))
        .collect();

    let Swaps {
        remaining_before_round,
        rings,
    } = swap_flats(&rankings);

    let mut new_flats = vec![0; TENANTS];
    for ring in &rings {
        for (&tenant, &flat) in ring.iter().zip(ring.iter().cycle().skip(1)) {
            new_flats[tenant] = flat;
        }
    }
    let old_places: Vec<usize> = (0..TENANTS).map(|t| place_of(&rankings[t], t)).collect();
    let new_places: Vec<usize> = (0..TENANTS)
        .map(|t| place_of(&rankings[t], new_flats[t]))
        .collect();

    println!("rounds: {}", remaining_before_round.len());
    println!(
        "still there before rounds 1 to 8: {}",
        join(remaining_before_round.iter().take(8))
    );
    let staying = rings.iter().filter(|ring| ring.len() == 1).count();
    println!("rings: {} tenants who stay: {staying}", rings.len());
    if let Some(longest) = rings.iter().min_by_key(|ring| (Reverse(ring.len()), ring[0])) {
        println!("longest ring ({}): {}", longest.len(), join(longest));
    }
    println!(
        "first wish: {}",
        new_places.iter().filter(|&&place| place == 1).count()
    );
    println!(
        "one of the first ten: {}",
        new_places.iter().filter(|&&place| place <= 10).count()
    );
    println!(
        "average place on the list: {:.3} -> {:.3}",
        average(&old_places),
        average(&new_places)
    );

    let mut winners: Vec<usize> = (0..TENANTS).collect();
    winners.sort_by_key(|&t| Reverse(old_places[t] - new_places[t]));
    for &tenant in winners.iter().take(5) {
        println!(
            "tenant {tenant}: place {} -> {}, flat {}",
            old_places[tenant], new_places[tenant], new_flats[tenant]
        );
    }

    let mut length_counts: BTreeMap<usize, usize> = BTreeMap::new();
    for ring in &rings {
        *length_counts.entry(ring.len()).or_default() += 1;
    }
    let lengths = length_counts
        .iter()
        .map(|(length, count)| format!("{length}:{count}"));
    println!("ring lengths: {}", join(lengths));
}
