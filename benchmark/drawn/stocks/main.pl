use strict;
use warnings;
use feature 'say';
use List::Util qw(max min reduce sum0);

my @NAMES = qw(AMBR BOLT CRUX DUNE ECHO FLUX);
my $DAYS = 60000;

my $state = 17;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

sub make_prices {
    my $price = 5000 + below(5000);
    return [map { $price = max(100, $price + below(201) - 100) } 1 .. $DAYS];
}

# The average of the last days, for each day; 0 while there are too few
sub averages {
    my ($prices, $days) = @_;
    my $total = 0;
    return [map {
        $total += $prices->[$_];
        $total -= $prices->[$_ - $days] if $_ >= $days;
        $_ >= $days - 1 ? int($total / $days) : 0;
    } 0 .. $#$prices];
}

# Buys when the short average goes above the long one, and sells when it falls below
sub trade {
    my ($prices, $short, $long) = @_;
    my (@trades, $bought);
    for my $i (1 .. $#$prices) {
        next unless $long->[$i - 1];
        if (!defined $bought && $short->[$i - 1] <= $long->[$i - 1] && $short->[$i] > $long->[$i]) {
            $bought = $i;
        } elsif (defined $bought && $short->[$i] < $long->[$i]) {
            push @trades, { bought => $bought, sold => $i, profit => $prices->[$i] - $prices->[$bought] };
            undef $bought;
        }
    }
    return @trades;
}

# The largest fall from a high, in thousandths
sub largest_fall {
    my ($high, $fall) = (0, 0);
    for my $price (@_) {
        $high = $price if $price > $high;
        $fall = max($fall, int(($high - $price) * 1000 / $high));
    }
    return $fall;
}

sub money {
    my $cents = shift;
    return sprintf "%s%d.%02d", $cents < 0 ? "-" : "", abs($cents) / 100, abs($cents) % 100;
}

sub sparkline {
    my ($width, @prices) = @_;
    my $step = int(@prices / $width);
    my @points = map { max @prices[$_ * $step .. ($_ + 1) * $step - 1] } 0 .. $width - 1;
    my ($low, $high) = (min(@points), max(@points));
    return join "", map { substr "_.-=*#", int(($_ - $low) * 5 / max(1, $high - $low)), 1 } @points;
}

my @stocks = map { { name => $_, prices => make_prices() } } @NAMES;
printf "%-7s%9s%9s%9s%9s%8s%8s%6s%11s\n", qw(stock first last low high fall trades won profit);
for my $stock (@stocks) {
    my $prices = $stock->{prices};
    my @trades = trade($prices, averages($prices, 20), averages($prices, 50));
    my $won = int(100 * (grep { $_->{profit} > 0 } @trades) / @trades);
    my $profit = sum0(map { $_->{profit} } @trades);
    @$stock{qw(trades profit)} = (\@trades, $profit);
    my $fall = largest_fall(@$prices);
    my @shown = map { money($_) } $prices->[0], $prices->[-1], min(@$prices), max(@$prices);
    printf "%-7s%9s%9s%9s%9s%8s%8d%5d%%%11s\n", $stock->{name}, @shown, sprintf("%d.%d%%", $fall / 10, $fall % 10), scalar @trades, $won, money($profit);
}
say "$_->{name} ", sparkline(60, @{ $_->{prices} }) for @stocks;
my $top = reduce { $b->{profit} > $a->{profit} ? $b : $a } @stocks;
my $best = reduce { $b->{profit} > $a->{profit} ? $b : $a } @{ $top->{trades} };
say "best: $top->{name}, with ", money($best->{profit}), " from day $best->{bought} to $best->{sold}";
my @index = map { my $day = $_; int(sum0(map { $_->{prices}[$day] } @stocks) / @stocks) } 0 .. $DAYS - 1;
printf "index: %s to %s, largest fall %d%%\n", money($index[0]), money($index[-1]), largest_fall(@index) / 10;
