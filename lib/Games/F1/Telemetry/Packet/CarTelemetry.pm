package Games::F1::Telemetry::Packet::CarTelemetry;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Packet::Cars';

use Games::F1::Telemetry::Packet::Cars;
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::CarTelemetry::Car;

sub id   {PACKET_CAR_TELEMETRY}
sub type {'car_telemetry'}

define_fields(
    cars_field('Games::F1::Telemetry::Packet::CarTelemetry::Car'),
    {name => 'mfd_panel_index',                  type => 'C'},
    {name => 'mfd_panel_index_secondary_player', type => 'C'},
    {name => 'suggested_gear',                   type => 'c'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarTelemetry - Car telemetry packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_telemetry => sub {
        my ($packet) = @_;
        say $_->speed for @{$packet->cars};
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarTelemetry> is the packet with the car
telemetry of all the cars.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarTelemetry> inherits all methods from
L<Games::F1::Telemetry::Packet::Cars> and implements the following new ones.

=over

=item $packet->cars

One item for each car, in the order of the car indexes.

Array of L<Games::F1::Telemetry::Packet::CarTelemetry::Car>: 22 items until
the 2025 format, 24 items since the 2026 format.

=item $packet->mfd_panel_index

Panel open on the MFD, 255 if closed. In a single player race: 0 = car setup,
1 = pits, 2 = damage, 3 = engine, 4 = temperatures. It can change with the
game mode.

Type: uint8.

=item $packet->mfd_panel_index_secondary_player

Same as C<mfd_panel_index>, for the secondary player.

Type: uint8.

=item $packet->suggested_gear

Suggested gear for the player (1-8), 0 if no gear suggested.

Type: int8.

=item $packet->id

Return the packet id, C<6>.

=item $packet->type

Return the packet type, C<car_telemetry>.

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
