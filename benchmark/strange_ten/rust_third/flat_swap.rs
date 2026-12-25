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
        let district = if flat.district == self.district { 0 } else { 60 };
        3 * flat.size.abs_diff(self.size)
            + 10 * flat.floor.abs_diff(self.floor)
            + flat.rent / 4
            + district
    }

    fn rank(&self, flats: &[Flat]) -> Vec<usize> {
        let mut ranking: Vec<usize> = (0..flats.len()).collect();
        ranking.sort_by_key(|&flat| self.mismatch(&flats[flat]));
        ranking
    }
}

struct Swaps {
    still_there: Vec<usize>,
    rings: Vec<Vec<usize>>,
}

fn find_rings(tenants: &[usize], targets: &[usize]) -> Vec<Vec<usize>> {
    let mut walk_of = vec![None; TENANTS];
    let mut rings = Vec::new();
    for &start in tenants {
        let mut tenant = start;
        while walk_of[tenant].is_none() {
            walk_of[tenant] = Some(start);
            tenant = targets[tenant];
        }
        if walk_of[tenant] != Some(start) {
            continue;
        }
        let mut ring = vec![tenant];
        let mut next = targets[tenant];
        while next != tenant {
            ring.push(next);
            next = targets[next];
        }
        let lowest = (0..ring.len())
            .min_by_key(|&index| ring[index])
            .expect("a ring has tenants");
        ring.rotate_left(lowest);
        rings.push(ring);
    }
    rings
}

fn swap_flats(rankings: &[Vec<usize>]) -> Swaps {
    let mut there = vec![true; TENANTS];
    let mut tenants: Vec<usize> = (0..TENANTS).collect();
    let mut targets = vec![0; TENANTS];
    let mut swaps = Swaps {
        still_there: Vec::new(),
        rings: Vec::new(),
    };
    while !tenants.is_empty() {
        swaps.still_there.push(tenants.len());
        for &tenant in &tenants {
            targets[tenant] = *rankings[tenant]
                .iter()
                .find(|&&flat| there[flat])
                .expect("the own flat is still there");
        }
        let rings = find_rings(&tenants, &targets);
        for &tenant in rings.iter().flatten() {
            there[tenant] = false;
        }
        tenants.retain(|&tenant| there[tenant]);
        swaps.rings.extend(rings);
    }
    swaps
}

struct Move {
    tenant: usize,
    flat: usize,
    old_place: usize,
    new_place: usize,
}

fn moves_of(rings: &[Vec<usize>], rankings: &[Vec<usize>]) -> Vec<Move> {
    let place = |tenant: usize, flat: usize| {
        1 + rankings[tenant]
            .iter()
            .position(|&other| other == flat)
            .expect("every flat is on the list")
    };
    let mut moves: Vec<Move> = rings
        .iter()
        .flat_map(|ring| ring.iter().zip(ring.iter().cycle().skip(1)))
        .map(|(&tenant, &flat)| Move {
            tenant,
            flat,
            old_place: place(tenant, tenant),
            new_place: place(tenant, flat),
        })
        .collect();
    moves.sort_by_key(|m| m.tenant);
    moves
}

fn join<T: ToString>(values: &[T]) -> String {
    let texts: Vec<String> = values.iter().map(T::to_string).collect();
    texts.join(" ")
}

fn average(places: impl Iterator<Item = usize>) -> f64 {
    places.sum::<usize>() as f64 / TENANTS as f64
}

fn main() {
    let mut random = Random { seed: 42 };
    let flats: Vec<Flat> = (0..TENANTS).map(|_| Flat::random(&mut random)).collect();
    let rankings: Vec<Vec<usize>> = (0..TENANTS)
        .map(|_| Wish::random(&mut random).rank(&flats))
        .collect();

    let Swaps { still_there, rings } = swap_flats(&rankings);
    println!("rounds: {}", still_there.len());
    println!(
        "still there before rounds 1 to 8: {}",
        join(&still_there[..still_there.len().min(8)])
    );
    println!(
        "rings: {} tenants who stay: {}",
        rings.len(),
        rings.iter().filter(|ring| ring.len() == 1).count()
    );
    let longest = rings
        .iter()
        .min_by_key(|ring| (Reverse(ring.len()), ring[0]))
        .expect("there are rings");
    println!("longest ring ({}): {}", longest.len(), join(longest));

    let mut moves = moves_of(&rings, &rankings);
    let within = |limit: usize| moves.iter().filter(|m| m.new_place <= limit).count();
    println!("first wish: {}", within(1));
    println!("one of the first ten: {}", within(10));
    println!(
        "average place on the list: {:.3} -> {:.3}",
        average(moves.iter().map(|m| m.old_place)),
        average(moves.iter().map(|m| m.new_place))
    );

    moves.sort_by_key(|m| Reverse(m.old_place as i64 - m.new_place as i64));
    for m in moves.iter().take(5) {
        println!(
            "tenant {}: place {} -> {}, flat {}",
            m.tenant, m.old_place, m.new_place, m.flat
        );
    }

    let mut lengths: BTreeMap<usize, usize> = BTreeMap::new();
    for ring in &rings {
        *lengths.entry(ring.len()).or_default() += 1;
    }
    let lengths: Vec<String> = lengths
        .iter()
        .map(|(length, count)| format!("{length}:{count}"))
        .collect();
    println!("ring lengths: {}", lengths.join(" "));
}
