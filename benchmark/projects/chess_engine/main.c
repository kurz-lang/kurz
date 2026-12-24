// Chess moves on a 10 x 12 board: counts positions and searches for the best move
// (without castling and en passant; a pawn always becomes a queen)
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { EMPTY, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING, OUTSIDE, MOST_MOVES = 256 }; // black pieces are negative

typedef struct {
    int start, end;
} Move;

static const int VALUES[] = {0, 100, 320, 330, 500, 900, 20000};
static const int STEPS[][9] = { // with a 0 at the end
    {0}, {0}, {-21, -19, -12, -8, 8, 12, 19, 21}, {-11, -9, 9, 11}, {-10, -1, 1, 10},
    {-11, -10, -9, -1, 1, 9, 10, 11}, {-11, -10, -9, -1, 1, 9, 10, 11},
};
static int squares[120];

static int min(int a, int b) { return a < b ? a : b; }

static void set_board(const char *text) {
    for (int i = 0; i < 120; i++) squares[i] = OUTSIDE;
    int square = 21;
    for (; *text; text++) {
        if (*text == '/') {
            square += 2;
        } else if (isdigit((unsigned char)*text)) {
            for (int i = 0; i < *text - '0'; i++) squares[square++] = EMPTY;
        } else {
            const char *pieces = "pnbrqk";
            int piece = (int)(strchr(pieces, tolower((unsigned char)*text)) - pieces) + 1;
            squares[square++] = isupper((unsigned char)*text) ? piece : -piece;
        }
    }
}

// All moves of a side, also those that leave its king attacked; gives how many there are
static int find_moves(int side, Move *found) {
    int length = 0;
    for (int row = 2; row < 10; row++) {
        for (int start = row * 10 + 1; start < row * 10 + 9; start++) {
            int piece = squares[start] * side;
            if (piece <= 0) continue;
            if (piece == PAWN) {
                int step = -10 * side;
                if (squares[start + step] == EMPTY) {
                    found[length++] = (Move){start, start + step};
                    if (row == (side > 0 ? 8 : 3) && squares[start + 2 * step] == EMPTY) found[length++] = (Move){start, start + 2 * step};
                }
                for (int end = start + step - 1; end <= start + step + 1; end += 2) {
                    if (squares[end] != OUTSIDE && squares[end] * side < 0) found[length++] = (Move){start, end};
                }
                continue;
            }
            for (const int *step = STEPS[piece]; *step; step++) {
                for (int end = start + *step; squares[end] != OUTSIDE && squares[end] * side <= 0; end += *step) {
                    found[length++] = (Move){start, end};
                    if (squares[end] != EMPTY || piece == KNIGHT || piece == KING) break;
                }
            }
        }
    }
    return length;
}

static int is_attacked(int square, int by) {
    if (squares[square + 10 * by - 1] == PAWN * by || squares[square + 10 * by + 1] == PAWN * by) return 1;
    for (const int *step = STEPS[KNIGHT]; *step; step++) {
        if (squares[square + *step] == KNIGHT * by) return 1;
    }
    for (const int *step = STEPS[KING]; *step; step++) {
        int end = square + *step;
        if (squares[end] == KING * by) return 1;
        while (squares[end] == EMPTY) end += *step;
        int piece = squares[end] * by, is_straight = abs(*step) == 1 || abs(*step) == 10;
        if (squares[end] != OUTSIDE && (piece == QUEEN || piece == (is_straight ? ROOK : BISHOP))) return 1;
    }
    return 0;
}

// Gives the piece that is taken
static int make(Move move) {
    int piece = squares[move.start], taken = squares[move.end], row = move.end / 10;
    squares[move.start] = EMPTY;
    squares[move.end] = abs(piece) == PAWN && (row == 2 || row == 9) ? piece * QUEEN : piece;
    return taken;
}

static void undo(Move move, int piece, int taken) {
    squares[move.start] = piece;
    squares[move.end] = taken;
}

static int in_check(int side) {
    int square = 21;
    while (squares[square] != KING * side) square++;
    return is_attacked(square, -side);
}

static long count_positions(int side, int depth) {
    if (depth == 0) return 1;
    Move moves[MOST_MOVES];
    int length = find_moves(side, moves);
    long total = 0;
    for (int i = 0; i < length; i++) {
        int piece = squares[moves[i].start], taken = make(moves[i]);
        if (!in_check(side)) total += count_positions(-side, depth - 1);
        undo(moves[i], piece, taken);
    }
    return total;
}

// Material, and a bonus for pieces near the middle
static int score(int side) {
    int total = 0;
    for (int row = 0; row < 8; row++) {
        for (int column = 0; column < 8; column++) {
            int piece = squares[row * 10 + column + 21];
            if (piece == EMPTY) continue;
            int value = VALUES[abs(piece)] + min(row, 7 - row) + min(column, 7 - column);
            total += piece > 0 ? value : -value;
        }
    }
    return total * side;
}

// The best score; its move goes into best, unless that is NULL
static int search(int side, int depth, int low, int high, Move *best) {
    if (depth == 0) return score(side);
    Move moves[MOST_MOVES];
    int length = find_moves(side, moves), has_move = 0;
    for (int i = 0; i < length && low < high; i++) {
        int piece = squares[moves[i].start], taken = make(moves[i]);
        if (!in_check(side)) {
            int new_score = -search(-side, depth - 1, -high, -low, NULL);
            if (best && (!has_move || new_score > low)) *best = moves[i];
            has_move = 1;
            if (new_score > low) low = new_score;
        }
        undo(moves[i], piece, taken);
    }
    if (!has_move) return in_check(side) ? -30000 - depth : 0;
    return low;
}

static void print_square(int square) {
    printf("%c%d", 'a' + square % 10 - 1, 10 - square / 10);
}

int main(void) {
    static const struct {
        const char *name, *text;
        int depth;
    } tests[] = {
        {"start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3},
        {"middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2},
        {"pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4},
        {"mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3},
    };
    for (int i = 0; i < 4; i++) {
        set_board(tests[i].text);
        printf("%s:", tests[i].name);
        for (int depth = 1; depth <= tests[i].depth; depth++) printf(" %ld", count_positions(1, depth));
        Move best = {0};
        int result = search(1, 3, -100000, 100000, &best);
        printf(", best ");
        print_square(best.start);
        print_square(best.end);
        printf(" with %d\n", result);
    }
    return 0;
}
