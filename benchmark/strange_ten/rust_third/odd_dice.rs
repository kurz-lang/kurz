use std::cmp::Ordering;

const FACES: usize = 6;
const TOTAL: u32 = 30;

type Die = Vec<u32>;

fn extend_die(die: &mut Die, sum: u32, dice: &mut Vec<Die>) {
    if die.len() == FACES {
        if sum == TOTAL {
            dice.push(die.clone());
        }
        return;
    }
    let lowest = die.last().copied().unwrap_or(1);
    for face in lowest..=9 {
        die.push(face);
        extend_die(die, sum + face, dice);
        die.pop();
    }
}

fn all_dice() -> Vec<Die> {
    let mut dice = Vec::new();
    extend_die(&mut Vec::new(), 0, &mut dice);
    dice
}

fn margin(a: &Die, b: &Die) -> i32 {
    a.iter()
        .flat_map(|x| b.iter().map(move |y| x.cmp(y)))
        .map(|order| match order {
            Ordering::Less => -1,
            Ordering::Equal => 0,
            Ordering::Greater => 1,
        })
        .sum()
}

fn name(die: &Die) -> String {
    die.iter().map(|face| face.to_string()).collect()
}

fn first_largest(counts: &[usize]) -> usize {
    let largest = counts.iter().max().expect("there are dice");
    counts
        .iter()
        .position(|count| count == largest)
        .expect("the maximum is in the list")
}

struct Ring {
    dice: [usize; 3],
    margin: i32,
}

fn main() {
    let dice = all_dice();
    let count = dice.len();
    let margins: Vec<Vec<i32>> = dice
        .iter()
        .map(|a| dice.iter().map(|b| margin(a, b)).collect())
        .collect();

    let drawn = (0..count)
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
    let mut best: Option<Ring> = None;
    for a in 0..count {
        for b in (a + 1..count).filter(|&b| margins[a][b] > 0) {
            for c in a + 1..count {
                if margins[b][c] <= 0 || margins[c][a] <= 0 {
                    continue;
                }
                rings += 1;
                let smallest = margins[a][b].min(margins[b][c]).min(margins[c][a]);
                if best.as_ref().is_none_or(|ring| smallest > ring.margin) {
                    best = Some(Ring {
                        dice: [a, b, c],
                        margin: smallest,
                    });
                }
            }
        }
    }

    let winner = first_largest(&wins);
    let loser = first_largest(&losses);
    println!("dice: {count}");
    println!("drawn pairs: {drawn}");
    println!("most wins: {} {}", name(&dice[winner]), wins[winner]);
    println!("most losses: {} {}", name(&dice[loser]), losses[loser]);
    println!("rings: {rings}");
    if let Some(ring) = best {
        let names = ring.dice.map(|die| name(&dice[die]));
        println!("best ring: {} margin {}", names.join(" "), ring.margin);
    }
    println!(
        "dice that never lose: {}",
        losses.iter().filter(|&&lost| lost == 0).count()
    );
}
