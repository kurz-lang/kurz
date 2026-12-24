use strict;
use warnings;
use feature 'say';
use List::Util qw(sum0 uniq);

my @WORDS = qw(cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx);

# The words that differ in one letter, for each word
sub neighbours {
    my %groups;
    my %near = map { $_ => [] } @_;
    for my $word (@_) {
        for my $i (0 .. length($word) - 1) {
            push @{ $groups{ substr($word, 0, $i) . "_" . substr($word, $i + 1) } }, $word;
        }
    }
    for my $group (values %groups) {
        for my $word (@$group) {
            push @{ $near{$word} }, grep { $_ ne $word } @$group;
        }
    }
    @$_ = sort @$_ for values %near;
    return \%near;
}

# Every word that can be reached, with the word before it, and the words in order
sub explore {
    my ($near, $start) = @_;
    my %before = ($start => "");
    my @queue = ($start);
    for (my $i = 0; $i < @queue; $i++) {
        for my $other (@{ $near->{ $queue[$i] } }) {
            next if exists $before{$other};
            $before{$other} = $queue[$i];
            push @queue, $other;
        }
    }
    return \%before, @queue;
}

sub ladder {
    my ($before, $word) = @_;
    my @path;
    for (; $word; $word = $before->{$word}) { unshift @path, $word }
    return @path;
}

sub show {
    my ($near, $start, $end) = @_;
    my ($before) = explore($near, $start);
    return say "$start to $end: no way" unless exists $before->{$end};
    my @path = ladder($before, $end);
    say "$start to $end in $#path: @path";
}

my $state = 3;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

my $near = neighbours(@WORDS);
show($near, @$_) for [qw(cold warm)], [qw(lead gold)], [qw(wise fool)], [qw(zebu onyx)];
my (%seen, @sizes);
for my $word (@WORDS) {
    next if $seen{$word};
    my (undef, @group) = explore($near, $word);
    $seen{$_} = 1 for @group;
    push @sizes, scalar @group;
}
say "groups: ", join " ", sort { $b <=> $a } @sizes;

my @made = uniq map { join "", map { substr "aeiolnrst", below(9), 1 } 1 .. 5 } 1 .. 6000;
$near = neighbours(@made);
printf "%d made words, %d pairs\n", scalar @made, sum0(map { scalar @$_ } values %$near) / 2;
my @longest;
for my $start (@made[0 .. 39]) {
    my ($before, @queue) = explore($near, $start);
    my @path = ladder($before, $queue[-1]);
    @longest = @path if @path > @longest;
}
say "longest: @longest";
