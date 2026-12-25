use std::cmp::Reverse;
use std::fmt;

const RANKS: &[u8] = b"6789TJQKA";
const SUITS: &[u8] = b"CDHS";
const DECK_SIZE: usize = RANKS.len() * SUITS.len();
const PLAYERS: usize = 5;
const HAND_SIZE: usize = 5;
const ROUNDS: usize = 8000;
const STAKE: i64 = 10;

struct Random {
    seed: usize,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum Kind {
    HighCard,
    Pair,
    TwoPairs,
    Three,
    Straight,
    Flush,
    FullHouse,
    Four,
    StraightFlush,
}

impl Kind {
    const BEST_TO_WORST: [Kind; 9] = [
        Kind::StraightFlush,
        Kind::Four,
        Kind::FullHouse,
        Kind::Flush,
        Kind::Straight,
        Kind::Three,
        Kind::TwoPairs,
        Kind::Pair,
        Kind::HighCard,
    ];

    fn name(self) -> &'static str {
        match self {
            Kind::StraightFlush => "straight flush",
            Kind::Four => "four",
            Kind::FullHouse => "full house",
            Kind::Flush => "flush",
            Kind::Straight => "straight",
            Kind::Three => "three",
            Kind::TwoPairs => "two pairs",
            Kind::Pair => "pair",
            Kind::HighCard => "high card",
        }
    }
}

#[derive(Clone, Copy)]
struct Card {
    rank: usize,
    suit: usize,
}

impl fmt::Display for Card {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        let rank = char::from(RANKS[self.rank]);
        let suit = char::from(SUITS[self.suit]);
        write!(f, "{rank}{suit}")
    }
}

type Hand = [Card; HAND_SIZE];

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
struct Score {
    kind: Kind,
    ranks: Vec<usize>,
}

impl Score {
    fn of(hand: &Hand) -> Self {
        let mut occurrences = [0; RANKS.len()];
        for card in hand {
            occurrences[card.rank] += 1;
        }
        let mut ranks: Vec<usize> = (0..RANKS.len())
            .filter(|&rank| occurrences[rank] > 0)
            .collect();
        ranks.sort_by_key(|&rank| Reverse((occurrences[rank], rank)));

        let is_flush = hand.iter().all(|card| card.suit == hand[0].suit);
        let is_straight = ranks.len() == HAND_SIZE && ranks[0] - ranks[HAND_SIZE - 1] == 4;
        let kind = match (ranks.len(), occurrences[ranks[0]]) {
            _ if is_straight && is_flush => Kind::StraightFlush,
            (2, 4) => Kind::Four,
            (2, _) => Kind::FullHouse,
            _ if is_flush => Kind::Flush,
            _ if is_straight => Kind::Straight,
            (3, 3) => Kind::Three,
            (3, _) => Kind::TwoPairs,
            (4, _) => Kind::Pair,
            _ => Kind::HighCard,
        };
        Self { kind, ranks }
    }
}

struct BestHand {
    round: usize,
    player: usize,
    hand: Hand,
    score: Score,
}

fn shuffled_deck(random: &mut Random) -> Vec<Card> {
    let mut deck: Vec<Card> = (0..SUITS.len())
        .flat_map(|suit| (0..RANKS.len()).map(move |rank| Card { rank, suit }))
        .collect();
    for i in (1..DECK_SIZE).rev() {
        deck.swap(i, random.next(i + 1));
    }
    deck
}

fn deal(deck: &[Card]) -> [Hand; PLAYERS] {
    std::array::from_fn(|player| std::array::from_fn(|i| deck[i * PLAYERS + player]))
}

fn main() {
    let mut random = Random::new();
    let mut dealt = [0; Kind::BEST_TO_WORST.len()];
    let mut won = [0; Kind::BEST_TO_WORST.len()];
    let mut chips = [0; PLAYERS];
    let mut pot = 0;
    let mut shared_rounds = 0;
    let mut best: Option<BestHand> = None;

    for round in 1..=ROUNDS {
        let hands = deal(&shuffled_deck(&mut random));
        let scores = hands.each_ref().map(Score::of);

        for (player, score) in scores.iter().enumerate() {
            dealt[score.kind as usize] += 1;
            chips[player] -= STAKE;
            pot += STAKE;
            if best.as_ref().is_none_or(|best| *score > best.score) {
                best = Some(BestHand {
                    round,
                    player: player + 1,
                    hand: hands[player],
                    score: score.clone(),
                });
            }
        }

        let mut winners = vec![0];
        for player in 1..PLAYERS {
            let leading = &scores[winners[0]];
            if scores[player] > *leading {
                winners = vec![player];
            } else if scores[player] == *leading {
                winners.push(player);
            }
        }
        won[scores[winners[0]].kind as usize] += 1;
        if winners.len() > 1 {
            shared_rounds += 1;
        }
        let share = pot / winners.len() as i64;
        for &winner in &winners {
            chips[winner] += share;
            pot -= share;
        }
    }

    for kind in Kind::BEST_TO_WORST {
        let index = kind as usize;
        println!("{:<15}{:>6}{:>6}", kind.name(), dealt[index], won[index]);
    }
    for (player, chips) in chips.iter().enumerate() {
        println!("player {}: {chips}", player + 1);
    }
    println!("{shared_rounds} {pot}");
    if let Some(best) = best {
        let cards = best.hand.map(|card| card.to_string()).join(" ");
        println!("round {}, player {}: {cards}", best.round, best.player);
    }
}
