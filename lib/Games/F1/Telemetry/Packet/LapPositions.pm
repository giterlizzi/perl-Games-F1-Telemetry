package Games::F1::Telemetry::Packet::LapPositions;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);

sub id   {PACKET_LAP_POSITIONS}
sub type {'lap_positions'}

my $LAPS = 50;

sub _positions {
    my $cars = shift;
    return (
        name   => 'position_for_vehicle_idx',
        type   => 'C',
        count  => $LAPS * $cars,
        decode => sub {
            my @values = @{$_[0]};
            return [map { [splice @values, 0, $cars] } 1 .. $LAPS];
        }
    );
}

define_fields(
    {name => 'num_laps',  type => 'C', min_format => 2025},
    {name => 'lap_start', type => 'C', min_format => 2025},
    {_positions(22), min_format => 2025, max_format => 2025},
    {_positions(24), min_format => 2026}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::LapPositions - Lap positions packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(lap_positions => sub {
        my ($packet) = @_;
        say $packet->num_laps;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::LapPositions> is the packet with the lap
positions.

=head2 METHODS

L<Games::F1::Telemetry::Packet::LapPositions> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->num_laps

Number of laps in the data.

Type: uint8.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->lap_start

Index of the first lap in the data, 0 for the first lap of the race.

Type: uint8.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->position_for_vehicle_idx

Positions at the start of each lap: C<<
$packet->position_for_vehicle_idx->[$lap][$car] >>, 0 if there is no data.

Type: uint8[1100] in the 2025 format, uint8[1200] since the 2026 format.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<15>.

=item $packet->type

Return the packet type, C<lap_positions>.

=back


=head1 SUPPORT

=head2 Bugs / Feature Requests

Please report any bugs or feature requests through the issue tracker
at L<https://github.com/giterlizzi/perl-Games-F1-Telemetry/issues>.
You will be notified automatically of any progress on your issue.

=head2 Source Code

This is open source software.  The code repository is available for
public review and contribution under the terms of the license.

L<https://github.com/giterlizzi/perl-Games-F1-Telemetry>

    git clone https://github.com/giterlizzi/perl-Games-F1-Telemetry.git


=head1 AUTHOR

=over 4

=item * Giuseppe Di Terlizzi <gdt@cpan.org>

=back


=head1 LICENSE AND COPYRIGHT

This software is copyright (c) 2026 by Giuseppe Di Terlizzi.

This is free software, licensed under the Artistic License 2.0.

=cut
