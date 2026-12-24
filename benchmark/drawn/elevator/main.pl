use strict;
use warnings;
use feature 'say';
use List::Util qw(any max sum0);

package Building;

use constant { FLOORS => 24, CAPACITY => 6 };

sub new {
    my ($class, $count) = @_;
    my @lifts = map { { floor => $_ * 5, direction => 0, riders => [], moved => 0 } } 0 .. $count - 1;
    return bless { waiting => [map { [] } 1 .. FLOORS], lifts => \@lifts, waits => [], trips => [] }, $class;
}

# People get out, then others get in while there is room
sub stop {
    my ($self, $lift, $time) = @_;
    my $floor = $lift->{floor};
    push @{ $self->{trips} }, map { $time - $_->{time} } grep { $_->{target} == $floor } @{ $lift->{riders} };
    my @riders = grep { $_->{target} != $floor } @{ $lift->{riders} };
    my $queue = $self->{waiting}[$floor];
    while (@$queue && @riders < CAPACITY) {
        my $person = shift @$queue;
        push @{ $self->{waits} }, $time - $person->{time};
        push @riders, $person;
    }
    $lift->{riders} = \@riders;
}

# The floors where this lift has something to do
sub goals {
    my ($self, $lift) = @_;
    my @goals = map { $_->{target} } @{ $lift->{riders} };
    push @goals, grep { @{ $self->{waiting}[$_] } } 0 .. FLOORS - 1 if @{ $lift->{riders} } < CAPACITY;
    return @goals;
}

# It goes on in its direction while there is a goal, and otherwise to the nearest one
sub choose {
    my ($self, $lift) = @_;
    my ($floor, $direction) = @$lift{qw(floor direction)};
    my @goals = $self->goals($lift) or return 0;
    return $direction if List::Util::any { ($_ - $floor) * $direction > 0 } @goals;
    my ($nearest) = sort { abs($a - $floor) <=> abs($b - $floor) || $a <=> $b } @goals;
    return $nearest <=> $floor;
}

sub run {
    my ($self, @people) = @_;
    my ($time, $arrived) = (0, 0);
    while (@{ $self->{trips} } < @people) {
        while ($arrived < @people && $people[$arrived]{time} <= $time) {
            push @{ $self->{waiting}[$people[$arrived]{start}] }, $people[$arrived];
            $arrived++;
        }
        for my $lift (@{ $self->{lifts} }) {
            $self->stop($lift, $time);
            $lift->{direction} = $self->choose($lift);
            $lift->{floor} += $lift->{direction};
            $lift->{moved} += abs $lift->{direction};
        }
        $time++;
    }
    return $time;
}

package main;

my $state = 5;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

sub make_people {
    my $time = 0;
    return map {
        $time += below(5);
        my $start = below(3) == 0 ? 0 : below(Building::FLOORS);
        { time => $time, start => $start, target => ($start + 1 + below(Building::FLOORS - 1)) % Building::FLOORS }
    } 1 .. $_[0];
}

my @people = make_people(4000);
printf "%d people, the last one comes at %d\n", scalar @people, $people[-1]{time};
for my $count (2 .. 5) {
    my $building = Building->new($count);
    my $end = $building->run(@people);
    my @waits = sort { $a <=> $b } @{ $building->{waits} };
    my @trips = @{ $building->{trips} };
    say "$count lifts: done at $end";
    printf "  wait: average %d, half below %d, longest %d\n", sum0(@waits) / @waits, $waits[@waits / 2], $waits[-1];
    printf "  trip: average %d, longest %d\n", sum0(@trips) / @trips, max(@trips);
    say "  floors moved: ", join " ", map { $_->{moved} } @{ $building->{lifts} };
}
