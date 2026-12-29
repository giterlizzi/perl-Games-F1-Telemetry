package Games::F1::Telemetry::Packet::Event::Penalty;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# PENA

define_fields(
    {
        name => 'penalty_type',
        type => 'C',
        enum => {
            0  => 'drive_through',
            1  => 'stop_go',
            2  => 'grid_penalty',
            3  => 'penalty_reminder',
            4  => 'time_penalty',
            5  => 'warning',
            6  => 'disqualified',
            7  => 'removed_from_formation_lap',
            8  => 'parked_too_long_timer',
            9  => 'tyre_regulations',
            10 => 'this_lap_invalidated',
            11 => 'this_and_next_lap_invalidated',
            12 => 'this_lap_invalidated_without_reason',
            13 => 'this_and_next_lap_invalidated_without_reason',
            14 => 'this_and_previous_lap_invalidated',
            15 => 'this_and_previous_lap_invalidated_without_reason',
            16 => 'retired',
            17 => 'black_flag_timer'
        }
    },
    {
        name       => 'infringement_type',
        type       => 'C',
        max_format => 2022,
        enum       => {
            0  => 'blocking_by_slow_driving',
            1  => 'blocking_by_wrong_way_driving',
            2  => 'reversing_off_the_start_line',
            3  => 'big_collision',
            4  => 'small_collision',
            5  => 'collision_failed_to_hand_back_position_single',
            6  => 'collision_failed_to_hand_back_position_multiple',
            7  => 'corner_cutting_gained_time',
            8  => 'corner_cutting_overtake_single',
            9  => 'corner_cutting_overtake_multiple',
            10 => 'crossed_pit_exit_lane',
            11 => 'ignoring_blue_flags',
            12 => 'ignoring_yellow_flags',
            13 => 'ignoring_drive_through',
            14 => 'too_many_drive_throughs',
            15 => 'drive_through_reminder_serve_within_n_laps',
            16 => 'drive_through_reminder_serve_this_lap',
            17 => 'pit_lane_speeding',
            18 => 'parked_for_too_long',
            19 => 'ignoring_tyre_regulations',
            20 => 'too_many_penalties',
            21 => 'multiple_warnings',
            22 => 'approaching_disqualification',
            23 => 'tyre_regulations_select_single',
            24 => 'tyre_regulations_select_multiple',
            25 => 'lap_invalidated_corner_cutting',
            26 => 'lap_invalidated_running_wide',
            27 => 'corner_cutting_ran_wide_gained_time_minor',
            28 => 'corner_cutting_ran_wide_gained_time_significant',
            29 => 'corner_cutting_ran_wide_gained_time_extreme',
            30 => 'lap_invalidated_wall_riding',
            31 => 'lap_invalidated_flashback_used',
            32 => 'lap_invalidated_reset_to_track',
            33 => 'blocking_the_pitlane',
            34 => 'jump_start',
            35 => 'safety_car_to_car_collision',
            36 => 'safety_car_illegal_overtake',
            37 => 'safety_car_exceeding_allowed_pace',
            38 => 'virtual_safety_car_exceeding_allowed_pace',
            39 => 'formation_lap_below_allowed_speed',
            40 => 'retired_mechanical_failure',
            41 => 'retired_terminally_damaged',
            42 => 'safety_car_falling_too_far_back',
            43 => 'black_flag_timer',
            44 => 'unserved_stop_go_penalty',
            45 => 'unserved_drive_through_penalty',
            46 => 'engine_component_change',
            47 => 'gearbox_change',
            48 => 'league_grid_penalty',
            49 => 'retry_penalty',
            50 => 'illegal_time_gain',
            51 => 'mandatory_pitstop'
        }
    },
    {
        name       => 'infringement_type',
        type       => 'C',
        min_format => 2023,
        enum       => {
            0  => 'blocking_by_slow_driving',
            1  => 'blocking_by_wrong_way_driving',
            2  => 'reversing_off_the_start_line',
            3  => 'big_collision',
            4  => 'small_collision',
            5  => 'collision_failed_to_hand_back_position_single',
            6  => 'collision_failed_to_hand_back_position_multiple',
            7  => 'corner_cutting_gained_time',
            8  => 'corner_cutting_overtake_single',
            9  => 'corner_cutting_overtake_multiple',
            10 => 'crossed_pit_exit_lane',
            11 => 'ignoring_blue_flags',
            12 => 'ignoring_yellow_flags',
            13 => 'ignoring_drive_through',
            14 => 'too_many_drive_throughs',
            15 => 'drive_through_reminder_serve_within_n_laps',
            16 => 'drive_through_reminder_serve_this_lap',
            17 => 'pit_lane_speeding',
            18 => 'parked_for_too_long',
            19 => 'ignoring_tyre_regulations',
            20 => 'too_many_penalties',
            21 => 'multiple_warnings',
            22 => 'approaching_disqualification',
            23 => 'tyre_regulations_select_single',
            24 => 'tyre_regulations_select_multiple',
            25 => 'lap_invalidated_corner_cutting',
            26 => 'lap_invalidated_running_wide',
            27 => 'corner_cutting_ran_wide_gained_time_minor',
            28 => 'corner_cutting_ran_wide_gained_time_significant',
            29 => 'corner_cutting_ran_wide_gained_time_extreme',
            30 => 'lap_invalidated_wall_riding',
            31 => 'lap_invalidated_flashback_used',
            32 => 'lap_invalidated_reset_to_track',
            33 => 'blocking_the_pitlane',
            34 => 'jump_start',
            35 => 'safety_car_to_car_collision',
            36 => 'safety_car_illegal_overtake',
            37 => 'safety_car_exceeding_allowed_pace',
            38 => 'virtual_safety_car_exceeding_allowed_pace',
            39 => 'formation_lap_below_allowed_speed',
            40 => 'formation_lap_parking',
            41 => 'retired_mechanical_failure',
            42 => 'retired_terminally_damaged',
            43 => 'safety_car_falling_too_far_back',
            44 => 'black_flag_timer',
            45 => 'unserved_stop_go_penalty',
            46 => 'unserved_drive_through_penalty',
            47 => 'engine_component_change',
            48 => 'gearbox_change',
            49 => 'parc_ferme_change',
            50 => 'league_grid_penalty',
            51 => 'retry_penalty',
            52 => 'illegal_time_gain',
            53 => 'mandatory_pitstop',
            54 => 'attribute_assigned'
        }
    },
    {name => 'vehicle_idx',       type => 'C'},
    {name => 'other_vehicle_idx', type => 'C'},
    {name => 'time',              type => 'C'},
    {name => 'lap_num',           type => 'C'},
    {name => 'places_gained',     type => 'C'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::Penalty - Details of the "Penalty" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(penalty_issued => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->penalty_type;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::Penalty> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::Penalty> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->penalty_type

Penalty type.

Type: uint8.

Values:

=over

=item * C<0>, drive_through

=item * C<1>, stop_go

=item * C<2>, grid_penalty

=item * C<3>, penalty_reminder

=item * C<4>, time_penalty

=item * C<5>, warning

=item * C<6>, disqualified

=item * C<7>, removed_from_formation_lap

=item * C<8>, parked_too_long_timer

=item * C<9>, tyre_regulations

=item * C<10>, this_lap_invalidated

=item * C<11>, this_and_next_lap_invalidated

=item * C<12>, this_lap_invalidated_without_reason

=item * C<13>, this_and_next_lap_invalidated_without_reason

=item * C<14>, this_and_previous_lap_invalidated

=item * C<15>, this_and_previous_lap_invalidated_without_reason

=item * C<16>, retired

=item * C<17>, black_flag_timer

=back

=item $details->penalty_type_name

Return the name of the C<penalty_type> value.

=item $details->infringement_type

Infringement type.

Type: uint8.

Values until the 2022 format:

=over

=item * C<0>, blocking_by_slow_driving

=item * C<1>, blocking_by_wrong_way_driving

=item * C<2>, reversing_off_the_start_line

=item * C<3>, big_collision

=item * C<4>, small_collision

=item * C<5>, collision_failed_to_hand_back_position_single

=item * C<6>, collision_failed_to_hand_back_position_multiple

=item * C<7>, corner_cutting_gained_time

=item * C<8>, corner_cutting_overtake_single

=item * C<9>, corner_cutting_overtake_multiple

=item * C<10>, crossed_pit_exit_lane

=item * C<11>, ignoring_blue_flags

=item * C<12>, ignoring_yellow_flags

=item * C<13>, ignoring_drive_through

=item * C<14>, too_many_drive_throughs

=item * C<15>, drive_through_reminder_serve_within_n_laps

=item * C<16>, drive_through_reminder_serve_this_lap

=item * C<17>, pit_lane_speeding

=item * C<18>, parked_for_too_long

=item * C<19>, ignoring_tyre_regulations

=item * C<20>, too_many_penalties

=item * C<21>, multiple_warnings

=item * C<22>, approaching_disqualification

=item * C<23>, tyre_regulations_select_single

=item * C<24>, tyre_regulations_select_multiple

=item * C<25>, lap_invalidated_corner_cutting

=item * C<26>, lap_invalidated_running_wide

=item * C<27>, corner_cutting_ran_wide_gained_time_minor

=item * C<28>, corner_cutting_ran_wide_gained_time_significant

=item * C<29>, corner_cutting_ran_wide_gained_time_extreme

=item * C<30>, lap_invalidated_wall_riding

=item * C<31>, lap_invalidated_flashback_used

=item * C<32>, lap_invalidated_reset_to_track

=item * C<33>, blocking_the_pitlane

=item * C<34>, jump_start

=item * C<35>, safety_car_to_car_collision

=item * C<36>, safety_car_illegal_overtake

=item * C<37>, safety_car_exceeding_allowed_pace

=item * C<38>, virtual_safety_car_exceeding_allowed_pace

=item * C<39>, formation_lap_below_allowed_speed

=item * C<40>, retired_mechanical_failure

=item * C<41>, retired_terminally_damaged

=item * C<42>, safety_car_falling_too_far_back

=item * C<43>, black_flag_timer

=item * C<44>, unserved_stop_go_penalty

=item * C<45>, unserved_drive_through_penalty

=item * C<46>, engine_component_change

=item * C<47>, gearbox_change

=item * C<48>, league_grid_penalty

=item * C<49>, retry_penalty

=item * C<50>, illegal_time_gain

=item * C<51>, mandatory_pitstop

=back

Values since the 2023 format:

=over

=item * C<0>, blocking_by_slow_driving

=item * C<1>, blocking_by_wrong_way_driving

=item * C<2>, reversing_off_the_start_line

=item * C<3>, big_collision

=item * C<4>, small_collision

=item * C<5>, collision_failed_to_hand_back_position_single

=item * C<6>, collision_failed_to_hand_back_position_multiple

=item * C<7>, corner_cutting_gained_time

=item * C<8>, corner_cutting_overtake_single

=item * C<9>, corner_cutting_overtake_multiple

=item * C<10>, crossed_pit_exit_lane

=item * C<11>, ignoring_blue_flags

=item * C<12>, ignoring_yellow_flags

=item * C<13>, ignoring_drive_through

=item * C<14>, too_many_drive_throughs

=item * C<15>, drive_through_reminder_serve_within_n_laps

=item * C<16>, drive_through_reminder_serve_this_lap

=item * C<17>, pit_lane_speeding

=item * C<18>, parked_for_too_long

=item * C<19>, ignoring_tyre_regulations

=item * C<20>, too_many_penalties

=item * C<21>, multiple_warnings

=item * C<22>, approaching_disqualification

=item * C<23>, tyre_regulations_select_single

=item * C<24>, tyre_regulations_select_multiple

=item * C<25>, lap_invalidated_corner_cutting

=item * C<26>, lap_invalidated_running_wide

=item * C<27>, corner_cutting_ran_wide_gained_time_minor

=item * C<28>, corner_cutting_ran_wide_gained_time_significant

=item * C<29>, corner_cutting_ran_wide_gained_time_extreme

=item * C<30>, lap_invalidated_wall_riding

=item * C<31>, lap_invalidated_flashback_used

=item * C<32>, lap_invalidated_reset_to_track

=item * C<33>, blocking_the_pitlane

=item * C<34>, jump_start

=item * C<35>, safety_car_to_car_collision

=item * C<36>, safety_car_illegal_overtake

=item * C<37>, safety_car_exceeding_allowed_pace

=item * C<38>, virtual_safety_car_exceeding_allowed_pace

=item * C<39>, formation_lap_below_allowed_speed

=item * C<40>, formation_lap_parking

=item * C<41>, retired_mechanical_failure

=item * C<42>, retired_terminally_damaged

=item * C<43>, safety_car_falling_too_far_back

=item * C<44>, black_flag_timer

=item * C<45>, unserved_stop_go_penalty

=item * C<46>, unserved_drive_through_penalty

=item * C<47>, engine_component_change

=item * C<48>, gearbox_change

=item * C<49>, parc_ferme_change

=item * C<50>, league_grid_penalty

=item * C<51>, retry_penalty

=item * C<52>, illegal_time_gain

=item * C<53>, mandatory_pitstop

=item * C<54>, attribute_assigned

=back

=item $details->infringement_type_name

Return the name of the C<infringement_type> value.

=item $details->vehicle_idx

Vehicle index of the car the penalty is applied to.

Type: uint8.

=item $details->other_vehicle_idx

Vehicle index of the other car involved.

Type: uint8.

=item $details->time

Time gained, or time spent doing action in seconds.

Type: uint8.

=item $details->lap_num

Lap the penalty occurred on.

Type: uint8.

=item $details->places_gained

Number of places gained by this.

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
