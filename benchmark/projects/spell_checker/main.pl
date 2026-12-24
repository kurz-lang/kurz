# Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
use strict;
use warnings;
use List::Util qw(sum);

my $LIMIT = 2;
my @next = (0) x 26;    # 26 places for each node; 0 is no node
my @used = (0);         # how often the word that ends here is used

sub letters { return map { $_ - 97 } unpack 'C*', $_[0] }

sub add_word {
    my ($word, $used) = @_;
    my $node = 0;
    for my $c (letters($word)) {
        my $place = $node * 26 + $c;
        if (!$next[$place]) {
            $next[$place] = @used;
            push @next, (0) x 26;
            push @used, 0;
        }
        $node = $next[$place];
    }
    $used[$node] = $used;
}

sub has_word {
    my $node = 0;
    for my $c (letters($_[0])) {
        $node = $next[$node * 26 + $c] or return 0;
    }
    return $used[$node];
}

# $row has the distances between the text of this node and each start of the word
sub visit {
    my ($node, $text, $word, $row, $found) = @_;
    push @$found, [$row->[-1], $used[$node], $text] if $used[$node] && $row->[-1] <= $LIMIT;
    for my $letter (0 .. 25) {
        my $child = $next[$node * 26 + $letter] or next;
        my $last = $row->[0] + 1;
        my $nearest = $last;
        my @below = ($last);
        for my $i (0 .. $#$word) {
            my $distance = $row->[$i] + ($word->[$i] != $letter);
            $distance = $row->[$i + 1] + 1 if $row->[$i + 1] < $distance;
            $distance = $last + 1 if $last < $distance;
            push @below, $last = $distance;
            $nearest = $last if $last < $nearest;
        }
        visit($child, $text . chr($letter + 97), $word, \@below, $found) if $nearest <= $LIMIT;
    }
}

sub suggest {
    my ($word) = @_;
    my @found;
    visit(0, '', [letters($word)], [0 .. length $word], \@found);
    @found = sort { $a->[0] <=> $b->[0] || $b->[1] <=> $a->[1] || $a->[2] cmp $b->[2] } @found;
    $#found = 2 if @found > 3;
    return map { $_->[2] } @found;
}

open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
while (<$file>) {
    last if /^=====/;
    add_word(split);
}
my (%wrong, $total, $number);
while (my $line = <$file>) {
    $number++;
    for my $word (split ' ', $line) {
        $total++;
        next if has_word($word);
        print "line $number: $word -> ", join(', ', suggest($word)) || 'no idea', "\n" if !$wrong{$word}++;
    }
}
printf "%d words, %d wrong, %d different, %d nodes\n", $total, sum(values %wrong), scalar(keys %wrong), scalar @used;
my @often = sort { $wrong{$b} <=> $wrong{$a} || $a cmp $b } keys %wrong;
print "  $_ $wrong{$_}\n" for @often[0 .. 4];
