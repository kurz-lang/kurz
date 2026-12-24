# A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
# Numbers are plain; the others are blessed: Symbol, Bool, Pair [first, rest], Function [names, body, scope]
use strict;
use warnings;
no warnings 'recursion';

my $EMPTY = bless [], 'Empty';
my ($TRUE, $FALSE) = map { my $name = $_; bless \$name, 'Bool' } 'true', 'false';

sub truth { return $_[0] ? $TRUE : $FALSE }
sub pair { return bless [@_], 'Pair' }

sub items {
    my ($list) = @_;
    my @result;
    while ($list != $EMPTY) {
        push @result, $list->[0];
        $list = $list->[1];
    }
    return @result;
}

sub make_list {
    my $result = $EMPTY;
    $result = pair($_, $result) for reverse @_;
    return $result;
}

my @tokens;

sub parse {
    my $token = shift @tokens;
    if ($token eq '(') {
        my @values;
        push @values, parse() while $tokens[0] ne ')';
        shift @tokens;
        return make_list(@values);
    }
    return truth($token eq 'true') if $token eq 'true' || $token eq 'false';
    return $token =~ /^\d+$/ ? $token + 0 : bless \$token, 'Symbol';
}

# A scope is [values, outer]
sub look_up {
    my ($name, $scope) = @_;
    for (; $scope; $scope = $scope->[1]) {
        return $scope->[0]{$name} if exists $scope->[0]{$name};
    }
    die "$name is not defined";
}

my %BUILT_IN = (
    '+'      => sub { $_[0] + $_[1] },
    '-'      => sub { $_[0] - $_[1] },
    '*'      => sub { $_[0] * $_[1] },
    '/'      => sub { int($_[0] / $_[1]) },
    'mod'    => sub { $_[0] % $_[1] },
    '<'      => sub { truth($_[0] < $_[1]) },
    '='      => sub { truth($_[0] == $_[1]) },
    'not'    => sub { truth($_[0] == $FALSE) },
    'cons'   => \&pair,
    'first'  => sub { $_[0][0] },
    'rest'   => sub { $_[0][1] },
    'empty?' => sub { truth($_[0] == $EMPTY) },
    'list'   => \&make_list,
);

sub evaluate {
    my ($code, $scope) = @_;
    while (1) {    # a call in the last place goes round again instead of deeper
        my $kind = ref $code;
        return look_up($$code, $scope) if $kind eq 'Symbol';
        return $code if $kind ne 'Pair';
        my ($first, @rest) = items($code);
        my $name = ref $first eq 'Symbol' ? $$first : '';
        if ($name eq 'quote') {
            return $rest[0];
        } elsif ($name eq 'if') {
            $code = evaluate($rest[0], $scope) != $FALSE ? $rest[1] : $rest[2];
        } elsif ($name eq 'define') {
            $scope->[0]{${$rest[0]}} = evaluate($rest[1], $scope);
            return $EMPTY;
        } elsif ($name eq 'lambda') {
            return bless [[map { $$_ } items($rest[0])], $rest[1], $scope], 'Function';
        } else {
            my $called = evaluate($first, $scope);
            my @inputs = map { evaluate($_, $scope) } @rest;
            return $called->(@inputs) if ref $called eq 'CODE';
            my ($names, $body, $outer) = @$called;
            my %values;
            @values{@$names} = @inputs;
            ($code, $scope) = ($body, [\%values, $outer]);
        }
    }
}

sub show {
    my ($value) = @_;
    my $kind = ref $value or return $value;
    return $$value if $kind eq 'Symbol' || $kind eq 'Bool';
    return '(' . join(' ', map { show($_) } items($value)) . ')';
}

open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
@tokens = do { local $/; <$file> } =~ /[()]|[^\s()]+/g;
my $top = [{%BUILT_IN}];
while (@tokens) {
    my $code = parse();
    my $result = evaluate($code, $top);
    my $is_define = ref $code eq 'Pair' && ref $code->[0] eq 'Symbol' && ${$code->[0]} eq 'define';
    print show($result), "\n" unless $is_define;
}
