use strict;
use warnings;
use feature 'say';
use List::Util 'sum0';

package Bank;

use constant DAILY_LIMIT => 90000;

sub new { bless { accounts => {} }, shift }

sub open_account {
    my ($self, $name, $overdraft, $balance) = @_;
    $self->{accounts}{$name} = { name => $name, overdraft => $overdraft, balance => $balance, sent_today => 0, last_day => 0, moves => [] };
}

sub find { $_[0]{accounts}{$_[1]} // die "unknown account\n" }

sub total { List::Util::sum0(map { $_->{balance} } values %{ $_[0]{accounts} }) }

sub transfer {
    my ($self, $day, $source, $target, $amount) = @_;
    my ($from, $to) = ($self->find($source), $self->find($target));
    die "same account\n" if $from == $to;
    die "not enough money\n" if $from->{balance} - $amount < -$from->{overdraft};
    @$from{qw(last_day sent_today)} = ($day, 0) if $from->{last_day} != $day;
    die "daily limit\n" if $from->{sent_today} + $amount > DAILY_LIMIT;
    $from->{sent_today} += $amount;
    $from->{balance} -= $amount;
    $to->{balance} += $amount;
    push @{ $from->{moves} }, [$day, "to $target", -$amount, $from->{balance}];
    push @{ $to->{moves} }, [$day, "from $source", $amount, $to->{balance}];
}

package main;

sub money {
    my $cents = shift;
    return sprintf "%s%d.%02d", $cents < 0 ? "-" : "", abs($cents) / 100, abs($cents) % 100;
}

sub statement {
    my ($account, $count) = @_;
    say "Statement for $account->{name}";
    my @moves = @{ $account->{moves} };
    for (@moves[-$count .. -1]) {
        my ($day, $text, $amount, $balance) = @$_;
        printf "  day %-4d%-12s%10s%12s\n", $day, $text, money($amount), money($balance);
    }
    my @amounts = map { $_->[2] } @moves;
    my ($received, $sent) = (sum0(grep { $_ > 0 } @amounts), -sum0(grep { $_ < 0 } @amounts));
    printf "  %d moves, received %s, sent %s\n", scalar @moves, money($received), money($sent);
}

my $state = 7;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

my $bank = Bank->new;
for my $i (0 .. 39) {
    my $overdraft = below(5) * 10000;
    $bank->open_account("acc$i", $overdraft, 50000 + below(100000));
}
my $start = $bank->total;
my (%refused, $done);
for my $i (0 .. 199999) {
    my $source = "acc" . below(41);
    my $target = "acc" . below(40);
    my $amount = below(30000) + 1;
    if (eval { $bank->transfer(int($i / 400) + 1, $source, $target, $amount); 1 }) {
        $done++;
    } else {
        chomp(my $problem = $@);
        $refused{$problem}++;
    }
}
say "$done transfers done";
printf "%6d refused: %s\n", $refused{$_}, $_ for sort keys %refused;
statement($bank->find("acc7"), 5);
statement($bank->find("acc12"), 3);
my @richest = (sort { $b->{balance} <=> $a->{balance} || $a->{name} cmp $b->{name} } values %{ $bank->{accounts} })[0 .. 2];
say "richest: ", join ", ", map { "$_->{name} " . money($_->{balance}) } @richest;
say "money is ", $bank->total == $start ? "all there" : "lost";
