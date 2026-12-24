# Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
use strict;
use warnings;
use integer;
use List::Util qw(sum);
use constant BASE => 10000;

sub trim {
    my ($parts) = @_;
    pop @$parts while @$parts > 1 && $parts->[-1] == 0;
    return $parts;
}

sub add {
    my ($a, $b) = @_;
    ($a, $b) = ($b, $a) if @$a < @$b;
    my ($carry, @result) = (0);
    for my $i (0 .. $#$a) {
        $carry += $a->[$i] + ($b->[$i] // 0);
        push @result, $carry % BASE;
        $carry /= BASE;
    }
    push @result, $carry if $carry;
    return \@result;
}

# a - b, where a is not smaller than b
sub subtract {
    my ($a, $b) = @_;
    my ($borrow, @result) = (0);
    for my $i (0 .. $#$a) {
        my $part = $a->[$i] - $borrow - ($b->[$i] // 0);
        $borrow = $part < 0 ? 1 : 0;
        push @result, $part + BASE * $borrow;
    }
    return trim(\@result);
}

sub multiply {
    my ($a, $b) = @_;
    my @result = (0) x (@$a + @$b);
    for my $i (0 .. $#$a) {
        my ($x, $carry, $place) = ($a->[$i], 0, $i);
        for my $y (@$b) {
            $carry += $result[$place] + $x * $y;
            $result[$place++] = $carry % BASE;
            $carry /= BASE;
        }
        $result[$place] = $carry;
    }
    return trim(\@result);
}

sub divide {
    my ($a, $small) = @_;
    my ($rest, @result) = (0);
    for my $i (reverse 0 .. $#$a) {
        $rest = $rest * BASE + $a->[$i];
        $result[$i] = $rest / $small;
        $rest %= $small;
    }
    return trim(\@result);
}

sub is_zero { return @{$_[0]} == 1 && $_[0][0] == 0 }

sub power {
    my ($a, $times) = @_;
    my $result = [1];
    while ($times) {
        $result = multiply($result, $a) if $times % 2;
        $a = multiply($a, $a);
        $times /= 2;
    }
    return $result;
}

sub text {
    my ($first, @others) = reverse @{$_[0]};
    return join '', $first, map { sprintf '%04d', $_ } @others;
}

sub factorial {
    my $result = [1];
    $result = multiply($result, [$_]) for 2 .. $_[0];
    return $result;
}

sub fibonacci {
    my ($a, $b) = ([0], [1]);
    ($a, $b) = ($b, add($a, $b)) for 1 .. $_[0];
    return $a;
}

# The arctangent of 1/x, times one
sub arctangent {
    my ($x, $one) = @_;
    my $term = divide($one, $x);
    my ($total, $n, $is_minus) = ($term, 1, 0);
    while (!is_zero($term)) {
        $term = divide($term, $x * $x);
        $n += 2;
        $is_minus = !$is_minus;
        my $part = divide($term, $n);
        $total = $is_minus ? subtract($total, $part) : add($total, $part);
    }
    return $total;
}

sub pi {
    my ($digits) = @_;
    my $one = power([10], $digits + 8);
    my ($a, $b) = (multiply(arctangent(5, $one), [16]), multiply(arctangent(239, $one), [4]));
    return substr text(subtract($a, $b)), 0, $digits + 1;
}

sub show {
    my ($name, $number) = @_;
    my $sum = sum(split //, $number);
    print "$name: ", length $number, " digits, sum $sum, ", substr($number, 0, 20), '...', substr($number, -20), "\n";
}

show('900!', text(factorial(900)));
show('fibonacci 6000', text(fibonacci(6000)));
show('7^3000', text(power([7], 3000)));
show('pi', pi(1000));
print join(' ', /.{10}/g), "\n" for substr(pi(300), 1) =~ /.{50}/g;
my $left = multiply(factorial(60), power([3], 100));
my $right = add(subtract($left, fibonacci(300)), fibonacci(300));
print text($left) eq text($right) ? 'same' : 'different', ' ', text(divide($left, 9999)), "\n";
