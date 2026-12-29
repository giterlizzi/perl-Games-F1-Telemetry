package Games::F1::Telemetry::Packet::CarStatus::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%ACTUAL_TYRE_COMPOUND %VISUAL_TYRE_COMPOUND);

define_fields(
    {name => 'traction_control',        type => 'C'},
    {name => 'anti_lock_brakes',        type => 'C'},
    {name => 'fuel_mix',                type => 'C', enum => {0 => 'lean', 1 => 'standard', 2 => 'rich', 3 => 'max'}},
    {name => 'front_brake_bias',        type => 'C'},
    {name => 'pit_limiter_status',      type => 'C'},
    {name => 'fuel_in_tank',            type => 'f<'},
    {name => 'fuel_capacity',           type => 'f<'},
    {name => 'fuel_remaining_laps',     type => 'f<'},
    {name => 'max_rpm',                 type => 'v'},
    {name => 'idle_rpm',                type => 'v'},
    {name => 'max_gears',               type => 'C'},
    {name => 'drs_allowed',             type => 'C'},
    {name => 'drs_activation_distance', type => 'v'},
    {name => 'actual_tyre_compound',    type => 'C', enum => \%ACTUAL_TYRE_COMPOUND},
    {name => 'visual_tyre_compound',    type => 'C', enum => \%VISUAL_TYRE_COMPOUND},
    {name => 'tyres_age_laps',          type => 'C'},
    {
        name => 'vehicle_fia_flags',
        type => 'c',
        enum => {-1 => 'invalid', 0 => 'none', 1 => 'green', 2 => 'blue', 3 => 'yellow'}
    },
    {name => 'engine_power_ice',  type => 'f<', min_format => 2023},
    {name => 'engine_power_mguk', type => 'f<', min_format => 2023},
    {name => 'ers_store_energy',  type => 'f<'},
    {
        name       => 'ers_deploy_mode',
        type       => 'C',
        max_format => 2025,
        enum       => {0 => 'none', 1 => 'medium', 2 => 'hotlap', 3 => 'overtake'}
    },
    {
        name       => 'ers_deploy_mode',
        type       => 'C',
        min_format => 2026,
        enum       => {0 => 'none', 1 => 'medium', 2 => 'hotlap', 3 => 'boost'}
    },
    {name => 'ers_harvested_mguk', type => 'f<'},
    {name => 'ers_harvested_mguh', type => 'f<'},
    {name => 'ers_harvest_limit',  type => 'f<', min_format => 2026},
    {name => 'ers_deployed',       type => 'f<'},
    {name => 'network_paused',     type => 'C'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::CarStatus::Car - Car status of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_status => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->traction_control;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::CarStatus::Car> is the car status of a single
car in L<Games::F1::Telemetry::Packet::CarStatus>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::CarStatus::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->traction_control

Traction control - 0 = off, 1 = medium, 2 = full.

Type: uint8.

=item $car->anti_lock_brakes

Anti-lock brakes: 0 = off, 1 = on.

Type: uint8.

=item $car->fuel_mix

Fuel mix.

Type: uint8.

Values:

=over

=item * C<0>, lean

=item * C<1>, standard

=item * C<2>, rich

=item * C<3>, max

=back

=item $car->fuel_mix_name

Return the name of the C<fuel_mix> value.

=item $car->front_brake_bias

Front brake bias (percentage).

Type: uint8.

=item $car->pit_limiter_status

Pit limiter status - 0 = off, 1 = on.

Type: uint8.

=item $car->fuel_in_tank

Current fuel mass.

Type: float.

=item $car->fuel_capacity

Fuel capacity.

Type: float.

=item $car->fuel_remaining_laps

Fuel remaining in terms of laps (value on MFD).

Type: float.

=item $car->max_rpm

Cars max RPM, point of rev limiter.

Type: uint16.

=item $car->idle_rpm

Cars idle RPM.

Type: uint16.

=item $car->max_gears

Maximum number of gears.

Type: uint8.

=item $car->drs_allowed

Whether DRS can be used: 0 = not allowed, 1 = allowed.

Type: uint8.

=item $car->drs_activation_distance

Distance in metres to the point where DRS will be available, 0 if not
available.

Type: uint16.

=item $car->actual_tyre_compound

Compound of the tyres.

Type: uint8.

Values:

=over

=item * C<7>, inter

=item * C<8>, wet

=item * C<9>, dry

=item * C<10>, wet

=item * C<11>, super_soft

=item * C<12>, soft

=item * C<13>, medium

=item * C<14>, hard

=item * C<15>, wet

=item * C<16>, C5

=item * C<17>, C4

=item * C<18>, C3

=item * C<19>, C2

=item * C<20>, C1

=item * C<21>, C0

=item * C<22>, C6

=back

=item $car->actual_tyre_compound_name

Return the name of the C<actual_tyre_compound> value.

=item $car->visual_tyre_compound

Compound shown by the game: soft, medium and hard for the dry tyres.

Type: uint8.

Values:

=over

=item * C<7>, inter

=item * C<8>, wet

=item * C<15>, wet

=item * C<16>, soft

=item * C<17>, medium

=item * C<18>, hard

=item * C<19>, super_soft

=item * C<20>, soft

=item * C<21>, medium

=item * C<22>, hard

=back

=item $car->visual_tyre_compound_name

Return the name of the C<visual_tyre_compound> value.

=item $car->tyres_age_laps

Age in laps of the current set of tyres.

Type: uint8.

=item $car->vehicle_fia_flags

Flag shown to the car.

Type: int8.

Values:

=over

=item * C<-1>, invalid

=item * C<0>, none

=item * C<1>, green

=item * C<2>, blue

=item * C<3>, yellow

=back

=item $car->vehicle_fia_flags_name

Return the name of the C<vehicle_fia_flags> value.

=item $car->engine_power_ice

Engine power output of ICE (W).

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $car->engine_power_mguk

Engine power output of MGU-K (W).

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $car->ers_store_energy

ERS energy store in Joules.

Type: float.

=item $car->ers_deploy_mode

ERS deployment mode.

Type: uint8.

Values until the 2025 format:

=over

=item * C<0>, none

=item * C<1>, medium

=item * C<2>, hotlap

=item * C<3>, overtake

=back

Values since the 2026 format:

=over

=item * C<0>, none

=item * C<1>, medium

=item * C<2>, hotlap

=item * C<3>, boost

=back

=item $car->ers_deploy_mode_name

Return the name of the C<ers_deploy_mode> value.

=item $car->ers_harvested_mguk

ERS energy harvested this lap by MGU-K.

Type: float.

=item $car->ers_harvested_mguh

ERS energy harvested this lap by MGU-H.

Type: float.

=item $car->ers_harvest_limit

ERS energy harvest limit for this lap.

Type: float.

Available since the 2026 format, C<undef> in the other formats.

=item $car->ers_deployed

ERS energy deployed this lap.

Type: float.

=item $car->network_paused

Whether the car is paused in a network game.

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
