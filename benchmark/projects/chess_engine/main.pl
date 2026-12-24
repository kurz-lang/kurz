# Chess moves on a 10 x 12 board: counts positions and searches for the best move
# (without castling and en passant; a pawn always becomes a queen)
use strict;
use warnings;
use List::Util qw(min max);
use constant {EMPTY => 0, PAWN => 1, KNIGHT => 2, BISHOP => 3, ROOK => 4, QUEEN => 5, KING => 6, OUTSIDE => 7}; # black pieces are negative

my @VALUES = (0, 100, 320, 330, 500, 900, 20000);
my @KNIGHT_STEPS = (-21, -19, -12, -8, 8, 12, 19, 21);
my @KING_STEPS = (-11, -10, -9, -1, 1, 9, 10, 11);
my @STEPS = ([], [], \@KNIGHT_STEPS, [-11, -9, 9, 11], [-10, -1, 1, 10], \@KING_STEPS, \@KING_STEPS);
my %IS_STRAIGHT = map { $_ => 1 } -10, -1, 1, 10;
my @SQUARES = map { my $row = $_; map { $row * 10 + $_ } 1 .. 8 } 2 .. 9;
my @squares;

sub square_name {
    my ($square) = @_;
    return substr('abcdefgh', $square % 10 - 1, 1) . (10 - int($square / 10));
}

sub set_board {
    my ($text) = @_;
    @squares = (OUTSIDE) x 120;
    my $square = 21;
    for my $c (split //, $text) {
        if ($c eq '/') {
            $square += 2;
        } elsif ($c =~ /\d/) {
            $squares[$square++] = EMPTY for 1 .. $c;
        } else {
            my $piece = index('pnbrqk', lc $c) + 1;
            $squares[$square++] = $c eq uc $c ? $piece : -$piece;
        }
    }
}

# All moves of a side, also those that leave its king attacked
sub moves {
    my ($side) = @_;
    my @found;
    for my $start (@SQUARES) {
        my $piece = $squares[$start] * $side;
        next if $piece <= 0;
        if ($piece == PAWN) {
            my $step = -10 * $side;
            if ($squares[$start + $step] == EMPTY) {
                push @found, [$start, $start + $step];
                my $first_row = $side > 0 ? 8 : 3;
                push @found, [$start, $start + 2 * $step]
                    if int($start / 10) == $first_row && $squares[$start + 2 * $step] == EMPTY;
            }
            for my $end ($start + $step - 1, $start + $step + 1) {
                push @found, [$start, $end] if $squares[$end] != OUTSIDE && $squares[$end] * $side < 0;
            }
        } else {
            for my $step (@{$STEPS[$piece]}) {
                my $end = $start + $step;
                while ($squares[$end] != OUTSIDE && $squares[$end] * $side <= 0) {
                    push @found, [$start, $end];
                    last if $squares[$end] != EMPTY || $piece == KNIGHT || $piece == KING;
                    $end += $step;
                }
            }
        }
    }
    return @found;
}

sub is_attacked {
    my ($square, $by) = @_;
    return 1 if $squares[$square + 10 * $by - 1] == PAWN * $by || $squares[$square + 10 * $by + 1] == PAWN * $by;
    for my $step (@KNIGHT_STEPS) {
        return 1 if $squares[$square + $step] == KNIGHT * $by;
    }
    for my $step (@KING_STEPS) {
        my $end = $square + $step;
        return 1 if $squares[$end] == KING * $by;
        $end += $step while $squares[$end] == EMPTY;
        my $piece = $squares[$end] * $by;
        return 1 if $squares[$end] != OUTSIDE && ($piece == QUEEN || $piece == ($IS_STRAIGHT{$step} ? ROOK : BISHOP));
    }
    return 0;
}

# Gives the pieces to put back
sub make {
    my ($start, $end) = @_;
    my ($piece, $taken) = @squares[$start, $end];
    my $row = int($end / 10);
    $squares[$start] = EMPTY;
    $squares[$end] = abs($piece) == PAWN && ($row == 2 || $row == 9) ? $piece * QUEEN : $piece;
    return ($piece, $taken);
}

sub in_check {
    my ($side) = @_;
    my $square = 21;
    $square++ while $squares[$square] != KING * $side;
    return is_attacked($square, -$side);
}

sub count_positions {
    my ($side, $depth) = @_;
    return 1 if $depth == 0;
    my $total = 0;
    for my $move (moves($side)) {
        my @pieces = make(@$move);
        $total += count_positions(-$side, $depth - 1) unless in_check($side);
        @squares[@$move] = @pieces;
    }
    return $total;
}

# Material, and a bonus for pieces near the middle
sub score {
    my ($side) = @_;
    my $total = 0;
    for my $square (@SQUARES) {
        my $piece = $squares[$square];
        next if $piece == EMPTY;
        my ($row, $column) = (int($square / 10) - 2, $square % 10 - 1);
        my $value = $VALUES[abs $piece] + min($row, 7 - $row) + min($column, 7 - $column);
        $total += $piece > 0 ? $value : -$value;
    }
    return $total * $side;
}

# The best score and its move, or no move if there is none
sub search {
    my ($side, $depth, $low, $high) = @_;
    return score($side) if $depth == 0;
    my $best;
    for my $move (moves($side)) {
        my @pieces = make(@$move);
        if (!in_check($side)) {
            my ($score) = search(-$side, $depth - 1, -$high, -$low);
            $best = $move if !$best || -$score > $low;
            $low = max($low, -$score);
        }
        @squares[@$move] = @pieces;
        last if $low >= $high;
    }
    return in_check($side) ? -30000 - $depth : 0 unless $best;
    return ($low, $best);
}

for my $test (
    ['start', 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR', 3],
    ['middle', 'r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R', 2],
    ['pawns', '8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8', 4],
    ['mate', '6k1/5ppp/8/8/8/8/5PPP/3R2K1', 3],
) {
    my ($name, $text, $depth) = @$test;
    set_board($text);
    my @counts = map { count_positions(1, $_) } 1 .. $depth;
    my ($score, $move) = search(1, 3, -100000, 100000);
    print "$name: @counts, best ", join('', map { square_name($_) } @$move), " with $score\n";
}
