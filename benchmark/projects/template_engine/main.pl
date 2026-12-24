# A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
use strict;
use warnings;

my (@parts, $pos);

# Fills @parts with [kind, text], where kind is text, value or tag
sub split_parts {
    my ($source) = @_;
    while ($source =~ /\G(?:\{\{\s*(.*?)\s*\}\}|\{%\s*(.*?)\s*%\}|((?:(?!\{[{%]).)+))/gs) {
        push @parts, defined $1 ? ['value', $1] : defined $2 ? ['tag', $2] : ['text', $3];
    }
    $pos = 0;
}

# The nodes up to an else, an end, or the end of the template
sub block {
    my @nodes;
    while ($pos < @parts) {
        my ($kind, $text) = @{$parts[$pos]};
        last if $kind eq 'tag' && ($text eq 'else' || $text eq 'end');
        $pos++;
        if ($kind eq 'text') {
            push @nodes, {kind => 'text', text => $text};
        } elsif ($kind eq 'value') {
            my ($path, @filters) = split /\|/, $text;
            push @nodes, {kind => 'value', path => [split /\./, $path], filters => \@filters};
        } else {
            my @words = split ' ', $text;
            my ($body, $other) = (block(), []);
            if ($parts[$pos][1] eq 'else') {
                $pos++;
                $other = block();
            }
            $pos++;
            if ($words[0] eq 'for') {
                push @nodes, {kind => 'for', name => $words[1], path => [split /\./, $words[3]], body => $body};
            } elsif ($words[0] eq 'if') {
                push @nodes, {kind => 'if', path => [split /\./, $words[1]], body => $body, other => $other};
            } else {
                die "unknown tag $text";
            }
        }
    }
    return \@nodes;
}

sub look_up {
    my ($path, $scopes) = @_;
    my ($first, @others) = @$path;
    for my $scope (reverse @$scopes) {
        next unless exists $scope->{$first};
        my $value = $scope->{$first};
        $value = $value->{$_} // '' for @others;
        return $value;
    }
    return '';
}

my %entities = ('&' => '&amp;', '<' => '&lt;', '>' => '&gt;');
my %filters = (
    upper  => sub { uc $_[0] },
    escape => sub { $_[0] =~ s/([&<>])/$entities{$1}/gr },
    money  => sub { sprintf '%d.%02d', $_[0] / 100, $_[0] % 100 },
);

sub render {
    my ($nodes, $scopes) = @_;
    my $out = '';
    for my $node (@$nodes) {
        my $kind = $node->{kind};
        if ($kind eq 'text') {
            $out .= $node->{text};
            next;
        }
        my $value = look_up($node->{path}, $scopes);
        if ($kind eq 'value') {
            $value = $filters{$_}->($value) for @{$node->{filters}};
            $out .= $value;
        } elsif ($kind eq 'for') {
            my $index = 0;
            $out .= render($node->{body}, [@$scopes, {$node->{name} => $_, index => ++$index}]) for @$value;
        } else {
            my $is_true = ref $value ? @$value > 0 : $value;
            $out .= render($is_true ? $node->{body} : $node->{other}, $scopes);
        }
    }
    return $out;
}

my $state;

sub below {
    $state = $state * 16807 % 2147483647;
    return $state % $_[0];
}

my @NAMES = ('Tea & cake', 'Lamp', 'Chair <new>', 'Blue pen', 'Desk', 'Cup', 'Map', 'Radio');
my @TAGS = qw(new sale eco gift);

sub make_product {
    return {
        name  => $NAMES[below(scalar @NAMES)],
        price => below(9000) + 100,
        stock => below(5),
        tags  => [map { $TAGS[below(scalar @TAGS)] } 1 .. below(3)],
    };
}

sub make_shop {
    my ($seed, $sections, $products) = @_;
    $state = $seed;
    return {
        title    => 'Shop ' . below(1000),
        owner    => 'Ana',
        sections => [map { {name => "Part <$_>", products => [map { make_product() } 1 .. below($products)]} } 0 .. $sections - 1],
    };
}

open my $file, '<', $ARGV[0] or die "cannot open $ARGV[0]";
split_parts(do { local $/; <$file> });
my $template = block();
print render($template, [make_shop(7, 3, 4)]), "\n";
my ($size, $check) = (0, 0);
for my $seed (1 .. 60) {
    my $page = render($template, [make_shop($seed, 20, 30)]);
    $size += length $page;
    $check = ($check * 31 + $_) % 1000000007 for unpack 'C*', $page;
}
print "60 pages, $size letters, check $check\n";
