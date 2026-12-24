use strict; use warnings;
my $x = 9223372036854775807;
$x += $_ for 1 .. 1;
print "$x\n";
$x = 18446744073709551615;
$x += $_ for 1 .. 1;
print "$x\n";
