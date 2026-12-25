use std::cmp::Reverse;
use std::fmt;

const ROUNDS: usize = 8000;
const PLAYERS: usize = 5;
const HAND_SIZE: usize = 5;
const STAKE: i64 = 10;
const RANKS: &[u8] = b"6789TJQKA";
const SUITS: &[u8] = b"CDHS";

struct Random {
    seed: u64,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        (self.seed * limit as u64 / 139968) as usize
    }
}

#[derive(Clone, Copy, Default)]
struct Card {
    rank: usize,
    suit: usize,
}

impl fmt::Display for Card {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{}{}", char::from(RANKS[self.rank]), char::from(SUITS[self.suit]))
    }
}

type Hand = [Card; HAND_SIZE];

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
    const FROM_BEST: [Kind; 9] = [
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
            Kind::HighCard => "high card",
            Kind::Pair => "pair",
            Kind::TwoPairs => "two pairs",
            Kind::Three => "three",
            Kind::Straight => "straight",
            Kind::Flush => "flush",
            Kind::FullHouse => "full house",
            Kind::Four => "four",
            Kind::StraightFlush => "straight flush",
        }
    }
}

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
struct Strength {
    kind: Kind,
    ranks: Vec<usize>,
}

fn evaluate(hand: &Hand) -> Strength {
    let mut counts = [0; RANKS.len()];
    for card in hand {
        counts[card.rank] += 1;
    }
    let mut ranks: Vec<usize> = (0..RANKS.len()).filter(|&rank| counts[rank] > 0).collect();
    ranks.sort_by_key(|&rank| Reverse((counts[rank], rank)));

    let is_flush = hand.iter().all(|card| card.suit == hand[0].suit);
    let is_straight = ranks.len() == HAND_SIZE && ranks[0] - ranks[HAND_SIZE - 1] == HAND_SIZE - 1;
    let kind = match (ranks.len(), counts[ranks[0]]) {
        (2, 4) => Kind::Four,
        (2, _) => Kind::FullHouse,
        (3, 3) => Kind::Three,
        (3, _) => Kind::TwoPairs,
        (4, _) => Kind::Pair,
        _ if is_straight && is_flush => Kind::StraightFlush,
        _ if is_flush => Kind::Flush,
        _ if is_straight => Kind::Straight,
        _ => Kind::HighCard,
    };
    Strength { kind, ranks }
}

fn shuffled_deck(random: &mut Random) -> Vec<Card> {
    let mut deck: Vec<Card> = (0..SUITS.len())
        .flat_map(|suit| (0..RANKS.len()).map(move |rank| Card { rank, suit }))
        .collect();
    for i in (1..deck.len()).rev() {
        deck.swap(i, random.next(i + 1));
    }
    deck
}

fn deal(deck: &[Card]) -> [Hand; PLAYERS] {
    let mut hands = [Hand::default(); PLAYERS];
    for (i, &card) in deck.iter().take(PLAYERS * HAND_SIZE).enumerate() {
        hands[i % PLAYERS][i / PLAYERS] = card;
    }
    hands
}

struct BestHand {
    round: usize,
    player: usize,
    hand: Hand,
    strength: Strength,
}

fn main() {
    let mut random = Random::new();
    let mut dealt = [0; Kind::FROM_BEST.len()];
    let mut won = [0; Kind::FROM_BEST.len()];
    let mut chips = [0; PLAYERS];
    let mut pot = 0;
    let mut shared_rounds = 0;
    let mut best_hand: Option<BestHand> = None;

    for round in 1..=ROUNDS {
        let hands = deal(&shuffled_deck(&mut random));
        let strengths = hands.each_ref().map(evaluate);
        for strength in &strengths {
            dealt[strength.kind as usize] += 1;
        }
        for player_chips in &mut chips {
            *player_chips -= STAKE;
            pot += STAKE;
        }

        let best = strengths.iter().max().expect("there are players");
        let winners: Vec<usize> =
            (0..PLAYERS).filter(|&player| strengths[player] == *best).collect();
        won[best.kind as usize] += 1;
        if winners.len() > 1 {
            shared_rounds += 1;
        }
        let share = pot / winners.len() as i64;
        for &winner in &winners {
            chips[winner] += share;
            pot -= share;
        }

        if best_hand.as_ref().is_none_or(|previous| *best > previous.strength) {
            let player = winners[0];
            best_hand =
                Some(BestHand { round, player, hand: hands[player], strength: best.clone() });
        }
    }

    for kind in Kind::FROM_BEST {
        println!("{:<15}{:>6}{:>6}", kind.name(), dealt[kind as usize], won[kind as usize]);
    }
    for (player, chips) in chips.iter().enumerate() {
        println!("player {}: {chips}", player + 1);
    }
    println!("{shared_rounds} {pot}");
    if let Some(BestHand { round, player, hand, .. }) = best_hand {
        println!("round {round}, player {}: {}", player + 1, hand.map(|card| card.to_string()).join(" "));
    }
}
