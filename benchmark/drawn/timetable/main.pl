use strict;
use warnings;
no warnings 'recursion';
use feature 'say';
use List::Util qw(any first uniq);

my @DAYS = qw(Mon Tue Wed Thu Fri);
my $HOURS = 5;
my @CLASSES = qw(1A 1B 2A 2B 3A);
my $PLAN = "maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab";
my %AWAY = (Khan => ["Fri"], Vega => ["Mon", "Tue"], Berg => ["Wed"]);

my (@lessons, %busy);
my $tries = 0;

# What the lesson takes at that time
sub keys_of {
    my ($lesson, $day, $hour) = @_;
    my ($group, $subject, $teacher, $room) = @$lesson{qw(group subject teacher room)};
    return ("$group $day $hour", "$teacher $day $hour", "$group $subject $day", $room ? "$room $day $hour" : ());
}

sub is_free {
    my ($lesson, $day, $hour) = @_;
    return 0 if any { $_ eq $DAYS[$day] } @{ $AWAY{ $lesson->{teacher} } // [] };
    return !any { $busy{$_} } keys_of($lesson, $day, $hour);
}

sub options {
    my $lesson = shift;
    my @options;
    for my $hour (0 .. $HOURS - 1) {
        push @options, map { [$_, $hour] } grep { is_free($lesson, $_, $hour) } 0 .. $#DAYS;
    }
    return @options;
}

# Places the lesson with the fewest options first, and goes back if one has none
sub solve {
    my ($best, @best_options);
    for my $lesson (grep { !$_->{slot} } @lessons) {
        my @options = options($lesson);
        ($best, @best_options) = ($lesson, @options) if !$best || @options < @best_options;
    }
    return 1 unless $best;
    for my $slot (@best_options) {
        $tries++;
        my @keys = keys_of($best, @$slot);
        @busy{@keys} = (1) x @keys;
        $best->{slot} = $slot;
        return 1 if solve();
        delete @busy{@keys};
        delete $best->{slot};
    }
    return 0;
}

sub show_row {
    my ($first, @cells) = @_;
    say sprintf("%-4s" . "%-10s" x @cells, $first, @cells) =~ s/ +$//r;
}

sub show {
    my $group = shift;
    show_row($group, @DAYS);
    for my $hour (0 .. $HOURS - 1) {
        show_row($hour + 1, map {
            my $day = $_;
            my $found = first { $_->{group} eq $group && "@{ $_->{slot} }" eq "$day $hour" } @lessons;
            $found ? $found->{subject} : "-";
        } 0 .. $#DAYS);
    }
}

for my $group (@CLASSES) {
    for (split /\n/, $PLAN) {
        my ($subject, $teacher, $count, $room) = split;
        push @lessons, map { { group => $group, subject => $subject, teacher => $teacher, room => $room } } 1 .. $count;
    }
}
my $solved = solve() ? "solved" : "no solution";
printf "%d lessons, %s after %d tries\n", scalar @lessons, $solved, $tries;
show($_) for @CLASSES;
my %taught;
push @{ $taught{ $_->{teacher} } }, $_->{slot}[0] for @lessons;
for my $teacher (sort keys %taught) {
    my @days = @{ $taught{$teacher} };
    say "$teacher: ", scalar @days, " hours on @DAYS[sort { $a <=> $b } uniq @days]";
}
