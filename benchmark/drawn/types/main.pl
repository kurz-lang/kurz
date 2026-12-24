use strict;
use warnings;
use feature 'say';
use List::Util 'any';

my @SOURCE = split /\n/, 'fn add(a: int, b: int): int = a + b
fn is_big(n: int): bool = n > 100
fn pick(yes: bool, a: text, b: text): text = if yes then a else b
let total = add(3, 4 * 5) - 1
let name = pick(is_big(total), "big", "small")
let bad = total + name
let worse = add(1)
let list = [1, 2, total]
let first = list[0] + 1
let mixed = [1, "two"]
let odd = if total then 1 else 2
let both = if is_big(3) and not (total == 4) then list else [5]
let label = "n" + "m"
fn twice(n: int): text = n * 2
let lost = missing + 1
let same = [is_big(1)] == [true]
let deep = [[1], [2, 3]][1][0] * 2
let end = )';
my @LEVELS = (["or"], ["and"], ["==", "<", ">", "<=", ">="], ["+", "-"], ["*", "/"]);

package Parser;

sub new {
    my ($class, $line) = @_;
    return bless { tokens => [$line =~ /\d+|\w+|"[^"]*"|[=<>]=|\S/g, ""], pos => 0 }, $class;
}

sub next { $_[0]{tokens}[$_[0]{pos}] }

sub take { $_[0]{tokens}[$_[0]{pos}++] }

sub expect {
    my ($self, $wanted) = @_;
    my $found = $self->take;
    die "expected $wanted, found ", $found eq "" ? "the end" : $found, "\n" if $found ne $wanted;
}

sub type {
    my $self = shift;
    my $name = $self->take;
    if ($name eq "[") {
        my $inner = $self->type;
        $self->expect("]");
        return "[$inner]";
    }
    die "unknown type $name\n" if $name !~ /^(int|bool|text)$/;
    return $name;
}

sub expression {
    my $self = shift;
    return $self->binary(0) if $self->next ne "if";
    $self->take;
    my $test = $self->expression;
    $self->expect("then");
    my $yes = $self->expression;
    $self->expect("else");
    return ["if", $test, $yes, $self->expression];
}

sub binary {
    my ($self, $level) = @_;
    return $self->after($self->value) if $level == @LEVELS;
    my $left = $self->binary($level + 1);
    while (List::Util::any { $_ eq $self->next } @{ $LEVELS[$level] }) {
        my $sign = $self->take;
        $left = ["binary", $sign, $left, $self->binary($level + 1)];
    }
    return $left;
}

sub many {
    my ($self, $end) = @_;
    my @parts;
    while ($self->next ne $end) {
        $self->expect(",") if @parts;
        push @parts, $self->expression;
    }
    $self->take;
    return \@parts;
}

sub after {
    my ($self, $value) = @_;
    while ($self->next eq "[") {
        $self->take;
        $value = ["index", $value, $self->expression];
        $self->expect("]");
    }
    return $value;
}

sub value {
    my $self = shift;
    my $token = $self->take;
    return ["known", "int"] if $token =~ /^\d/;
    return ["known", "text"] if $token =~ /^"/;
    return ["known", "bool"] if $token =~ /^(true|false)$/;
    return ["not", $self->after($self->value)] if $token eq "not";
    return ["list", $self->many("]")] if $token eq "[";
    if ($token eq "(") {
        my $inner = $self->expression;
        $self->expect(")");
        return $inner;
    }
    die "expected a value, found ", $token eq "" ? "the end" : $token, "\n" if $token !~ /^[a-z]\w*$/;
    return ["name", $token] if $self->next ne "(";
    $self->take;
    return ["call", $token, $self->many(")")];
}

package Checker;

sub new { bless { names => {}, functions => {} }, shift }

sub want {
    my ($self, $node, $wanted, $place, $names) = @_;
    my $found = $self->type_of($node, $names);
    die "$place must be $wanted, not $found\n" if $found ne $wanted;
}

my %RULES = (
    known => sub { $_[2] },
    name => sub {
        my ($self, $names, $name) = @_;
        return $names->{$name} // die "unknown name $name\n";
    },
    not => sub {
        my ($self, $names, $inner) = @_;
        $self->want($inner, "bool", "what follows not", $names);
        return "bool";
    },
    list => sub {
        my ($self, $names, $items) = @_;
        my ($first, @rest) = @$items or die "an empty list has no type\n";
        my $type = $self->type_of($first, $names);
        $self->want($_, $type, "every item", $names) for @rest;
        return "[$type]";
    },
    index => sub {
        my ($self, $names, $value, $at) = @_;
        my $type = $self->type_of($value, $names);
        my ($inner) = $type =~ /^\[(.*)\]$/ or die "$type has no items\n";
        $self->want($at, "int", "a position", $names);
        return $inner;
    },
    if => sub {
        my ($self, $names, $test, $yes, $no) = @_;
        $self->want($test, "bool", "the test", $names);
        my $type = $self->type_of($yes, $names);
        $self->want($no, $type, "the else part", $names);
        return $type;
    },
    call => sub {
        my ($self, $names, $name, $inputs) = @_;
        my $called = $self->{functions}{$name} // die "unknown function $name\n";
        my ($wanted, $result) = @$called;
        die "$name needs ${\ scalar @$wanted} inputs, not ${\ scalar @$inputs}\n" if @$inputs != @$wanted;
        $self->want($inputs->[$_], $wanted->[$_], "input ${\($_ + 1)} of $name", $names) for 0 .. $#$inputs;
        return $result;
    },
    binary => sub {
        my ($self, $names, $sign, $left, $right) = @_;
        my $type = $self->type_of($left, $names);
        if ($sign =~ /^(and|or)$/) {
            die "$sign needs bool, not $type\n" if $type ne "bool";
        } elsif ($sign ne "==" && $type ne "int" && !($sign eq "+" && $type eq "text")) {
            die "$sign does not work with $type\n";
        }
        $self->want($right, $type, "the right side of $sign", $names);
        return $sign =~ m{^[-+*/]$} ? $type : "bool";
    },
);

sub type_of {
    my ($self, $node, $names) = @_;
    my ($kind, @parts) = @$node;
    return $RULES{$kind}->($self, $names, @parts);
}

sub line {
    my ($self, $source) = @_;
    my $parser = Parser->new($source);
    my $is_let = $parser->take eq "let";
    my $name = $parser->take;
    if ($is_let) {
        $parser->expect("=");
        my $type = $self->type_of($parser->expression, $self->{names});
        $self->{names}{$name} = $type;
        return "$name: $type";
    }
    $parser->expect("(");
    my %known = %{ $self->{names} };
    my @types;
    while ($parser->next ne ")") {
        $parser->expect(",") if @types;
        my $input = $parser->take;
        $parser->expect(":");
        push @types, $known{$input} = $parser->type;
    }
    $parser->take;
    $parser->expect(":");
    my $result = $parser->type;
    $parser->expect("=");
    $self->{functions}{$name} = [\@types, $result];
    $self->want($parser->expression, $result, "the result of $name", \%known);
    return "$name: (" . join(", ", @types) . ") to $result";
}

package main;

my $checker = Checker->new;
for my $i (0 .. $#SOURCE) {
    if (my $shown = eval { $checker->line($SOURCE[$i]) }) { say $shown }
    else { print "line ", $i + 1, ": $@" }
}
my ($lines, $mistakes) = (0, 0);
for (1 .. 1500) {
    $checker = Checker->new;
    for my $line (@SOURCE) {
        $lines++;
        eval { $checker->line($line); 1 } or $mistakes++;
    }
}
say "$lines lines, $mistakes mistakes";
