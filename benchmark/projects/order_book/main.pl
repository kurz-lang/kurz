# A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
use strict;
use warnings;
use List::Util qw(min max sum);
use constant {ORDERS => 60000, TRADERS => 40, BIG => 1000000};

my $state = 42;

sub below {
    $state = $state * 16807 % 2147483647;
    return $state % $_[0];
}

# A heap of numbers with the smallest first
sub heap_push {
    my ($heap, $value) = @_;
    my $i = @$heap;
    while ($i > 0) {
        my $parent = ($i - 1) >> 1;
        last if $heap->[$parent] <= $value;
        $heap->[$i] = $heap->[$parent];
        $i = $parent;
    }
    $heap->[$i] = $value;
}

sub heap_pop {
    my ($heap) = @_;
    my ($value, $size, $i) = (pop @$heap, scalar @$heap, 0);
    return if $size == 0;
    while ((my $child = $i * 2 + 1) < $size) {
        $child++ if $child + 1 < $size && $heap->[$child + 1] < $heap->[$child];
        last if $heap->[$child] >= $value;
        $heap->[$i] = $heap->[$child];
        $i = $child;
    }
    $heap->[$i] = $value;
}

my @orders;
my (@buys, @sells);    # heaps of price * BIG + number, where buys use the negative price
my @traders = map { {cash => 0, shares => 0, trades => 0} } 1 .. TRADERS;
my ($trades, $volume, $last) = (0, 0, 1000);

sub new_candle {
    my ($price) = @_;
    return {open => $price, high => $price, low => $price, close => $price, volume => 0};
}
my $candle = new_candle($last);

# The best order that is still open, or undef
sub best {
    my ($heap) = @_;
    while (@$heap) {
        my $order = $orders[$heap->[0] % BIG];
        return $order if $order->{left} > 0;
        heap_pop($heap);
    }
    return;
}

sub trade {
    my ($order, $other) = @_;
    my ($amount, $price) = (min($order->{left}, $other->{left}), $other->{price});
    for my $side ($order, $other) {
        my ($account, $shares) = ($traders[$side->{trader}], $side->{is_buy} ? $amount : -$amount);
        $side->{left} -= $amount;
        $account->{cash} -= $shares * $price;
        $account->{shares} += $shares;
        $account->{trades}++;
    }
    $trades++;
    $volume += $amount;
    $last = $price;
    $candle->{high} = max($candle->{high}, $price);
    $candle->{low} = min($candle->{low}, $price);
    $candle->{close} = $price;
    $candle->{volume} += $amount;
}

sub add_order {
    my ($order) = @_;
    push @orders, $order;
    my ($is_buy, $price) = @$order{qw(is_buy price)};
    while ($order->{left} > 0) {
        my $other = best($is_buy ? \@sells : \@buys) or last;
        last if $is_buy ? $price < $other->{price} : $price > $other->{price};
        trade($order, $other);
    }
    return if $order->{left} == 0;
    if ($is_buy) { heap_push(\@buys, (BIG - $price) * BIG + $#orders) }
    else { heap_push(\@sells, $price * BIG + $#orders) }
}

my $cancelled = 0;
print "  open  high   low close  volume\n";
for my $i (1 .. ORDERS) {
    my $kind = below(10);
    if ($kind == 0 && @orders) {
        my $order = $orders[below(scalar @orders)];
        if ($order->{left} > 0) {
            $order->{left} = 0;
            $cancelled++;
        }
    } else {
        my $is_buy = below(2) == 0;
        my $price = $last + below(41) - 20;
        $price = $is_buy ? BIG - 1 : 1 if $kind == 1;    # at any price
        my $order = {trader => below(TRADERS), is_buy => $is_buy, price => max($price, 1), left => below(100) + 1};
        add_order($order);
        $order->{left} = 0 if $kind == 1;
    }
    if ($i % 5000 == 0) {
        printf "%6d%6d%6d%6d%8d\n", @$candle{qw(open high low close volume)};
        $candle = new_candle($candle->{close});
    }
}
print "$trades trades, $volume shares, $cancelled cancelled\n";
print "best buy ", best(\@buys)->{price}, ", best sell ", best(\@sells)->{price}, ", last $last\n";
my @worth = map { $_->{cash} + $_->{shares} * $last } @traders;
my @ranking = sort { $worth[$b] <=> $worth[$a] || $a <=> $b } 0 .. $#traders;
printf "trader %2d: %9d, %6d shares, %5d trades\n", $_, $worth[$_], @{$traders[$_]}{qw(shares trades)} for @ranking[0 .. 4];
print "total ", sum(@worth), "\n";
