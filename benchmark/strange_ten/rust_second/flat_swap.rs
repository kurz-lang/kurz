use std::cmp::Reverse;
use std::collections::BTreeMap;

const TENANTS: usize = 700;

struct Random {
    seed: i64,
}

impl Random {
    fn next(&mut self, limit: i64) -> i64 {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Flat {
    size: i64,
    floor: i64,
    rent: i64,
    district: i64,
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
    size: i64,
    floor: i64,
    district: i64,
}

impl Wish {
    fn random(random: &mut Random) -> Self {
        Wish {
            size: 20 + random.next(100),
            floor: random.next(10),
            district: random.next(6),
        }
    }

    fn mismatch(&self, flat: &Flat) -> i64 {
        let district_penalty = if flat.district == self.district { 0 } else { 60 };
        3 * (flat.size - self.size).abs()
            + 10 * (flat.floor - self.floor).abs()
            + flat.rent / 4
            + district_penalty
    }

    fn preferences(&self, flats: &[Flat]) -> Vec<usize> {
        let mut list: Vec<usize> = (0..flats.len()).collect();
        list.sort_by_key(|&flat| self.mismatch(&flats[flat]));
        list
    }
}

struct Swaps {
    still_there: Vec<usize>,
    rings: Vec<Vec<usize>>,
}

struct Move {
    tenant: usize,
    old_place: usize,
    new_place: usize,
    flat: usize,
}

fn find_rings(present: &[usize], targets: &[usize]) -> Vec<Vec<usize>> {
    let mut visited = vec![false; targets.len()];
    let mut rings = Vec::new();
    for &start in present {
        let mut path = Vec::new();
        let mut tenant = start;
        while !visited[tenant] {
            visited[tenant] = true;
            path.push(tenant);
            tenant = targets[tenant];
        }
        if let Some(ring_start) = path.iter().position(|&member| member == tenant) {
            let mut ring = path.split_off(ring_start);
            let lowest = (0..ring.len())
                .min_by_key(|&index| ring[index])
                .expect("a ring has members");
            ring.rotate_left(lowest);
            rings.push(ring);
        }
    }
    rings
}

fn swap_flats(lists: &[Vec<usize>]) -> Swaps {
    let mut gone = vec![false; lists.len()];
    let mut choices = vec![0; lists.len()];
    let mut targets = vec![0; lists.len()];
    let mut still_there = Vec::new();
    let mut rings = Vec::new();
    loop {
        let present: Vec<usize> = (0..lists.len()).filter(|&tenant| !gone[tenant]).collect();
        if present.is_empty() {
            return Swaps { still_there, rings };
        }
        still_there.push(present.len());
        for &tenant in &present {
            while gone[lists[tenant][choices[tenant]]] {
                choices[tenant] += 1;
            }
            targets[tenant] = lists[tenant][choices[tenant]];
        }
        let new_rings = find_rings(&present, &targets);
        for &tenant in new_rings.iter().flatten() {
            gone[tenant] = true;
        }
        rings.extend(new_rings);
    }
}

fn new_flats(rings: &[Vec<usize>]) -> Vec<usize> {
    let mut flats = vec![0; TENANTS];
    for ring in rings {
        for (&tenant, &flat) in ring.iter().zip(ring.iter().cycle().skip(1)) {
            flats[tenant] = flat;
        }
    }
    flats
}

fn place_of(flat: usize, list: &[usize]) -> usize {
    1 + list
        .iter()
        .position(|&entry| entry == flat)
        .expect("every list has all flats")
}

fn average(places: impl Iterator<Item = usize>) -> f64 {
    places.sum::<usize>() as f64 / TENANTS as f64
}

fn join<T: ToString>(values: impl IntoIterator<Item = T>) -> String {
    let texts: Vec<String> = values.into_iter().map(|value| value.to_string()).collect();
    texts.join(" ")
}

fn main() {
    let mut random = Random { seed: 42 };
    let flats: Vec<Flat> = (0..TENANTS).map(|_| Flat::random(&mut random)).collect();
    let wishes: Vec<Wish> = (0..TENANTS).map(|_| Wish::random(&mut random)).collect();
    let lists: Vec<Vec<usize>> = wishes.iter().map(|wish| wish.preferences(&flats)).collect();

    let Swaps { still_there, rings } = swap_flats(&lists);
    println!("rounds: {}", still_there.len());
    println!(
        "still there before rounds 1 to 8: {}",
        join(still_there.iter().take(8))
    );
    let staying = rings.iter().filter(|ring| ring.len() == 1).count();
    println!("rings: {} tenants who stay: {staying}", rings.len());
    let longest = rings
        .iter()
        .min_by_key(|ring| (Reverse(ring.len()), ring[0]))
        .expect("there are rings");
    println!("longest ring ({}): {}", longest.len(), join(longest));

    let mut moves: Vec<Move> = new_flats(&rings)
        .into_iter()
        .enumerate()
        .map(|(tenant, flat)| Move {
            tenant,
            old_place: place_of(tenant, &lists[tenant]),
            new_place: place_of(flat, &lists[tenant]),
            flat,
        })
        .collect();
    let first_wishes = moves.iter().filter(|m| m.new_place == 1).count();
    let first_ten = moves.iter().filter(|m| m.new_place <= 10).count();
    println!("first wish: {first_wishes}");
    println!("one of the first ten: {first_ten}");
    println!(
        "average place on the list: {:.3} -> {:.3}",
        average(moves.iter().map(|m| m.old_place)),
        average(moves.iter().map(|m| m.new_place))
    );

    moves.sort_by_key(|m| m.new_place as i64 - m.old_place as i64);
    for m in moves.iter().take(5) {
        println!(
            "tenant {}: place {} -> {}, flat {}",
            m.tenant, m.old_place, m.new_place, m.flat
        );
    }

    let mut ring_lengths = BTreeMap::new();
    for ring in &rings {
        *ring_lengths.entry(ring.len()).or_insert(0) += 1;
    }
    let lengths = ring_lengths
        .iter()
        .map(|(length, count)| format!("{length}:{count}"));
    println!("ring lengths: {}", join(lengths));
}
