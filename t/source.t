use strict;
use warnings;

use lib 't/lib';
use IO::Select;
use IO::Socket::INET;
use Test::More;

use Games::F1::Telemetry::Source;
use Games::F1::Telemetry::Source::UDP;
use Test::Games::F1::Telemetry qw(build);

sub datagram {
    my ($code, $format, $uid) = @_;
    return
          pack($format == 2022 ? 'v C4 Q< x10' : 'v C5 Q< x14', $format, (1) x ($format == 2022 ? 3 : 4), 3, $uid // 1)
        . $code
        . "\0" x 12;
}

for my $format (2022 .. 2026) {
    my $lap = sub {
        my ($uid, $number) = @_;
        return build('LapData', $format, session_uid => $uid, 'cars.current_lap_num' => $number);
    };
    my $source = Games::F1::Telemetry::Source->new;
    my $event  = sub { $source->emit($source->parse(datagram(@_))) };
    my @got;

    is $source->on(event => sub { push @got, 'event' }), $source, "$format: on can be chained";
    $source->on(fastest_lap    => sub { push @got, 'fastest ' . $_[0]->code });
    $source->on(chequered_flag => sub { push @got, 'flag' });
    $source->on(packet         => sub { push @got, 'packet' });
    $source->on(raw            => sub { push @got, 'raw' });
    $event->('FTLP', $format);
    is_deeply \@got, ['raw', 'event', 'fastest FTLP', 'packet'], "$format: events by name";

    $source = Games::F1::Telemetry::Source->new;
    @got    = ();
    $source->on(session_change => sub { push @got, "session $_[0] " . $_[1]->type });
    $source->on(lap_data       => sub { push @got, 'lap_data' });
    is $source->on_change(
        lap_data => sub { $_[0]->car(0)->current_lap_num },
        sub { push @got, join ' ', 'lap', $_[0], $_[1] // 'none', $_[2]->type }
        ),
        $source, "$format: on_change can be chained";

    $source->emit($lap->(@{$_})) for [7, 1], [7, 1], [7, 2], [0, 0], [7, 1], [8, 1];
    is_deeply \@got,
        [
        'session 7 lap_data', 'lap_data',           'lap 1 none lap_data', 'lap_data',
        'lap_data',           'lap 2 1 lap_data',   'lap_data',            'lap_data',
        'lap 1 2 lap_data',   'session 8 lap_data', 'lap_data',            'lap 1 none lap_data'
        ],
        "$format: session_change and on_change";

    $source = Games::F1::Telemetry::Source->new;
    @got    = ();
    $source->on_change(lap_data => sub {undef}, sub { push @got, 'undef' });
    $source->emit($lap->(7, 1));
    is_deeply \@got, [], "$format: undef is not a change";

    $source->on(lap_data => sub { die "broken\n" });
    ok !eval { $source->emit($lap->(7, 1)); 1 }, "$format: without on(error) a callback can die";

    $source->on(lap_data => sub { push @got, 'next callback' });
    $source->on_change(lap_data => sub { die "value\n" }, sub { push @got, 'never' });
    $source->on(error => sub { chomp(my $error = $_[0]); push @got, "$error " . ($_[1] ? $_[1]->type : 'no packet') });
    $source->emit($lap->(7, 1));
    is_deeply \@got, ['broken lap_data', 'next callback', 'value lap_data'], "$format: on(error)";

    @got = ();
    is $source->parse(substr datagram('FTLP', $format), 0, -11), undef, "$format: a bad datagram is skipped";
    like "@got", qr/^Invalid event size.* no packet$/, "$format: and reported";

    my @datagrams = (datagram('FTLP', $format), substr(datagram('FTLP', $format), 0, -11), 'x' x 40);
    my @raw;
    $source->on(raw => sub { push @raw, $_[0] });
    $source->parse($_) for @datagrams;
    is_deeply \@raw, \@datagrams, "$format: raw gets the original bytes, even if invalid";
}

my $source = Games::F1::Telemetry::Source->new;
my $calls  = 0;
$source->on($_ => sub { $_ = 'changed'; $calls++ }) for qw(session_change lap_data packet);
for my $uid (1, 2) {
    $source->emit(build('LapData', 2024, session_uid => $uid));
}
is $calls, 6, 'a callback can change $_';

for my $call ([on => 'fastest_lapp'], [on_change => 'fastest_lap'], [on_change => 'packet']) {
    my ($method, $type) = @{$call};
    ok !eval {
        Games::F1::Telemetry::Source->new->$method($type, sub { }, sub { });
        1;
    }, "$method refuses '$type'";
}

SKIP: {
    my $source = eval { Games::F1::Telemetry::Source::UDP->new(port => 0, address => '127.0.0.1') }
        or skip 'no loopback socket', 3;
    my $client = IO::Socket::INET->new(Proto => 'udp', PeerAddr => '127.0.0.1', PeerPort => $source->handle->sockport);
    my (@codes, @errors);

    $source->on(event => sub { push @codes,  $_[0]->code; die 'broken' if @codes == 2 });
    $source->on(error => sub { push @errors, $_[0] });
    $client->send($_) for datagram('SSTA', 2024), 'x' x 40, datagram('SEND', 2024);

    my $select = IO::Select->new($source->handle);
    my $count  = 0;
    $count += $source->dispatch(sub { push @codes, 'cb' }) while $count < 2 && $select->can_read(2);

    is $count,   2,                 'UDP: packets read';
    is "@codes", 'cb SSTA cb SEND', 'UDP: the queue goes on after an error';
    is @errors,  2,                 'UDP: errors reported';
}

done_testing;
