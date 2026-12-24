use strict;
use warnings;
use feature 'say';
use List::Util qw(max min sum0);

my @BRACKETS = ([100000, 0], [300000, 10], [700000, 20], [1500000, 32], [9**9**9, 45]);
my $PENSION = 5;
my $HOURS = 160;

sub percent_of { int($_[0] * $_[1] / 100) }

sub tax_on {
    my $amount = shift;
    my ($tax, $below) = (0, 0);
    for (@BRACKETS) {
        my ($limit, $percent) = @$_;
        return $tax + percent_of($amount - $below, $percent) if $amount <= $limit;
        $tax += percent_of($limit - $below, $percent);
        $below = $limit;
    }
}

sub make_payslip {
    my $person = shift;
    my $base = min($person->{hours}, $HOURS) * $person->{rate};
    my $overtime = int(max(0, $person->{hours} - $HOURS) * $person->{rate} * 3 / 2);
    my $gross = $base + $overtime;
    my $pension = percent_of($gross, $PENSION);
    my $tax = tax_on($gross - $pension);
    my $benefit = min($person->{children}, 3) * 5000;
    my $net = $gross - $pension - $tax + $benefit;
    return { %$person, base => $base, overtime => $overtime, gross => $gross, pension => $pension, tax => $tax, benefit => $benefit, net => $net };
}

sub money {
    my $cents = shift;
    my $whole = int($cents / 100);
    1 while $whole =~ s/^(\d+)(\d{3})/$1,$2/;
    return sprintf "%s.%02d", $whole, $cents % 100;
}

sub show {
    my $slip = shift;
    say "$slip->{name} ($slip->{department}), $slip->{hours} hours at ", money($slip->{rate});
    my @lines = (["base pay", $slip->{base}], ["overtime", $slip->{overtime}], ["pension", -$slip->{pension}], ["tax", -$slip->{tax}], ["children", $slip->{benefit}]);
    for (@lines) {
        my ($label, $amount) = @$_;
        printf "  %-12s%s%12s\n", $label, $amount < 0 ? "-" : " ", money(abs $amount) if $amount;
    }
    printf "  %-12s %12s\n", "to pay", money($slip->{net});
}

my $state = 11;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

my @FIRST = qw(Ana Bo Cy Dee Eli Fay Gus Hal);
my @DEPARTMENTS = qw(sales design support code cooking);
my (@slips, %departments);
for my $i (1 .. 60000) {
    my $name = "$FIRST[below(8)] $i";
    my $department = $DEPARTMENTS[below(5)];
    my $rate = 1200 + below(9000);
    my $hours = 100 + below(100);
    push @slips, make_payslip({ name => $name, department => $department, rate => $rate, hours => $hours, children => below(5) });
}
show($_) for @slips[0 .. 2];
my $ROW = "%-12s%7s%18s%16s%14s\n";
printf $ROW, "department", "people", "gross", "tax", "average net";
push @{ $departments{ $_->{department} } }, $_ for @slips;
for my $name (sort keys %departments) {
    my @group = @{ $departments{$name} };
    my ($gross, $tax, $net) = map { my $field = $_; sum0(map { $_->{$field} } @group) } qw(gross tax net);
    printf $ROW, $name, scalar @group, money($gross), money($tax), money(int($net / @group));
}
my @best = (sort { $b->{net} <=> $a->{net} || $a->{name} cmp $b->{name} } @slips)[0 .. 2];
say "best paid: ", join ", ", map { "$_->{name} " . money($_->{net}) } @best;
