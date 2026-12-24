# Compares two texts line by line and shows the changes like diff -u
use strict;
use warnings;
use List::Util qw(min max);

my $CONTEXT = 3;

# $table[$i][$j] is the length of the longest common part of old from i and new from j
sub common_lengths {
    my ($old, $new) = @_;
    my @table;
    $table[@$old] = [(0) x (@$new + 1)];
    for my $i (reverse 0 .. $#$old) {
        my ($line, $below, @row) = ($old->[$i], $table[$i + 1]);
        $row[@$new] = 0;
        for my $j (reverse 0 .. $#$new) {
            $row[$j] =
                  $line == $new->[$j]           ? $below->[$j + 1] + 1
                : $below->[$j] >= $row[$j + 1] ? $below->[$j]
                :                                 $row[$j + 1];
        }
        $table[$i] = \@row;
    }
    return \@table;
}

# A list of [sign, line]
sub compare {
    my ($old, $new) = @_;
    my %numbers;
    my @a = map { $numbers{$_} //= keys %numbers } @$old;
    my @b = map { $numbers{$_} //= keys %numbers } @$new;
    my $table = common_lengths(\@a, \@b);
    my ($i, $j, @changes) = (0, 0);
    while ($i < @a || $j < @b) {
        if ($i < @a && $j < @b && $a[$i] == $b[$j]) {
            push @changes, [' ', $old->[$i++]];
            $j++;
        } elsif ($j == @b || $i < @a && $table->[$i + 1][$j] >= $table->[$i][$j + 1]) {
            push @changes, ['-', $old->[$i++]];
        } else {
            push @changes, ['+', $new->[$j++]];
        }
    }
    return @changes;
}

sub count {
    my ($sign, @changes) = @_;
    return scalar grep { $_->[0] eq $sign } @changes;
}

# Prints each group of changes with the lines around it
sub show {
    my @changes = @_;
    my @changed = grep { $changes[$_][0] ne ' ' } 0 .. $#changes;
    my ($groups, $old_line, $new_line, $at, $next) = (0, 1, 1, 0, 0);
    while ($next < @changed) {
        my $start = max($changed[$next] - $CONTEXT, 0);
        $next++ while $next < $#changed && $changed[$next + 1] - $changed[$next] <= 2 * $CONTEXT;
        my $end = min($changed[$next++] + $CONTEXT, $#changes);
        $old_line += $start - $at;
        $new_line += $start - $at;
        my @part = @changes[$start .. $end];
        my ($old_count, $new_count) = (@part - count('+', @part), @part - count('-', @part));
        print "@@ -$old_line,$old_count +$new_line,$new_count @@\n";
        print @$_, "\n" for @part;
        $old_line += $old_count;
        $new_line += $new_count;
        $at = $end + 1;
        $groups++;
    }
    return $groups;
}

open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
my (@old, @new);
my $lines = \@old;
while (my $line = <$file>) {
    $line =~ s/\r?\n//;
    if ($line eq '=====') { $lines = \@new }
    else { push @$lines, $line }
}
my @changes = compare(\@old, \@new);
my $groups = show(@changes);
my ($added, $removed) = (count('+', @changes), count('-', @changes));
print "$groups groups, $added lines added, $removed removed, ", @changes - $added - $removed, " the same\n";
