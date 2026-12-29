package Games::F1::Telemetry::Packet::CarDamage::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Wheels qw(wheels);

define_fields(
    {name => 'tyres_wear',              type => 'f<', count => 4, decode => \&wheels},
    {name => 'tyres_damage',            type => 'C',  count => 4, decode => \&wheels},
    {name => 'brakes_damage',           type => 'C',  count => 4, decode => \&wheels},
    {name => 'tyre_blisters',           type => 'C',  count => 4, decode => \&wheels, min_format => 2025},
    {name => 'front_left_wing_damage',  type => 'C'},
    {name => 'front_right_wing_damage', type => 'C'},
    {name => 'rear_wing_damage',        type => 'C'},
    {name => 'floor_damage',            type => 'C'},
    {name => 'diffuser_damage',         type => 'C'},
    {name => 'sidepod_damage',          type => 'C'},
    {name => 'drs_fault',               type => 'C'},
    {name => 'ers_fault',               type => 'C'},
    {name => 'gear_box_damage',         type => 'C'},
    {name => 'engine_damage',           type => 'C'},
    {name => 'engine_mguh_wear',        type => 'C'},
    {name => 'engine_es_wear',          type => 'C'},
    {name => 'engine_ce_wear',          type => 'C'},
    {name => 'engine_ice_wear',         type => 'C'},
    {name => 'engine_mguk_wear',        type => 'C'},
    {name => 'engine_tc_wear',          type => 'C'},
    {name => 'engine_blown',            type => 'C'},
    {name => 'engine_seized',           type => 'C'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarDamage::Car - Car damage of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_damage => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->front_left_wing_damage;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarDamage::Car> is the car damage of a single
car in L<Games::F1::Telemetry::Packet::CarDamage>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarDamage::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->tyres_wear

Tyre wear (percentage).

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->tyres_damage

Tyre damage (percentage).

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->brakes_damage

Brakes damage (percentage).

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->tyre_blisters

Tyre blisters value (percentage).

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2025 format, C<undef> in the other formats.

=item $car->front_left_wing_damage

Front left wing damage (percentage).

Type: uint8.

=item $car->front_right_wing_damage

Front right wing damage (percentage).

Type: uint8.

=item $car->rear_wing_damage

Rear wing damage (percentage).

Type: uint8.

=item $car->floor_damage

Floor damage (percentage).

Type: uint8.

=item $car->diffuser_damage

Diffuser damage (percentage).

Type: uint8.

=item $car->sidepod_damage

Sidepod damage (percentage).

Type: uint8.

=item $car->drs_fault

Indicator for DRS fault, 0 = OK, 1 = fault.

Type: uint8.

=item $car->ers_fault

Indicator for ERS fault, 0 = OK, 1 = fault.

Type: uint8.

=item $car->gear_box_damage

Gear box damage (percentage).

Type: uint8.

=item $car->engine_damage

Engine damage (percentage).

Type: uint8.

=item $car->engine_mguh_wear

Engine wear MGU-H (percentage).

Type: uint8.

=item $car->engine_es_wear

Engine wear ES (percentage).

Type: uint8.

=item $car->engine_ce_wear

Engine wear CE (percentage).

Type: uint8.

=item $car->engine_ice_wear

Engine wear ICE (percentage).

Type: uint8.

=item $car->engine_mguk_wear

Engine wear MGU-K (percentage).

Type: uint8.

=item $car->engine_tc_wear

Engine wear TC (percentage).

Type: uint8.

=item $car->engine_blown

Engine blown, 0 = OK, 1 = fault.

Type: uint8.

=item $car->engine_seized

Engine seized, 0 = OK, 1 = fault.

Type: uint8.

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
