# Solves sudokus: always tries the empty cell with the fewest possible digits
package Sudoku;
use strict;
use warnings;

# The row, column and box of each cell
my @PLACES = map { my ($row, $column) = (int($_ / 9), $_ % 9); [$row, $column, int($row / 3) * 3 + int($column / 3)] } 0 .. 80;

sub new {
    my ($class, $text) = @_;
    my $self = bless {cells => [(0) x 81], tries => 0}, $class;
    $self->{$_} = [map { [] } 1 .. 9] for qw(rows columns boxes);
    my @digits = split //, $text;
    for my $cell (0 .. 80) {
        $self->put($cell, $digits[$cell], 1) if $digits[$cell];
    }
    return $self;
}

sub put {
    my ($self, $cell, $digit, $is_there) = @_;
    my ($row, $column, $box) = @{$PLACES[$cell]};
    $self->{cells}[$cell] = $is_there ? $digit : 0;
    $self->{rows}[$row][$digit] = $self->{columns}[$column][$digit] = $self->{boxes}[$box][$digit] = $is_there;
}

sub possible {
    my ($self, $cell) = @_;
    my ($row, $column, $box) = @{$PLACES[$cell]};
    my ($in_row, $in_column, $in_box) = ($self->{rows}[$row], $self->{columns}[$column], $self->{boxes}[$box]);
    return grep { !($in_row->[$_] || $in_column->[$_] || $in_box->[$_]) } 1 .. 9;
}

# How many solutions there are, but at most 2
sub solve {
    my ($self) = @_;
    my ($best_cell, @best);
    for my $cell (0 .. 80) {
        next if $self->{cells}[$cell];
        my @digits = $self->possible($cell);
        if (!defined $best_cell || @digits < @best) {
            ($best_cell, @best) = ($cell, @digits);
            last if @digits < 2;
        }
    }
    if (!defined $best_cell) {
        $self->{solution} = join '', @{$self->{cells}};
        return 1;
    }
    my $found = 0;
    for my $digit (@best) {
        $self->{tries}++;
        $self->put($best_cell, $digit, 1);
        $found += $self->solve;
        $self->put($best_cell, $digit, 0);
        last if $found > 1;
    }
    return $found;
}

package main;

my ($total, $number) = (0, 0);
open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
while (my $line = <$file>) {
    $line =~ s/\s+$//;
    my $sudoku = Sudoku->new($line);
    my $found = $sudoku->solve;
    $total += $sudoku->{tries};
    if (++$number == 1) {
        my $row = 0;
        for my $digits ($sudoku->{solution} =~ /.{9}/g) {
            print "------+-------+------\n" if $row == 3 || $row == 6;
            print join(' | ', map { join ' ', split // } $digits =~ /.{3}/g), "\n";
            $row++;
        }
    }
    my $result = $found == 1 ? 'one solution' : 'more solutions';
    printf "%2d %s %s, %d tries\n", $number, $sudoku->{solution}, $result, $sudoku->{tries};
}
print "$total tries\n";
