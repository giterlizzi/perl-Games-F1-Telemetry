package Games::F1::Telemetry::Packet::CarTelemetry2;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet::Cars';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::CarTelemetry2::Car;

sub id   {PACKET_CAR_TELEMETRY_2}
sub type {'car_telemetry_2'}

define_fields({
    name => 'cars', struct => 'Games::F1::Telemetry::Packet::CarTelemetry2::Car', count => 24, min_format => 2026
});

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarTelemetry2 - Car telemetry packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_telemetry_2 => sub {
        my ($packet) = @_;
        say $_->active_aero_mode for @{$packet->cars};
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarTelemetry2> is the packet with the car
telemetry of all the cars.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarTelemetry2> inherits all methods from
L<Games::F1::Telemetry::Packet::Cars> and implements the following new ones.

=over

=item $packet->cars

One item for each car, in the order of the car indexes.

Array of L<Games::F1::Telemetry::Packet::CarTelemetry2::Car>: 24 items.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<16>.

=item $packet->type

Return the packet type, C<car_telemetry_2>.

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
