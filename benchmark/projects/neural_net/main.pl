# A small neural network that learns whether a point lies inside a ring
use strict;
use warnings;

my ($INPUTS, $HIDDEN) = (4, 16);
my $RATE = 0.02;
my $state = 2026;

# A random number from -1 to 1
sub random {
    $state = $state * 16807 % 2147483647;
    return $state / 1073741823.5 - 1;
}

sub new_layer {
    my ($inputs, $outputs) = @_;
    return {weights => [map { [map { random() * 0.5 } 1 .. $inputs] } 1 .. $outputs], biases => [(0) x $outputs]};
}

sub layer_forward {
    my ($layer, $values) = @_;
    my @result;
    for my $o (0 .. $#{$layer->{biases}}) {
        my ($weights, $total) = ($layer->{weights}[$o], $layer->{biases}[$o]);
        $total += $weights->[$_] * $values->[$_] for 0 .. $#$values;
        push @result, $total;
    }
    return \@result;
}

# Changes the weights and gives the error of each input
sub layer_learn {
    my ($layer, $values, $errors) = @_;
    my @back = (0) x @$values;
    for my $o (0 .. $#$errors) {
        my $error = $errors->[$o] or next;
        my ($weights, $change) = ($layer->{weights}[$o], $RATE * $error);
        for my $i (0 .. $#$values) {
            $back[$i] += $weights->[$i] * $error;
            $weights->[$i] -= $change * $values->[$i];
        }
        $layer->{biases}[$o] -= $change;
    }
    return \@back;
}

# The values that go into each layer, and the answer at the end
sub forward {
    my ($layers, $values) = @_;
    my @steps = ($values);
    for my $i (0 .. $#$layers) {
        $values = layer_forward($layers->[$i], $values);
        $values = [map { $_ > 0 ? $_ : 0 } @$values] if $i < $#$layers;
        push @steps, $values;
    }
    return @steps;
}

sub answer {
    my @steps = forward(@_);
    return $steps[-1][0];
}

sub learn {
    my ($layers, $values, $wanted) = @_;
    my @steps = forward($layers, $values);
    my $difference = $steps[-1][0] - $wanted;
    my $errors = [$difference];
    for my $i (reverse 0 .. $#$layers) {
        my $back = layer_learn($layers->[$i], $steps[$i], $errors);
        $errors = [map { $steps[$i][$_] > 0 ? $back->[$_] : 0 } 0 .. $#$back];
    }
    return $difference**2;
}

sub make_point {
    my ($x, $y) = (random(), random());
    my $far = $x * $x + $y * $y;
    return {values => [$x, $y, $x * $x, $y * $y], wanted => $far > 0.2 && $far < 0.8 ? 1 : -1};
}

my @training = map { make_point() } 1 .. 500;
my @tests = map { make_point() } 1 .. 200;
my $network = [new_layer($INPUTS, $HIDDEN), new_layer($HIDDEN, $HIDDEN), new_layer($HIDDEN, 1)];

sub right {
    return scalar grep { (answer($network, $_->{values}) > 0) == ($_->{wanted} > 0) } @tests;
}

printf "before: %d of %d right\n", right(), scalar @tests;
for my $epoch (1 .. 12) {
    my $loss = 0;
    $loss += learn($network, $_->{values}, $_->{wanted}) for @training;
    printf "epoch %2d: loss %.4f, %d of %d right\n", $epoch, $loss / @training, right(), scalar @tests;
}
for my $row (-6 .. 6) {
    for my $column (-12 .. 12) {
        my ($x, $y) = ($column / 12, $row / 6);
        print answer($network, [$x, $y, $x * $x, $y * $y]) > 0 ? '#' : '.';
    }
    print "\n";
}
