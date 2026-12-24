# Chess moves on a 10 x 12 board: counts positions and searches for the best move
# (without castling and en passant; a pawn always becomes a queen)
EMPTY, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING, OUTSIDE = range(8)  # black pieces are negative
VALUES = [0, 100, 320, 330, 500, 900, 20000]
KNIGHT_STEPS = [-21, -19, -12, -8, 8, 12, 19, 21]
KING_STEPS = [-11, -10, -9, -1, 1, 9, 10, 11]
STEPS = {KNIGHT: KNIGHT_STEPS, BISHOP: [-11, -9, 9, 11], ROOK: [-10, -1, 1, 10], QUEEN: KING_STEPS, KING: KING_STEPS}
SQUARES = [row * 10 + column for row in range(2, 10) for column in range(1, 9)]


def square_name(square):
    return "abcdefgh"[square % 10 - 1] + str(10 - square // 10)


class Board:
    def __init__(self, text):
        self.squares = [OUTSIDE] * 120
        square = 21
        for c in text:
            if c == "/":
                square += 2
            elif c.isdigit():
                for _ in range(int(c)):
                    self.squares[square] = EMPTY
                    square += 1
            else:
                piece = "pnbrqk".index(c.lower()) + 1
                self.squares[square] = piece if c.isupper() else -piece
                square += 1

    def moves(self, side):
        """All moves of a side, also those that leave its king attacked"""
        squares, found = self.squares, []
        for start in SQUARES:
            piece = squares[start] * side
            if piece <= 0:
                continue
            if piece == PAWN:
                step = -10 * side
                if squares[start + step] == EMPTY:
                    found.append((start, start + step))
                    if start // 10 == (8 if side > 0 else 3) and squares[start + 2 * step] == EMPTY:
                        found.append((start, start + 2 * step))
                for end in (start + step - 1, start + step + 1):
                    if squares[end] != OUTSIDE and squares[end] * side < 0:
                        found.append((start, end))
            else:
                for step in STEPS[piece]:
                    end = start + step
                    while squares[end] != OUTSIDE and squares[end] * side <= 0:
                        found.append((start, end))
                        if squares[end] != EMPTY or piece == KNIGHT or piece == KING:
                            break
                        end += step
        return found

    def attacked(self, square, by):
        squares = self.squares
        if squares[square + 10 * by - 1] == PAWN * by or squares[square + 10 * by + 1] == PAWN * by:
            return True
        if any(squares[square + step] == KNIGHT * by for step in KNIGHT_STEPS):
            return True
        for step in KING_STEPS:
            end = square + step
            if squares[end] == KING * by:
                return True
            while squares[end] == EMPTY:
                end += step
            piece = squares[end] * by
            if squares[end] != OUTSIDE and (piece == QUEEN or piece == (ROOK if step in (-10, -1, 1, 10) else BISHOP)):
                return True
        return False

    def make(self, start, end):
        """Gives the pieces to put back"""
        piece, taken = self.squares[start], self.squares[end]
        self.squares[start] = EMPTY
        self.squares[end] = piece * QUEEN if abs(piece) == PAWN and end // 10 in (2, 9) else piece
        return piece, taken

    def undo(self, start, end, pieces):
        self.squares[start], self.squares[end] = pieces

    def in_check(self, side):
        return self.attacked(self.squares.index(KING * side), -side)

    def count(self, side, depth):
        if depth == 0:
            return 1
        total = 0
        for start, end in self.moves(side):
            pieces = self.make(start, end)
            if not self.in_check(side):
                total += self.count(-side, depth - 1)
            self.undo(start, end, pieces)
        return total

    def score(self, side):
        """Material, and a bonus for pieces near the middle"""
        total = 0
        for square in SQUARES:
            piece = self.squares[square]
            if piece != EMPTY:
                row, column = square // 10 - 2, square % 10 - 1
                bonus = min(row, 7 - row) + min(column, 7 - column)
                total += VALUES[piece] + bonus if piece > 0 else -VALUES[-piece] - bonus
        return total * side

    def search(self, side, depth, low, high):
        """The best score and its move, or None if there is no move"""
        if depth == 0:
            return self.score(side), None
        best = None
        for start, end in self.moves(side):
            pieces = self.make(start, end)
            if not self.in_check(side):
                score = -self.search(-side, depth - 1, -high, -low)[0]
                if best is None or score > low:
                    best = start, end
                low = max(low, score)
            self.undo(start, end, pieces)
            if low >= high:
                break
        if best is None:
            return (-30000 - depth if self.in_check(side) else 0), None
        return low, best


for name, text, depth in [
    ("start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3),
    ("middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2),
    ("pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4),
    ("mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3),
]:
    board = Board(text)
    counts = " ".join(str(board.count(1, d)) for d in range(1, depth + 1))
    score, move = board.search(1, 3, -100000, 100000)
    print(f"{name}: {counts}, best {square_name(move[0])}{square_name(move[1])} with {score}")
