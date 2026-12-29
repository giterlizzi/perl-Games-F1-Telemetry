package Games::F1::Telemetry::Packet::CarTelemetry2::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields(
    {name => 'active_aero_mode', type => 'C', min_format => 2026, enum => {0 => 'corner', 1 => 'straight'}},
    {
        name       => 'active_aero_available',
        type       => 'C',
        min_format => 2026,
        enum       => {0 => 'not_available', 1 => 'available'}
    },
    {name => 'active_aero_activation_distance', type => 'v', min_format => 2026, unit => 'm'},
    {name => 'overtake_available', type => 'C', min_format => 2026, enum => {0 => 'not_available', 1 => 'available'}},
    {name => 'overtake_active',    type => 'C', min_format => 2026, enum => {0 => 'not_active',    1 => 'active'}},
    {name => 'overtake_activation_distance', type => 'v', min_format => 2026, unit => 'm'},
    {name => 'regulations_2026',             type => 'C', min_format => 2026},
    {name => 'driving_wrong_way',            type => 'C', min_format => 2026}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarTelemetry2::Car - Car telemetry of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_telemetry_2 => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->active_aero_mode;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarTelemetry2::Car> is the car telemetry of a
single car in L<Games::F1::Telemetry::Packet::CarTelemetry2>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarTelemetry2::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->active_aero_mode

Active aero mode.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, corner

=item * C<1>, straight

=back

=item $car->active_aero_mode_name

Return the name of the C<active_aero_mode> value.

=item $car->active_aero_available

Whether active aero can be used.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, not_available

=item * C<1>, available

=back

=item $car->active_aero_available_name

Return the name of the C<active_aero_available> value.

=item $car->active_aero_activation_distance

Distance to the point where active aero will be available, 0 if not available.

Unit: m.

Type: uint16.

Available since the 2026 format, C<undef> in the other formats.

=item $car->overtake_available

Whether Overtake Mode can be used.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, not_available

=item * C<1>, available

=back

=item $car->overtake_available_name

Return the name of the C<overtake_available> value.

=item $car->overtake_active

Whether Overtake Mode is in use.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, not_active

=item * C<1>, active

=back

=item $car->overtake_active_name

Return the name of the C<overtake_active> value.

=item $car->overtake_activation_distance

Distance to the point where Overtake Mode will be available, 0 if not
available.

Unit: m.

Type: uint16.

Available since the 2026 format, C<undef> in the other formats.

=item $car->regulations_2026

Whether the car follows the 2026 regulations: 0 = no, 1 = yes.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

=item $car->driving_wrong_way

Whether the car is driving the wrong way.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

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
