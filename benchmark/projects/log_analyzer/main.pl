# Report about a web server log: status codes, paths, addresses, hours, sessions
use strict;
use warnings;
use List::Util qw(max sum);

my $SESSION_GAP = 1800;

sub seconds {
    my ($day, $hour, $minute, $second) = $_[0] =~ /-(\d+)T(\d+):(\d+):(\d+)/;
    return (($day * 24 + $hour) * 60 + $minute) * 60 + $second;
}

sub percentile {
    my ($percent, @ordered) = @_;
    return $ordered[$#ordered * $percent / 100];
}

# The keys with the largest counts
sub top {
    my ($many, %counts) = @_;
    my @keys = sort { $counts{$b} <=> $counts{$a} || $a cmp $b } keys %counts;
    return @keys[0 .. $many - 1];
}

my ($broken, $sessions, $longest) = (0, 0, 0);
my (%statuses, %sent, %times, %last_seen, %session);
my @hours = (0) x 24;
open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
while (my $line = <$file>) {
    my @parts = split ' ', $line;
    if (@parts != 7) {
        $broken++;
        next;
    }
    my ($time, $ip, undef, $path, $status, $size, $took) = @parts;
    $statuses{$status}++;
    $sent{$ip} += $size;
    $hours[substr $time, 11, 2]++;
    $path =~ s/\?.*//;
    push @{$times{$path}}, $took;
    my $now = seconds($time);
    if (!defined $last_seen{$ip} || $now - $last_seen{$ip} > $SESSION_GAP) {
        $sessions++;
        $session{$ip} = 0;
    }
    $last_seen{$ip} = $now;
    $longest = max($longest, ++$session{$ip});
}

my @everything = sort { $a <=> $b } map { @$_ } values %times;
print scalar(@everything), " requests, $broken broken lines\n";
printf "  %s %7d\n", $_, $statuses{$_} for sort keys %statuses;
print "time taken: ", join(", ", map { "$_% " . percentile($_, @everything) . " ms" } 50, 90, 99), "\n";
print "most used paths\n";
my %used = map { $_ => scalar @{$times{$_}} } keys %times;
printf "  %-18s%7d%6d ms\n", $_, $used{$_}, sum(@{$times{$_}}) / $used{$_} for top(10, %used);
print "slowest paths\n";
my %slow = map { $_ => percentile(95, sort { $a <=> $b } @{$times{$_}}) } grep { $used{$_} >= 100 } keys %times;
printf "  %-18s%7d ms\n", $_, $slow{$_} for top(5, %slow);
print "most data\n";
printf "  %-16s%8d KB\n", $_, $sent{$_} / 1024 for top(5, %sent);
print "hours\n";
my $most = max(@hours);
printf "  %02d %s %d\n", $_, '#' x ($hours[$_] * 40 / $most), $hours[$_] for 0 .. 23;
print "$sessions sessions, the longest has $longest requests\n";
