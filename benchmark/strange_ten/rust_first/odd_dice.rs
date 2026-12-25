use std::cmp::Ordering;

const FACES: usize = 6;
const TARGET_SUM: u32 = 30;

type Die = [u32; FACES];

fn collect_dice(faces: &mut Vec<u32>, dice: &mut Vec<Die>) {
    if let Ok(die) = Die::try_from(faces.as_slice()) {
        if die.iter().sum::<u32>() == TARGET_SUM {
            dice.push(die);
        }
        return;
    }
    let smallest = faces.last().copied().unwrap_or(1);
    for face in smallest..=9 {
        faces.push(face);
        collect_dice(faces, dice);
        faces.pop();
    }
}

fn margin(a: &Die, b: &Die) -> i32 {
    a.iter()
        .flat_map(|x| b.iter().map(move |y| x.cmp(y)))
        .map(|ordering| match ordering {
            Ordering::Greater => 1,
            Ordering::Less => -1,
            Ordering::Equal => 0,
        })
        .sum()
}

fn name(die: &Die) -> String {
    die.iter().map(u32::to_string).collect()
}

fn first_max(counts: &[usize]) -> (usize, usize) {
    let mut best = (0, counts[0]);
    for (index, &count) in counts.iter().enumerate() {
        if count > best.1 {
            best = (index, count);
        }
    }
    best
}

fn main() {
    let mut dice = Vec::new();
    collect_dice(&mut Vec::new(), &mut dice);
    let count = dice.len();

    let margins: Vec<Vec<i32>> = dice
        .iter()
        .map(|a| dice.iter().map(|b| margin(a, b)).collect())
        .collect();

    let drawn_pairs = (0..count)
        .flat_map(|a| (a + 1..count).map(move |b| (a, b)))
        .filter(|&(a, b)| margins[a][b] == 0)
        .count();
    let wins: Vec<usize> = margins
        .iter()
        .map(|row| row.iter().filter(|&&m| m > 0).count())
        .collect();
    let losses: Vec<usize> = margins
        .iter()
        .map(|row| row.iter().filter(|&&m| m < 0).count())
        .collect();

    let mut rings = 0;
    let mut best_ring = None;
    let mut best_margin = 0;
    for a in 0..count {
        for b in a + 1..count {
            if margins[a][b] <= 0 {
                continue;
            }
            for c in a + 1..count {
                let smallest = margins[a][b].min(margins[b][c]).min(margins[c][a]);
                if smallest <= 0 {
                    continue;
                }
                rings += 1;
                if smallest > best_margin {
                    best_margin = smallest;
                    best_ring = Some([a, b, c]);
                }
            }
        }
    }

    let (winner, most_wins) = first_max(&wins);
    let (loser, most_losses) = first_max(&losses);
    println!("dice: {count}");
    println!("drawn pairs: {drawn_pairs}");
    println!("most wins: {} {most_wins}", name(&dice[winner]));
    println!("most losses: {} {most_losses}", name(&dice[loser]));
    println!("rings: {rings}");
    if let Some(ring) = best_ring {
        let names = ring.map(|index| name(&dice[index])).join(" ");
        println!("best ring: {names} margin {best_margin}");
    }
    let unbeaten = losses.iter().filter(|&&n| n == 0).count();
    println!("dice that never lose: {unbeaten}");
}
