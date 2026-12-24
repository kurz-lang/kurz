// Chess moves on a 10 x 12 board: counts positions and searches for the best move
// (without castling and en passant; a pawn always becomes a queen)
const EMPTY: i32 = 0; // black pieces are negative
const PAWN: i32 = 1;
const KNIGHT: i32 = 2;
const BISHOP: i32 = 3;
const ROOK: i32 = 4;
const QUEEN: i32 = 5;
const KING: i32 = 6;
const OUTSIDE: i32 = 7;
const VALUES: [i32; 7] = [0, 100, 320, 330, 500, 900, 20000];
const KNIGHT_STEPS: [i32; 8] = [-21, -19, -12, -8, 8, 12, 19, 21];
const KING_STEPS: [i32; 8] = [-11, -10, -9, -1, 1, 9, 10, 11];
const ROOK_STEPS: [i32; 4] = [-10, -1, 1, 10];
const STEPS: [&[i32]; 7] = [&[], &[], &KNIGHT_STEPS, &[-11, -9, 9, 11], &ROOK_STEPS, &KING_STEPS, &KING_STEPS];

type Move = (i32, i32);

fn all_squares() -> impl Iterator<Item = i32> {
    (2..10).flat_map(|row| (1..9).map(move |column| row * 10 + column))
}

fn square_name(square: i32) -> String {
    format!("{}{}", (b'a' + (square % 10 - 1) as u8) as char, 10 - square / 10)
}

struct Board {
    squares: [i32; 120],
}

impl Board {
    fn new(text: &str) -> Board {
        let mut squares = [OUTSIDE; 120];
        let mut square = 21;
        for c in text.chars() {
            if c == '/' {
                square += 2;
            } else if let Some(many) = c.to_digit(10) {
                for _ in 0..many {
                    squares[square] = EMPTY;
                    square += 1;
                }
            } else {
                let piece = "pnbrqk".find(c.to_ascii_lowercase()).unwrap() as i32 + 1;
                squares[square] = if c.is_uppercase() { piece } else { -piece };
                square += 1;
            }
        }
        Board { squares }
    }

    fn at(&self, square: i32) -> i32 {
        self.squares[square as usize]
    }

    /// All moves of a side, also those that leave its king attacked
    fn moves(&self, side: i32) -> Vec<Move> {
        let mut found = Vec::new();
        for start in all_squares() {
            let piece = self.at(start) * side;
            if piece <= 0 {
                continue;
            }
            if piece == PAWN {
                let step = -10 * side;
                if self.at(start + step) == EMPTY {
                    found.push((start, start + step));
                    let first_row = if side > 0 { 8 } else { 3 };
                    if start / 10 == first_row && self.at(start + 2 * step) == EMPTY {
                        found.push((start, start + 2 * step));
                    }
                }
                for end in [start + step - 1, start + step + 1] {
                    if self.at(end) != OUTSIDE && self.at(end) * side < 0 {
                        found.push((start, end));
                    }
                }
            } else {
                for step in STEPS[piece as usize] {
                    let mut end = start + step;
                    while self.at(end) != OUTSIDE && self.at(end) * side <= 0 {
                        found.push((start, end));
                        if self.at(end) != EMPTY || piece == KNIGHT || piece == KING {
                            break;
                        }
                        end += step;
                    }
                }
            }
        }
        found
    }

    fn attacked(&self, square: i32, by: i32) -> bool {
        if self.at(square + 10 * by - 1) == PAWN * by || self.at(square + 10 * by + 1) == PAWN * by {
            return true;
        }
        if KNIGHT_STEPS.iter().any(|step| self.at(square + step) == KNIGHT * by) {
            return true;
        }
        for step in KING_STEPS {
            let mut end = square + step;
            if self.at(end) == KING * by {
                return true;
            }
            while self.at(end) == EMPTY {
                end += step;
            }
            let piece = self.at(end) * by;
            let slider = if ROOK_STEPS.contains(&step) { ROOK } else { BISHOP };
            if self.at(end) != OUTSIDE && (piece == QUEEN || piece == slider) {
                return true;
            }
        }
        false
    }

    /// Gives the pieces to put back
    fn make(&mut self, (start, end): Move) -> (i32, i32) {
        let (piece, taken) = (self.at(start), self.at(end));
        self.squares[start as usize] = EMPTY;
        self.squares[end as usize] = if piece.abs() == PAWN && matches!(end / 10, 2 | 9) { piece * QUEEN } else { piece };
        (piece, taken)
    }

    fn undo(&mut self, (start, end): Move, (piece, taken): (i32, i32)) {
        self.squares[start as usize] = piece;
        self.squares[end as usize] = taken;
    }

    fn in_check(&self, side: i32) -> bool {
        let king = self.squares.iter().position(|&piece| piece == KING * side).unwrap();
        self.attacked(king as i32, -side)
    }

    fn count(&mut self, side: i32, depth: u32) -> u64 {
        if depth == 0 {
            return 1;
        }
        let mut total = 0;
        for step in self.moves(side) {
            let pieces = self.make(step);
            if !self.in_check(side) {
                total += self.count(-side, depth - 1);
            }
            self.undo(step, pieces);
        }
        total
    }

    /// Material, and a bonus for pieces near the middle
    fn score(&self, side: i32) -> i32 {
        let mut total = 0;
        for square in all_squares() {
            let piece = self.at(square);
            if piece != EMPTY {
                let (row, column) = (square / 10 - 2, square % 10 - 1);
                let value = VALUES[piece.unsigned_abs() as usize] + row.min(7 - row) + column.min(7 - column);
                total += value * piece.signum();
            }
        }
        total * side
    }

    /// The best score and its move, or None if there is no move
    fn search(&mut self, side: i32, depth: i32, mut low: i32, high: i32) -> (i32, Option<Move>) {
        if depth == 0 {
            return (self.score(side), None);
        }
        let mut best = None;
        for step in self.moves(side) {
            let pieces = self.make(step);
            if !self.in_check(side) {
                let score = -self.search(-side, depth - 1, -high, -low).0;
                if best.is_none() || score > low {
                    best = Some(step);
                }
                low = low.max(score);
            }
            self.undo(step, pieces);
            if low >= high {
                break;
            }
        }
        if best.is_none() {
            return (if self.in_check(side) { -30000 - depth } else { 0 }, None);
        }
        (low, best)
    }
}

fn main() {
    for (name, text, depth) in [
        ("start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3),
        ("middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2),
        ("pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4),
        ("mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3),
    ] {
        let mut board = Board::new(text);
        let counts: Vec<String> = (1..=depth).map(|d| board.count(1, d).to_string()).collect();
        let (score, best) = board.search(1, 3, -100000, 100000);
        let (start, end) = best.unwrap();
        println!("{name}: {}, best {}{} with {score}", counts.join(" "), square_name(start), square_name(end));
    }
}
