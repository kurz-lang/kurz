use strict;
use warnings;
use feature 'say';
use List::Util qw(first max);

package Fraction;

use overload
    '+' => sub { fraction($_[0][0] * $_[1][1] + $_[1][0] * $_[0][1], $_[0][1] * $_[1][1]) },
    '-' => sub { fraction($_[0][0] * $_[1][1] - $_[1][0] * $_[0][1], $_[0][1] * $_[1][1]) },
    '*' => sub { fraction($_[0][0] * $_[1][0], $_[0][1] * $_[1][1]) },
    '/' => sub { fraction($_[0][0] * $_[1][1], $_[0][1] * $_[1][0]) },
    'neg' => sub { fraction(-$_[0][0], $_[0][1]) },
    'abs' => sub { fraction(abs $_[0][0], $_[0][1]) },
    'bool' => sub { $_[0][0] != 0 },
    '""' => sub { $_[0][1] == 1 ? $_[0][0] : "$_[0][0]/$_[0][1]" };

sub fraction {
    my ($top, $bottom) = (@_, 1);
    my ($x, $y) = (abs $top, abs $bottom);
    ($x, $y) = ($y, $x % $y) while $y;
    $x = -$x if $bottom < 0;
    return bless [$top / $x, $bottom / $x];
}

package main;

*fraction = \&Fraction::fraction;

my $state = 21;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

# Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
sub reduce_rows {
    my @rows = @_;
    my $determinant = fraction(1);
    for my $i (0 .. $#rows) {
        my $pivot = first { $rows[$_][$i] } $i .. $#rows;
        return fraction(0) unless defined $pivot;
        if ($pivot != $i) {
            my @other = @{ $rows[$i] };
            @{ $rows[$i] } = @{ $rows[$pivot] };
            @{ $rows[$pivot] } = @other;
            $determinant = -$determinant;
        }
        my $first = $rows[$i][$i];
        $determinant = $determinant * $first;
        $_ = $_ / $first for @{ $rows[$i] };
        for my $r (0 .. $#rows) {
            my $times = $rows[$r][$i];
            next if $r == $i || !$times;
            @{ $rows[$r] } = map { $rows[$r][$_] - $times * $rows[$i][$_] } 0 .. $#{ $rows[$r] };
        }
    }
    return $determinant;
}

sub solve {
    my ($matrix, $right) = @_;
    my @rows = map { [@{ $matrix->[$_] }, $right->[$_]] } 0 .. $#$matrix;
    my $determinant = reduce_rows(@rows);
    return $determinant, map { $_->[-1] } @rows;
}

sub inverse {
    my @matrix = @_;
    my @rows = map { my $i = $_; [@{ $matrix[$i] }, map { fraction($_ == $i ? 1 : 0) } 0 .. $#matrix] } 0 .. $#matrix;
    my $determinant = reduce_rows(@rows);
    return $determinant, map { [splice @$_, @matrix] } @rows;
}

sub multiply {
    my ($left, $right) = @_;
    my @result;
    for my $row (@$left) {
        push @result, [map {
            my $j = $_;
            my $sum = fraction(0);
            $sum = $sum + $row->[$_] * $right->[$_][$j] for 0 .. $#$row;
            $sum;
        } 0 .. $#{ $right->[0] }];
    }
    return @result;
}

sub show {
    my $width = max map { length "$_" } map { @$_ } @_;
    for my $row (@_) { say "  ", join " ", map { sprintf "%${width}s", $_ } @$row }
}

sub numbers { map { [map { fraction($_) } split] } split m{/}, shift }

my ($determinant, @answer) = solve([numbers("2 1 -1/-3 -1 2/-2 1 2")], [map { fraction($_) } 8, -11, -3]);
say "determinant $determinant, answer @answer";
my @matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2");
($determinant, my @other) = inverse(@matrix);
say "determinant $determinant, inverse:";
show(@other);
say "times the matrix:";
show(multiply(\@matrix, \@other));
say "determinant ", (solve([numbers("1 2/2 4")], [fraction(1), fraction(2)]))[0];

my ($total, $singular, $largest) = (fraction(0), 0, 0);
for (1 .. 3000) {
    my @made = map { [map { fraction(below(9) - 4) } 1 .. 4] } 1 .. 4;
    ($determinant, @answer) = solve(\@made, [map { fraction(below(9)) } 1 .. 4]);
    if (!$determinant) {
        $singular++;
        next;
    }
    $largest = max $largest, map { $_->[1] } @answer;
    $total = $total + abs $determinant;
}
say "$singular without an answer, largest denominator $largest, determinants together $total";
