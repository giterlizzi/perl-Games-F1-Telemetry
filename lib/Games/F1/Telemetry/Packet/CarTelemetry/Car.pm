package Games::F1::Telemetry::Packet::CarTelemetry::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Wheels qw(wheels);

define_fields(
    {name => 'speed',                     type => 'v'},
    {name => 'throttle',                  type => 'f<'},
    {name => 'steer',                     type => 'f<'},
    {name => 'brake',                     type => 'f<'},
    {name => 'clutch',                    type => 'C'},
    {name => 'gear',                      type => 'c'},
    {name => 'engine_rpm',                type => 'v'},
    {name => 'drs',                       type => 'C'},
    {name => 'rev_lights_percent',        type => 'C'},
    {name => 'rev_lights_bit_value',      type => 'v'},
    {name => 'brakes_temperature',        type => 'v',  count      => 4, decode => \&wheels},
    {name => 'tyres_surface_temperature', type => 'C',  count      => 4, decode => \&wheels},
    {name => 'tyres_inner_temperature',   type => 'C',  count      => 4, decode => \&wheels},
    {name => 'engine_temperature',        type => 'v',  max_format => 2025},
    {name => 'engine_temperature',        type => 'C',  min_format => 2026},
    {name => 'tyres_pressure',            type => 'f<', count      => 4, decode => \&wheels},
    {name => 'surface_type',              type => 'C',  count      => 4, decode => \&wheels}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarTelemetry::Car - Car telemetry of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_telemetry => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->speed;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarTelemetry::Car> is the car telemetry of a
single car in L<Games::F1::Telemetry::Packet::CarTelemetry>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarTelemetry::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->speed

Speed of car in kilometres per hour.

Type: uint16.

=item $car->throttle

Amount of throttle applied (0.0 to 1.0).

Type: float.

=item $car->steer

Steering (-1.0 (full lock left) to 1.0 (full lock right)).

Type: float.

=item $car->brake

Amount of brake applied (0.0 to 1.0).

Type: float.

=item $car->clutch

Amount of clutch applied (0 to 100).

Type: uint8.

=item $car->gear

Gear selected (1-8, N=0, R=-1).

Type: int8.

=item $car->engine_rpm

Engine RPM.

Type: uint16.

=item $car->drs

DRS: 0 = off, 1 = on.

Type: uint8.

=item $car->rev_lights_percent

Rev lights indicator (percentage).

Type: uint8.

=item $car->rev_lights_bit_value

Rev lights (bit 0 = leftmost LED, bit 14 = rightmost LED).

Type: uint16.

=item $car->brakes_temperature

Brakes temperature (celsius).

Type: uint16[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->tyres_surface_temperature

Tyres surface temperature (celsius).

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->tyres_inner_temperature

Tyres inner temperature (celsius).

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->engine_temperature

Engine temperature (celsius).

Type: uint16 until the 2025 format, uint8 since the 2026 format.

=item $car->tyres_pressure

Tyre pressure (PSI).

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

=item $car->surface_type

Surface under each wheel. The names are in C<%SURFACE_TYPE> of
L<Games::F1::Telemetry::Enums>.

Type: uint8[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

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
