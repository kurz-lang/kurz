use strict;
use warnings;
use feature 'say';
use List::Util 'sum0';

my $SETTINGS = "
; what the columns of the file must hold
[report]
title = Orders of the week
group = city
sum = total

[column id]
type = int
min = 1

[column city]
type = text
required = yes

[column item]
type = text

[column total]
type = decimal
min = 0
max = 500
";
my $DATA = 'id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25';

sub read_settings {
    my (%settings, $section);
    for (split /\n/, shift) {
        if (/^\[(.+)\]$/) { $section = $1 }
        elsif (/^(\w+) *= *(.*)$/) { $settings{$section}{$1} = $2 }
    }
    return \%settings;
}

sub read_columns {
    my $settings = shift;
    my %columns;
    for (keys %$settings) {
        $columns{$1} = { name => $1, %{ $settings->{$_} } } if /^column (.+)/;
    }
    return \%columns;
}

# The values of a line; a value in quotes can hold commas, and "" for a quote
sub split_row {
    my $line = shift;
    my @values;
    while ($line =~ /\G(?:"((?:[^"]|"")*)"|([^,]*))(,|$)/g) {
        my ($quoted, $plain, $comma) = ($1, $2, $3);
        push @values, defined $quoted ? $quoted =~ s/""/"/gr : $plain;
        last unless $comma;
    }
    return @values;
}

# What is wrong with a value, or nothing
sub problem_with {
    my ($column, $value) = @_;
    my ($name, $type, $min, $max) = @$column{qw(name type min max)};
    if ($value eq "") { return ($column->{required} // "") eq "yes" ? "$name is empty" : () }
    return if $type eq "text";
    if ($type eq "int") { return "$name is not a whole number: $value" if $value !~ /^-?\d+$/ }
    elsif ($value !~ /^-?\d*\.?\d+$/) { return "$name is not a number: $value" }
    return "$name is below $min: $value" if defined $min && $value < $min;
    return "$name is above $max: $value" if defined $max && $value > $max;
    return;
}

sub check {
    my ($text, $columns) = @_;
    my (@good, @problems);
    my ($head, @lines) = split /\n/, $text;
    my @names = split_row($head);
    my $number = 1;
    for my $line (@lines) {
        $number++;
        my @row = split_row($line);
        if (@row != @names) {
            push @problems, sprintf "line %d: %d values instead of %d", $number, scalar @row, scalar @names;
            next;
        }
        my @found = map { problem_with($columns->{ $names[$_] }, $row[$_]) } 0 .. $#names;
        if (@found) {
            push @problems, "line $number: " . join "; ", @found;
        } else {
            my %values;
            @values{@names} = @row;
            push @good, \%values;
        }
    }
    return \@good, \@problems;
}

sub report {
    my ($rows, $settings) = @_;
    my ($title, $group, $sum) = @$settings{qw(title group sum)};
    say $title;
    say "-" x length $title;
    my %groups;
    push @{ $groups{ $_->{$group} } }, $_->{$sum} for @$rows;
    printf "%-8s%6d%14.2f\n", $_, scalar @{ $groups{$_} }, sum0(@{ $groups{$_} }) for sort keys %groups;
}

my $state = 9;

sub below {
    $state = $state * 48271 % 2147483647;
    return $state % $_[0];
}

my $settings = read_settings($SETTINGS);
my $columns = read_columns($settings);
my ($rows, $problems) = check($DATA, $columns);
report($rows, $settings->{report});
say for @$problems;
say "items: ", join " / ", map { $_->{item} } @$rows;

my @lines = ("id,city,item,total");
for my $i (1 .. 60000) {
    my $city = ("Oslo", "Lima", "Rome", "Bonn", "")[below(5)];
    my $thing = below(100);
    push @lines, sprintf '%d,%s,"Thing ""%d"", new",%d.25', $i, $city, $thing, below(60000) / 100;
}
($rows, $problems) = check(join("\n", @lines), $columns);
report($rows, $settings->{report});
printf "%d good rows, %d problems, the last one: %s\n", scalar @$rows, scalar @$problems, $problems->[-1];
