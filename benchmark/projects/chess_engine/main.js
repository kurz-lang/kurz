// Chess moves on a 10 x 12 board: counts positions and searches for the best move
// (without castling and en passant; a pawn always becomes a queen)
const [EMPTY, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING, OUTSIDE] = [0, 1, 2, 3, 4, 5, 6, 7]; // black pieces are negative
const VALUES = [0, 100, 320, 330, 500, 900, 20000];
const KNIGHT_STEPS = [-21, -19, -12, -8, 8, 12, 19, 21];
const KING_STEPS = [-11, -10, -9, -1, 1, 9, 10, 11];
const BISHOP_STEPS = [-11, -9, 9, 11];
const ROOK_STEPS = [-10, -1, 1, 10];
const STEPS = [[], [], KNIGHT_STEPS, BISHOP_STEPS, ROOK_STEPS, KING_STEPS, KING_STEPS];
const SQUARES = Array.from({ length: 64 }, (_, i) => Math.floor(i / 8) * 10 + (i % 8) + 21);

const rowOf = (square) => Math.floor(square / 10);
const squareName = (square) => "abcdefgh"[(square % 10) - 1] + (10 - rowOf(square));

class Board {
  constructor(text) {
    this.squares = Array(120).fill(OUTSIDE);
    let square = 21;
    for (const c of text) {
      if (c === "/") {
        square += 2;
      } else if (c >= "1" && c <= "8") {
        for (let i = 0; i < Number(c); i++) this.squares[square++] = EMPTY;
      } else {
        const piece = "pnbrqk".indexOf(c.toLowerCase()) + 1;
        this.squares[square++] = c === c.toUpperCase() ? piece : -piece;
      }
    }
  }

  // All moves of a side, also those that leave its king attacked
  moves(side) {
    const { squares } = this;
    const found = [];
    for (const start of SQUARES) {
      const piece = squares[start] * side;
      if (piece <= 0) continue;
      if (piece === PAWN) {
        const step = -10 * side;
        if (squares[start + step] === EMPTY) {
          found.push([start, start + step]);
          if (rowOf(start) === (side > 0 ? 8 : 3) && squares[start + 2 * step] === EMPTY) found.push([start, start + 2 * step]);
        }
        for (const end of [start + step - 1, start + step + 1]) {
          if (squares[end] !== OUTSIDE && squares[end] * side < 0) found.push([start, end]);
        }
      } else {
        for (const step of STEPS[piece]) {
          for (let end = start + step; squares[end] !== OUTSIDE && squares[end] * side <= 0; end += step) {
            found.push([start, end]);
            if (squares[end] !== EMPTY || piece === KNIGHT || piece === KING) break;
          }
        }
      }
    }
    return found;
  }

  attacked(square, by) {
    const { squares } = this;
    if (squares[square + 10 * by - 1] === PAWN * by || squares[square + 10 * by + 1] === PAWN * by) return true;
    if (KNIGHT_STEPS.some((step) => squares[square + step] === KNIGHT * by)) return true;
    for (const step of KING_STEPS) {
      let end = square + step;
      if (squares[end] === KING * by) return true;
      while (squares[end] === EMPTY) end += step;
      const piece = squares[end] * by;
      const slider = ROOK_STEPS.includes(step) ? ROOK : BISHOP;
      if (squares[end] !== OUTSIDE && (piece === QUEEN || piece === slider)) return true;
    }
    return false;
  }

  // Gives the pieces to put back
  make([start, end]) {
    const pieces = [this.squares[start], this.squares[end]];
    const becomesQueen = Math.abs(pieces[0]) === PAWN && (rowOf(end) === 2 || rowOf(end) === 9);
    this.squares[start] = EMPTY;
    this.squares[end] = becomesQueen ? pieces[0] * QUEEN : pieces[0];
    return pieces;
  }

  undo([start, end], [piece, taken]) {
    this.squares[start] = piece;
    this.squares[end] = taken;
  }

  inCheck(side) {
    return this.attacked(this.squares.indexOf(KING * side), -side);
  }

  count(side, depth) {
    if (depth === 0) return 1;
    let total = 0;
    for (const move of this.moves(side)) {
      const pieces = this.make(move);
      if (!this.inCheck(side)) total += this.count(-side, depth - 1);
      this.undo(move, pieces);
    }
    return total;
  }

  // Material, and a bonus for pieces near the middle
  score(side) {
    let total = 0;
    for (const square of SQUARES) {
      const piece = this.squares[square];
      if (piece === EMPTY) continue;
      const [row, column] = [rowOf(square) - 2, (square % 10) - 1];
      const bonus = Math.min(row, 7 - row) + Math.min(column, 7 - column);
      total += piece > 0 ? VALUES[piece] + bonus : -VALUES[-piece] - bonus;
    }
    return total * side;
  }

  // The best score and its move, or no move if there is none
  search(side, depth, low, high) {
    if (depth === 0) return { score: this.score(side) };
    let best;
    for (const move of this.moves(side)) {
      const pieces = this.make(move);
      if (!this.inCheck(side)) {
        const score = -this.search(-side, depth - 1, -high, -low).score;
        if (!best || score > low) best = move;
        low = Math.max(low, score);
      }
      this.undo(move, pieces);
      if (low >= high) break;
    }
    if (!best) return { score: this.inCheck(side) ? -30000 - depth : 0 };
    return { score: low, move: best };
  }
}

for (const [name, text, depth] of [
  ["start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3],
  ["middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2],
  ["pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4],
  ["mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3],
]) {
  const board = new Board(text);
  const counts = Array.from({ length: depth }, (_, i) => board.count(1, i + 1)).join(" ");
  const { score, move } = board.search(1, 3, -100000, 100000);
  console.log(`${name}: ${counts}, best ${squareName(move[0])}${squareName(move[1])} with ${score}`);
}
