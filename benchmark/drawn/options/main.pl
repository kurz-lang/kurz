use strict;
use warnings;
use feature 'say';
use List::Util qw(first none);

my @COMMANDS = (
    { name => "add", about => "Add a task", inputs => ["title"], options => [
        { name => "level", short => "l", kind => "low|normal|high", about => "How urgent it is", other => "normal" },
        { name => "days", short => "d", kind => "int", about => "Days until it is due", other => "7" },
        { name => "quiet", short => "q", kind => "flag", about => "Show nothing" },
    ] },
    { name => "list", about => "Show the tasks", inputs => [], options => [
        { name => "find", short => "f", kind => "text", about => "Only tasks with this text" },
        { name => "all", short => "a", kind => "flag", about => "Also those that are done" },
        { name => "count", short => "c", kind => "int", about => "At most this many", other => "20" },
    ] },
    { name => "move", about => "Move a task to another place", inputs => ["from", "to"], options => [] },
);

# Splits a line at spaces, but not inside quotes
sub split_line {
    my @parts;
    my ($now, $quoted, $started) = ("", 0, 0);
    for my $c (split //, shift) {
        if ($c eq '"') {
            ($quoted, $started) = (!$quoted, 1);
        } elsif ($c eq " " && !$quoted) {
            push @parts, $now if $started;
            ($now, $started) = ("", 0);
        } else {
            $now .= $c;
            $started = 1;
        }
    }
    die "a quote is not closed\n" if $quoted;
    push @parts, $now if $started;
    return @parts;
}

sub read_value {
    my ($option, $value) = @_;
    if ($option->{kind} eq "int") {
        die "--$option->{name} needs a number, not $value\n" if $value !~ /^\d+$/;
        return int $value;
    }
    my @choices = split /\|/, $option->{kind};
    die "--$option->{name} must be ", join(" or ", @choices), ", not $value\n" if @choices > 1 && none { $_ eq $value } @choices;
    return $value;
}

sub find_option {
    my ($command, $part) = @_;
    return (first { $part eq "--$_->{name}" || $part eq "-$_->{short}" } @{ $command->{options} })
        // die "$command->{name} has no option $part\n";
}

# The name of the command, and names and values in turn
sub parse {
    my @parts = split_line(shift) or die "no command\n";
    my $name = shift @parts;
    my $command = first { $_->{name} eq $name } @COMMANDS or die "unknown command $name\n";
    my %values = map { $_->{name} => $_->{kind} eq "flag" ? "no" : $_->{other} // "" } @{ $command->{options} };
    my @inputs;
    while (@parts) {
        my $part = shift @parts;
        if ($part !~ /^-./) {
            push @inputs, $part;
            next;
        }
        ($part, my $value) = split /=/, $part, 2;
        my $option = find_option($command, $part);
        if ($option->{kind} eq "flag") {
            die "--$option->{name} takes no value\n" if defined $value;
            $values{ $option->{name} } = "yes";
        } else {
            $value //= shift @parts // die "--$option->{name} needs a value\n";
            $values{ $option->{name} } = read_value($option, $value);
        }
    }
    my @wanted = @{ $command->{inputs} };
    die "$name needs ${\ scalar @wanted} inputs, not ${\ scalar @inputs}\n" if @inputs != @wanted;
    return $name, (map { $wanted[$_] => $inputs[$_] } 0 .. $#wanted), map { $_->{name} => $values{ $_->{name} } } @{ $command->{options} };
}

sub show_help {
    my $command = shift;
    say $command->{name}, (map { " <$_>" } @{ $command->{inputs} }), ": $command->{about}";
    for (@{ $command->{options} }) {
        my $kind = $_->{kind} eq "flag" ? "" : " <$_->{kind}>";
        my $other = $_->{other} ? " ($_->{other})" : "";
        printf "  %-34s%s%s\n", "-$_->{short}, --$_->{name}$kind", $_->{about}, $other;
    }
}

show_help($_) for @COMMANDS;
my @LINES = split /\n/, 'add "Buy tea" --level high -d 2
add Call -q --level=low
add
add Tea --level soon
add Tea -d two
add Tea --days
add "Tea
list --all -f "tea and cake" --count=007
list --quiet
list --all=3
move 3 1
move 3
fly away
move - 4';
for my $line (@LINES) {
    if (my ($name, @values) = eval { parse($line) }) {
        my @shown;
        while (my ($key, $value) = splice @values, 0, 2) { push @shown, "$key=$value" }
        say "$name: ", join ", ", @shown;
    } else {
        print "error: $@";
    }
}
my ($good, $letters) = (0, 0);
for my $i (0 .. 7999) {
    for my $line (@LINES) {
        if (my ($name, %values) = eval { parse("$line $i") }) {
            $good++;
            $letters += length for values %values;
        } else {
            chomp(my $problem = $@);
            $letters += length $problem;
        }
    }
}
say "$good good lines, $letters letters";
