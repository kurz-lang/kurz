use std::cmp::Ordering;

const FACES: usize = 6;
const HIGHEST_NUMBER: u8 = 9;
const FACE_SUM: u8 = 30;

type Die = [u8; FACES];

struct Ring {
    dice: [usize; 3],
    margin: i32,
}

fn collect_dice(die: &mut Die, position: usize, remaining: u8, dice: &mut Vec<Die>) {
    if position == FACES {
        if remaining == 0 {
            dice.push(*die);
        }
        return;
    }
    let lowest = if position == 0 { 1 } else { die[position - 1] };
    for number in lowest..=HIGHEST_NUMBER.min(remaining) {
        die[position] = number;
        collect_dice(die, position + 1, remaining - number, dice);
    }
}

fn margin(a: &Die, b: &Die) -> i32 {
    a.iter()
        .flat_map(|x| b.iter().map(move |y| x.cmp(y)))
        .map(|ordering| match ordering {
            Ordering::Greater => 1,
            Ordering::Equal => 0,
            Ordering::Less => -1,
        })
        .sum()
}

fn die_text(die: &Die) -> String {
    die.iter().map(u8::to_string).collect()
}

fn first_maximum(counts: &[usize]) -> (usize, usize) {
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
    collect_dice(&mut [0; FACES], 0, FACE_SUM, &mut dice);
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
        .map(|row| row.iter().filter(|&&margin| margin > 0).count())
        .collect();
    let losses: Vec<usize> = margins
        .iter()
        .map(|row| row.iter().filter(|&&margin| margin < 0).count())
        .collect();

    let mut ring_count = 0;
    let mut best_ring: Option<Ring> = None;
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
                ring_count += 1;
                if best_ring.as_ref().is_none_or(|ring| smallest > ring.margin) {
                    best_ring = Some(Ring {
                        dice: [a, b, c],
                        margin: smallest,
                    });
                }
            }
        }
    }

    println!("dice: {count}");
    println!("drawn pairs: {drawn_pairs}");
    let (winner, most_wins) = first_maximum(&wins);
    println!("most wins: {} {most_wins}", die_text(&dice[winner]));
    let (loser, most_losses) = first_maximum(&losses);
    println!("most losses: {} {most_losses}", die_text(&dice[loser]));
    println!("rings: {ring_count}");
    if let Some(ring) = best_ring {
        let names = ring.dice.map(|index| die_text(&dice[index])).join(" ");
        println!("best ring: {names} margin {}", ring.margin);
    }
    let unbeaten = losses.iter().filter(|&&count| count == 0).count();
    println!("dice that never lose: {unbeaten}");
}
