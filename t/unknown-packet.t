use strict;
use warnings;

use Test::More;

use Games::F1::Telemetry;

sub datagram {
    my ($format, $id) = @_;
    return $format == 2022
        ? pack('v C4 x18', $format, 1, 1, 1, $id)
        : pack('v C5 x22', $format, $format - 2000, 1, 1, 1, $id);
}

for my $format (2022 .. 2026) {
    my @warnings;
    local $SIG{__WARN__} = sub { push @warnings, @_ };

    my $telemetry = Games::F1::Telemetry->new;
    my @packets   = map { $telemetry->parse(datagram($format, 99)) } 1 .. 10;

    is @packets,  0, "$format: unknown packets are skipped";
    is @warnings, 1, "$format: one warning";
    like $warnings[0], qr/^Unknown packet id \(99\)/, "$format: message";

    $telemetry->parse(datagram($format, 98));
    is @warnings, 2, "$format: one warning for each id";
    ok !eval { $telemetry->parse(datagram($format, 1) . 'x'); 1 }, "$format: wrong size still dies";
}

done_testing;
