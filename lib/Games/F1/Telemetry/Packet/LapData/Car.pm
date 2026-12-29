package Games::F1::Telemetry::Packet::LapData::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Util  qw(join_time);
use Games::F1::Telemetry::Enums qw(%RESULT_STATUS);

define_fields(
    {name => 'last_lap_time_in_ms',                type => 'V'},
    {name => 'current_lap_time_in_ms',             type => 'V'},
    {name => 'sector1_time_ms_part',               type => 'v'},
    {name => 'sector1_time_minutes_part',          type => 'C', min_format => 2023},
    {name => 'sector2_time_ms_part',               type => 'v'},
    {name => 'sector2_time_minutes_part',          type => 'C', min_format => 2023},
    {name => 'delta_to_car_in_front_ms_part',      type => 'v', min_format => 2023},
    {name => 'delta_to_car_in_front_minutes_part', type => 'C', min_format => 2024},
    {name => 'delta_to_race_leader_ms_part',       type => 'v', min_format => 2023},
    {name => 'delta_to_race_leader_minutes_part',  type => 'C', min_format => 2024},
    {name => 'lap_distance',                       type => 'f<'},
    {name => 'total_distance',                     type => 'f<'},
    {name => 'safety_car_delta',                   type => 'f<'},
    {name => 'car_position',                       type => 'C'},
    {name => 'current_lap_num',                    type => 'C'},
    {name => 'pit_status',                      type => 'C', enum => {0 => 'none', 1 => 'pitting', 2 => 'in_pit_area'}},
    {name => 'num_pit_stops',                   type => 'C'},
    {name => 'sector',                          type => 'C', enum => {0 => 'sector1', 1 => 'sector2', 2 => 'sector3'}},
    {name => 'current_lap_invalid',             type => 'C', enum => {0 => 'valid',   1 => 'invalid'}},
    {name => 'penalties',                       type => 'C'},
    {name => 'total_warnings',                  type => 'C'},
    {name => 'corner_cutting_warnings',         type => 'C', min_format => 2023},
    {name => 'num_unserved_drive_through_pens', type => 'C'},
    {name => 'num_unserved_stop_go_pens',       type => 'C'},
    {name => 'grid_position',                   type => 'C'},
    {
        name => 'driver_status',
        type => 'C',
        enum => {0 => 'in_garage', 1 => 'flying_lap', 2 => 'in_lap', 3 => 'out_lap', 4 => 'on_track'}
    },
    {name => 'result_status',               type => 'C', enum => \%RESULT_STATUS},
    {name => 'pit_lane_timer_active',       type => 'C', enum => {0 => 'inactive', 1 => 'active'}},
    {name => 'pit_lane_time_in_lane_in_ms', type => 'v'},
    {name => 'pit_stop_timer_in_ms',        type => 'v'},
    {name => 'pit_stop_should_serve_pen',   type => 'C'},
    {name => 'speed_trap_fastest_speed',    type => 'f<', min_format => 2024},
    {name => 'speed_trap_fastest_lap',      type => 'C',  min_format => 2024}
);

sub sector1_time_in_ms          { join_time(shift, 'sector1_time') }
sub sector2_time_in_ms          { join_time(shift, 'sector2_time') }
sub delta_to_car_in_front_in_ms { join_time(shift, 'delta_to_car_in_front') }
sub delta_to_race_leader_in_ms  { join_time(shift, 'delta_to_race_leader') }

sub is_active    { $_[0]->result_status_name eq 'active'                                                   ? 1 : 0 }
sub is_finished  { $_[0]->result_status_name eq 'finished'                                                 ? 1 : 0 }
sub is_in_garage { $_[0]->driver_status_name eq 'in_garage'                                                ? 1 : 0 }
sub is_in_pit    { $_[0]->pit_status                                                                       ? 1 : 0 }
sub is_retired   { $_[0]->result_status_name =~ /^(?:did_not_finish|disqualified|not_classified|retired)$/ ? 1 : 0 }

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::LapData::Car - Lap data of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(lap_data => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->last_lap_time_in_ms;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::LapData::Car> is the lap data of a single car
in L<Games::F1::Telemetry::Packet::LapData>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::LapData::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->last_lap_time_in_ms

Last lap time in milliseconds.

Type: uint32.

=item $car->current_lap_time_in_ms

Current time around the lap in milliseconds.

Type: uint32.

=item $car->sector1_time_ms_part

Sector 1 time milliseconds part.

Type: uint16.

=item $car->sector1_time_minutes_part

Sector 1 whole minute part.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $car->sector2_time_ms_part

Sector 2 time milliseconds part.

Type: uint16.

=item $car->sector2_time_minutes_part

Sector 2 whole minute part.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $car->delta_to_car_in_front_ms_part

Time delta to car in front milliseconds part.

Type: uint16.

Available since the 2023 format, C<undef> in the other formats.

=item $car->delta_to_car_in_front_minutes_part

Time delta to car in front whole minute part.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $car->delta_to_race_leader_ms_part

Time delta to race leader milliseconds part.

Type: uint16.

Available since the 2023 format, C<undef> in the other formats.

=item $car->delta_to_race_leader_minutes_part

Time delta to race leader whole minute part.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $car->lap_distance

Distance vehicle is around current lap in metres - could be negative if line
hasn't been crossed yet.

Type: float.

=item $car->total_distance

Total distance travelled in session in metres - could be negative if line
hasn't been crossed yet.

Type: float.

=item $car->safety_car_delta

Delta in seconds for safety car.

Type: float.

=item $car->car_position

Car race position.

Type: uint8.

=item $car->current_lap_num

Current lap number.

Type: uint8.

=item $car->pit_status

Pit status of the car.

Type: uint8.

Values:

=over

=item * C<0>, none

=item * C<1>, pitting

=item * C<2>, in_pit_area

=back

=item $car->pit_status_name

Return the name of the C<pit_status> value.

=item $car->num_pit_stops

Number of pit stops taken in this race.

Type: uint8.

=item $car->sector

Current sector.

Type: uint8.

Values:

=over

=item * C<0>, sector1

=item * C<1>, sector2

=item * C<2>, sector3

=back

=item $car->sector_name

Return the name of the C<sector> value.

=item $car->current_lap_invalid

Current lap invalid.

Type: uint8.

Values:

=over

=item * C<0>, valid

=item * C<1>, invalid

=back

=item $car->current_lap_invalid_name

Return the name of the C<current_lap_invalid> value.

=item $car->penalties

Accumulated time penalties in seconds to be added.

Type: uint8.

=item $car->total_warnings

Accumulated number of warnings issued.

Type: uint8.

=item $car->corner_cutting_warnings

Accumulated number of corner cutting warnings issued.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $car->num_unserved_drive_through_pens

Num drive through pens left to serve.

Type: uint8.

=item $car->num_unserved_stop_go_pens

Num stop go pens left to serve.

Type: uint8.

=item $car->grid_position

Grid position the vehicle started the race in.

Type: uint8.

=item $car->driver_status

Status of driver.

Type: uint8.

Values:

=over

=item * C<0>, in_garage

=item * C<1>, flying_lap

=item * C<2>, in_lap

=item * C<3>, out_lap

=item * C<4>, on_track

=back

=item $car->driver_status_name

Return the name of the C<driver_status> value.

=item $car->result_status

Result status.

Type: uint8.

Values:

=over

=item * C<0>, invalid

=item * C<1>, inactive

=item * C<2>, active

=item * C<3>, finished

=item * C<4>, did_not_finish

=item * C<5>, disqualified

=item * C<6>, not_classified

=item * C<7>, retired

=back

=item $car->result_status_name

Return the name of the C<result_status> value.

=item $car->pit_lane_timer_active

Pit lane timing.

Type: uint8.

Values:

=over

=item * C<0>, inactive

=item * C<1>, active

=back

=item $car->pit_lane_timer_active_name

Return the name of the C<pit_lane_timer_active> value.

=item $car->pit_lane_time_in_lane_in_ms

If active, the current time spent in the pit lane in ms.

Type: uint16.

=item $car->pit_stop_timer_in_ms

Time of the actual pit stop in ms.

Type: uint16.

=item $car->pit_stop_should_serve_pen

Whether the car should serve a penalty at this stop.

Type: uint8.

=item $car->speed_trap_fastest_speed

Fastest speed through speed trap for this car in kmph.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $car->speed_trap_fastest_lap

Lap no the fastest speed was achieved, 255 = not set.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $car->sector1_time_in_ms

Return the sector 1 time in milliseconds, minutes included.

=item $car->sector2_time_in_ms

Return the sector 2 time in milliseconds, minutes included.

=item $car->delta_to_car_in_front_in_ms

Return the delta to the car in front in milliseconds, minutes included.

Available since the 2023 format, C<undef> in the other formats.

=item $car->delta_to_race_leader_in_ms

Return the delta to the race leader in milliseconds, minutes included.

Available since the 2023 format, C<undef> in the other formats.

=item $car->is_active

Return C<1> if C<result_status_name> is C<active>, C<0> otherwise.

=item $car->is_finished

Return C<1> if C<result_status_name> is C<finished>, C<0> otherwise.

=item $car->is_in_garage

Return C<1> if C<driver_status_name> is C<in_garage>, C<0> otherwise.

=item $car->is_in_pit

Return C<1> if the car is pitting or in the pit area, C<0> otherwise.

=item $car->is_retired

Return C<1> if C<result_status_name> is C<did_not_finish>, C<disqualified>,
C<not_classified> or C<retired>, C<0> otherwise.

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
