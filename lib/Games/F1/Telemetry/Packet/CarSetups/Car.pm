package Games::F1::Telemetry::Packet::CarSetups::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields(
    {name => 'front_wing',                type => 'C'},
    {name => 'rear_wing',                 type => 'C'},
    {name => 'on_throttle',               type => 'C', unit => '%'},
    {name => 'off_throttle',              type => 'C', unit => '%'},
    {name => 'front_camber',              type => 'f<'},
    {name => 'rear_camber',               type => 'f<'},
    {name => 'front_toe',                 type => 'f<'},
    {name => 'rear_toe',                  type => 'f<'},
    {name => 'front_suspension',          type => 'C'},
    {name => 'rear_suspension',           type => 'C'},
    {name => 'front_anti_roll_bar',       type => 'C'},
    {name => 'rear_anti_roll_bar',        type => 'C'},
    {name => 'front_suspension_height',   type => 'C'},
    {name => 'rear_suspension_height',    type => 'C'},
    {name => 'brake_pressure',            type => 'C',  unit       => '%'},
    {name => 'brake_bias',                type => 'C',  unit       => '%'},
    {name => 'engine_braking',            type => 'C',  min_format => 2024, unit => '%'},
    {name => 'rear_left_tyre_pressure',   type => 'f<', unit       => 'psi'},
    {name => 'rear_right_tyre_pressure',  type => 'f<', unit       => 'psi'},
    {name => 'front_left_tyre_pressure',  type => 'f<', unit       => 'psi'},
    {name => 'front_right_tyre_pressure', type => 'f<', unit       => 'psi'},
    {name => 'ballast',                   type => 'C'},
    {name => 'fuel_load',                 type => 'f<'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarSetups::Car - Car setups of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_setups => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->front_wing;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarSetups::Car> is the car setups of a single
car in L<Games::F1::Telemetry::Packet::CarSetups>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarSetups::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->front_wing

Front wing aero.

Type: uint8.

=item $car->rear_wing

Rear wing aero.

Type: uint8.

=item $car->on_throttle

Differential adjustment on throttle (percentage).

Unit: %.

Type: uint8.

=item $car->off_throttle

Differential adjustment off throttle (percentage).

Unit: %.

Type: uint8.

=item $car->front_camber

Front camber angle (suspension geometry).

Type: float.

=item $car->rear_camber

Rear camber angle (suspension geometry).

Type: float.

=item $car->front_toe

Front toe angle (suspension geometry).

Type: float.

=item $car->rear_toe

Rear toe angle (suspension geometry).

Type: float.

=item $car->front_suspension

Front suspension.

Type: uint8.

=item $car->rear_suspension

Rear suspension.

Type: uint8.

=item $car->front_anti_roll_bar

Front anti-roll bar.

Type: uint8.

=item $car->rear_anti_roll_bar

Rear anti-roll bar.

Type: uint8.

=item $car->front_suspension_height

Front ride height.

Type: uint8.

=item $car->rear_suspension_height

Rear ride height.

Type: uint8.

=item $car->brake_pressure

Brake pressure (percentage).

Unit: %.

Type: uint8.

=item $car->brake_bias

Brake bias (percentage).

Unit: %.

Type: uint8.

=item $car->engine_braking

Engine braking (percentage).

Unit: %.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $car->rear_left_tyre_pressure

Rear left tyre pressure (PSI).

Unit: psi.

Type: float.

=item $car->rear_right_tyre_pressure

Rear right tyre pressure (PSI).

Unit: psi.

Type: float.

=item $car->front_left_tyre_pressure

Front left tyre pressure (PSI).

Unit: psi.

Type: float.

=item $car->front_right_tyre_pressure

Front right tyre pressure (PSI).

Unit: psi.

Type: float.

=item $car->ballast

Ballast.

Type: uint8.

=item $car->fuel_load

Fuel load.

Type: float.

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
