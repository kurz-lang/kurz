use std::cmp::Reverse;
use std::fmt;

const RANKS: [char; 9] = ['6', '7', '8', '9', 'T', 'J', 'Q', 'K', 'A'];
const SUITS: [char; 4] = ['C', 'D', 'H', 'S'];
const ROUNDS: usize = 8000;
const PLAYERS: usize = 5;
const HAND_SIZE: usize = 5;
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

#[derive(Clone, Copy)]
struct Card {
    rank: usize,
    suit: usize,
}

impl fmt::Display for Card {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{}{}", RANKS[self.rank], SUITS[self.suit])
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

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
struct Score {
    kind: Kind,
    ranks: Vec<usize>,
}

fn score(hand: &Hand) -> Score {
    let mut counts = [0; RANKS.len()];
    for card in hand {
        counts[card.rank] += 1;
    }
    let mut ranks: Vec<usize> = (0..RANKS.len()).filter(|&rank| counts[rank] > 0).collect();
    ranks.sort_by_key(|&rank| Reverse((counts[rank], rank)));

    let is_flush = hand.iter().all(|card| card.suit == hand[0].suit);
    let is_straight = ranks.len() == HAND_SIZE && ranks[0] - ranks[HAND_SIZE - 1] == HAND_SIZE - 1;
    let kind = match (ranks.len(), counts[ranks[0]]) {
        _ if is_straight && is_flush => Kind::StraightFlush,
        (_, 4) => Kind::Four,
        (2, _) => Kind::FullHouse,
        _ if is_flush => Kind::Flush,
        _ if is_straight => Kind::Straight,
        (_, 3) => Kind::Three,
        (3, _) => Kind::TwoPairs,
        (4, _) => Kind::Pair,
        _ => Kind::HighCard,
    };
    Score { kind, ranks }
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
    std::array::from_fn(|player| std::array::from_fn(|i| deck[player + i * PLAYERS]))
}

struct BestHand {
    score: Score,
    hand: Hand,
    round: usize,
    player: usize,
}

fn main() {
    let mut random = Random::new();
    let mut dealt = [0; Kind::BEST_TO_WORST.len()];
    let mut won = [0; Kind::BEST_TO_WORST.len()];
    let mut chips = [0; PLAYERS];
    let mut pot = 0;
    let mut shared_rounds = 0;
    let mut best_hand: Option<BestHand> = None;

    for round in 1..=ROUNDS {
        let hands = deal(&shuffled_deck(&mut random));
        for player_chips in &mut chips {
            *player_chips -= STAKE;
            pot += STAKE;
        }

        let scores = hands.each_ref().map(score);
        let mut winners: Vec<usize> = Vec::new();
        for (player, score) in scores.iter().enumerate() {
            dealt[score.kind as usize] += 1;
            if winners.first().is_some_and(|&winner| *score > scores[winner]) {
                winners.clear();
            }
            if winners.first().is_none_or(|&winner| *score == scores[winner]) {
                winners.push(player);
            }
        }

        let winning_score = &scores[winners[0]];
        won[winning_score.kind as usize] += 1;
        if winners.len() > 1 {
            shared_rounds += 1;
        }
        let share = pot / winners.len() as i64;
        for &winner in &winners {
            chips[winner] += share;
            pot -= share;
        }

        if best_hand.as_ref().is_none_or(|best| *winning_score > best.score) {
            best_hand = Some(BestHand {
                score: winning_score.clone(),
                hand: hands[winners[0]],
                round,
                player: winners[0] + 1,
            });
        }
    }

    for kind in Kind::BEST_TO_WORST {
        println!("{:<15}{:>6}{:>6}", kind.name(), dealt[kind as usize], won[kind as usize]);
    }
    for (i, player_chips) in chips.iter().enumerate() {
        println!("player {}: {player_chips}", i + 1);
    }
    println!("{shared_rounds} {pot}");
    if let Some(best) = best_hand {
        let cards = best.hand.map(|card| card.to_string()).join(" ");
        println!("round {}, player {}: {cards}", best.round, best.player);
    }
}
