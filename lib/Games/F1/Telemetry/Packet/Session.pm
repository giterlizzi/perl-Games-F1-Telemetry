package Games::F1::Telemetry::Packet::Session;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Util      qw(first_items);
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Enums     qw(
    %WEATHER %TRACK %FORMULA %GAME_MODE %RULESET
    %SESSION_TYPE_2022 %SESSION_TYPE_2024 %SAFETY_CAR_STATUS
    %OFF_ON %GEARBOX_ASSIST %TRACTION_CONTROL
);
use Games::F1::Telemetry::Packet::Session::MarshalZone;
use Games::F1::Telemetry::Packet::Session::WeatherForecastSample;
use Games::F1::Telemetry::Packet::Session::Zone;

sub id   {PACKET_SESSION}
sub type {'session'}

my %ON_OFF     = (0 => 'on',       1 => 'off');
my %DISABLED   = (0 => 'disabled', 1 => 'enabled');
my %SPEED_UNIT = (0 => 'mph',      1 => 'kph');
my %TEMP_UNIT  = (0 => 'celsius',  1 => 'fahrenheit');

my %EXPERIENCE = (0 => 'broadcast', 1 => 'immersive', 255 => 'not_applicable');
my %FREQUENCY  = (0 => 'off', 1 => 'reduced', 2 => 'standard', 3 => 'increased');

define_fields(

    {name => 'weather',                type       => 'C', enum => \%WEATHER},
    {name => 'track_temperature',      type       => 'c', unit => '°C'},
    {name => 'air_temperature',        type       => 'c', unit => '°C'},
    {name => 'total_laps',             type       => 'C'},
    {name => 'track_length',           type       => 'v', unit       => 'm'},
    {name => 'session_type',           type       => 'C', max_format => 2023, enum => \%SESSION_TYPE_2022},
    {name => 'session_type',           type       => 'C', min_format => 2024, enum => \%SESSION_TYPE_2024},
    {name => 'track_id',               type       => 'c', enum       => \%TRACK},
    {name => 'formula',                type       => 'C', enum       => \%FORMULA},
    {name => 'session_time_left',      type       => 'v', unit       => 's'},
    {name => 'session_duration',       type       => 'v', unit       => 's'},
    {name => 'pit_speed_limit',        type       => 'C', unit       => 'km/h'},
    {name => 'game_paused',            type       => 'C'},
    {name => 'is_spectating',          type       => 'C'},
    {name => 'spectator_car_index',    type       => 'C'},
    {name => 'sli_pro_native_support', type       => 'C', enum => {0 => 'inactive', 1 => 'active'}},
    {name => 'num_marshal_zones',      type       => 'C'},
    {name => 'marshal_zones',          struct     => 'Games::F1::Telemetry::Packet::Session::MarshalZone', count => 21},
    {name => 'safety_car_status',      type       => 'C', enum => \%SAFETY_CAR_STATUS},
    {name => 'network_game',           type       => 'C', enum => {0 => 'offline', 1 => 'online'}},
    {name => 'num_weather_forecast_samples', type => 'C'},
    {
        name       => 'weather_forecast_samples',
        struct     => 'Games::F1::Telemetry::Packet::Session::WeatherForecastSample',
        count      => 56,
        max_format => 2023
    },
    {
        name       => 'weather_forecast_samples',
        struct     => 'Games::F1::Telemetry::Packet::Session::WeatherForecastSample',
        count      => 64,
        min_format => 2024
    },
    {name => 'forecast_accuracy',          type => 'C', enum => {0 => 'perfect', 1 => 'approximate'}},
    {name => 'ai_difficulty',              type => 'C'},
    {name => 'season_link_identifier',     type => 'V'},
    {name => 'weekend_link_identifier',    type => 'V'},
    {name => 'session_link_identifier',    type => 'V'},
    {name => 'pit_stop_window_ideal_lap',  type => 'C'},
    {name => 'pit_stop_window_latest_lap', type => 'C'},
    {name => 'pit_stop_rejoin_position',   type => 'C'},
    {name => 'steering_assist',            type => 'C', enum => \%OFF_ON},
    {name => 'braking_assist',             type => 'C', enum => {0 => 'off', 1 => 'low', 2 => 'medium', 3 => 'high'}},
    {name => 'gearbox_assist',             type => 'C', enum => \%GEARBOX_ASSIST},
    {name => 'pit_assist',                 type => 'C', enum => \%OFF_ON},
    {name => 'pit_release_assist',         type => 'C', enum => \%OFF_ON},
    {name => 'ers_assist',                 type => 'C', enum => \%OFF_ON},
    {name => 'drs_assist',                 type => 'C', enum => \%OFF_ON},
    {name => 'dynamic_racing_line',        type => 'C', enum => {0 => 'off', 1 => 'corners_only', 2 => 'full'}},
    {name => 'dynamic_racing_line_type',   type => 'C', enum => {0 => '2d',  1 => '3d'}},
    {name => 'game_mode',                  type => 'C', enum => \%GAME_MODE},
    {name => 'rule_set',                   type => 'C', enum => \%RULESET},
    {name => 'time_of_day',                type => 'V', unit => 'min'},
    {
        name => 'session_length',
        type => 'C',
        enum =>
            {0 => 'none', 2 => 'very_short', 3 => 'short', 4 => 'medium', 5 => 'medium_long', 6 => 'long', 7 => 'full'}
    },

    {name => 'speed_units_lead_player',            type => 'C', min_format => 2023, enum => \%SPEED_UNIT},
    {name => 'temperature_units_lead_player',      type => 'C', min_format => 2023, enum => \%TEMP_UNIT},
    {name => 'speed_units_secondary_player',       type => 'C', min_format => 2023, enum => \%SPEED_UNIT},
    {name => 'temperature_units_secondary_player', type => 'C', min_format => 2023, enum => \%TEMP_UNIT},
    {name => 'num_safety_car_periods',             type => 'C', min_format => 2023},
    {name => 'num_virtual_safety_car_periods',     type => 'C', min_format => 2023},
    {name => 'num_red_flag_periods',               type => 'C', min_format => 2023},

    {name => 'equal_car_performance', type => 'C', min_format => 2024, enum => \%OFF_ON},
    {
        name       => 'recovery_mode',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'none', 1 => 'flashbacks', 2 => 'auto_recovery'}
    },
    {
        name       => 'flashback_limit',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'low', 1 => 'medium', 2 => 'high', 3 => 'unlimited'}
    },
    {name => 'surface_type',  type => 'C', min_format => 2024, enum => {0 => 'simplified', 1 => 'realistic'}},
    {name => 'low_fuel_mode', type => 'C', min_format => 2024, enum => {0 => 'easy',       1 => 'hard'}},
    {name => 'race_starts',   type => 'C', min_format => 2024, enum => {0 => 'manual',     1 => 'assisted'}},
    {
        name       => 'tyre_temperature',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'surface_only', 1 => 'surface_and_carcass'}
    },
    {name => 'pit_lane_tyre_sim', type => 'C', min_format => 2024, enum => \%ON_OFF},
    {
        name       => 'car_damage',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'off', 1 => 'reduced', 2 => 'standard', 3 => 'simulation'}
    },
    {
        name       => 'car_damage_rate',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'reduced', 1 => 'standard', 2 => 'simulation'}
    },
    {
        name       => 'collisions',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'off', 1 => 'player_to_player_off', 2 => 'on'}
    },
    {name => 'collisions_off_for_first_lap_only', type => 'C', min_format => 2024, enum => \%DISABLED},
    {name => 'mp_unsafe_pit_release',             type => 'C', min_format => 2024, enum => \%ON_OFF},
    {name => 'mp_off_for_griefing',               type => 'C', min_format => 2024, enum => \%DISABLED},
    {name => 'corner_cutting_stringency', type => 'C', min_format => 2024, enum => {0 => 'regular', 1 => 'strict'}},
    {name => 'parc_ferme_rules',          type => 'C', min_format => 2024, enum => \%OFF_ON},
    {
        name       => 'pit_stop_experience',
        type       => 'C',
        min_format => 2024,
        enum       => {0 => 'automatic', 1 => 'broadcast', 2 => 'immersive'}
    },
    {name => 'safety_car',                 type => 'C',  min_format => 2024, enum => \%FREQUENCY},
    {name => 'safety_car_experience',      type => 'C',  min_format => 2024, enum => \%EXPERIENCE},
    {name => 'formation_lap',              type => 'C',  min_format => 2024, enum => \%OFF_ON},
    {name => 'formation_lap_experience',   type => 'C',  min_format => 2024, enum => \%EXPERIENCE},
    {name => 'red_flags',                  type => 'C',  min_format => 2024, enum => \%FREQUENCY},
    {name => 'affects_licence_level_solo', type => 'C',  min_format => 2024, enum => \%OFF_ON},
    {name => 'affects_licence_level_mp',   type => 'C',  min_format => 2024, enum => \%OFF_ON},
    {name => 'num_sessions_in_weekend',    type => 'C',  min_format => 2024},
    {name => 'weekend_structure',          type => 'C',  min_format => 2024, count => 12},
    {name => 'sector2_lap_distance_start', type => 'f<', min_format => 2024, unit  => 'm'},
    {name => 'sector3_lap_distance_start', type => 'f<', min_format => 2024, unit  => 'm'},

    {name => 'active_aero_track_status',   type => 'C', min_format => 2026, enum => {0 => 'full', 1 => 'partial'}},
    {name => 'num_active_aero_zones_full', type => 'C', min_format => 2026},
    {
        name       => 'active_aero_zones_full',
        struct     => 'Games::F1::Telemetry::Packet::Session::Zone',
        count      => 8,
        min_format => 2026
    },
    {name => 'num_active_aero_zones_partial', type => 'C', min_format => 2026},
    {
        name       => 'active_aero_zones_partial',
        struct     => 'Games::F1::Telemetry::Packet::Session::Zone',
        count      => 8,
        min_format => 2026
    },
    {name => 'num_drs_zones', type   => 'C',                                           min_format => 2026},
    {name => 'drs_zones',     struct => 'Games::F1::Telemetry::Packet::Session::Zone', count => 4, min_format => 2026},
    {name => 'start_reaction_time',        type => 'f<', min_format => 2026, unit => 's'},
    {name => 'anti_lock_brakes_assist',    type => 'C',  min_format => 2026, enum => \%OFF_ON},
    {name => 'traction_control_assist',    type => 'C',  min_format => 2026, enum => \%TRACTION_CONTROL},
    {name => 'dynamic_racing_line_hi_vis', type => 'C',  min_format => 2026, enum => \%OFF_ON},
    {
        name       => 'dynamic_racing_line_colour_blind',
        type       => 'C',
        min_format => 2026,
        enum       => {0 => 'off', 1 => 'protanopia', 2 => 'deuteranopia', 3 => 'tritanopia'}
    },
    {name => 'recurring_rewind_prompt', type => 'C', min_format => 2026, enum => \%OFF_ON}
);

sub is_practice   { shift->session_type_name =~ /practice/            ? 1 : 0 }
sub is_qualifying { shift->session_type_name =~ /qualifying|shootout/ ? 1 : 0 }
sub is_race       { shift->session_type_name =~ /^race/               ? 1 : 0 }
sub is_time_trial { shift->session_type_name eq 'time_trial'          ? 1 : 0 }

sub active_marshal_zones { first_items($_[0]->marshal_zones, $_[0]->num_marshal_zones) }

sub active_weather_forecast_samples {
    first_items($_[0]->weather_forecast_samples, $_[0]->num_weather_forecast_samples);
}

sub active_drs_zones { first_items($_[0]->drs_zones, $_[0]->num_drs_zones) }

sub active_aero_zones {
    my $self = shift;
    return $self->active_aero_track_status
        ? first_items($self->active_aero_zones_partial, $self->num_active_aero_zones_partial)
        : first_items($self->active_aero_zones_full,    $self->num_active_aero_zones_full);
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Session - Session packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session => sub {
        my ($packet) = @_;
        say $packet->weather;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Session> is the packet with the session.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Session> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->weather

Weather.

Type: uint8.

Values:

=over

=item * C<0>, clear

=item * C<1>, light_cloud

=item * C<2>, overcast

=item * C<3>, light_rain

=item * C<4>, heavy_rain

=item * C<5>, storm

=back

=item $packet->weather_name

Return the name of the C<weather> value.

=item $packet->track_temperature

Track temp. in degrees celsius.

Unit: °C.

Type: int8.

=item $packet->air_temperature

Air temp. in degrees celsius.

Unit: °C.

Type: int8.

=item $packet->total_laps

Total number of laps in this race.

Type: uint8.

=item $packet->track_length

Track length in metres.

Unit: m.

Type: uint16.

=item $packet->session_type

Type of session.

Type: uint8.

Values until the 2023 format:

=over

=item * C<0>, unknown

=item * C<1>, practice_1

=item * C<2>, practice_2

=item * C<3>, practice_3

=item * C<4>, short_practice

=item * C<5>, qualifying_1

=item * C<6>, qualifying_2

=item * C<7>, qualifying_3

=item * C<8>, short_qualifying

=item * C<9>, one_shot_qualifying

=item * C<10>, race

=item * C<11>, race_2

=item * C<12>, race_3

=item * C<13>, time_trial

=back

Values since the 2024 format:

=over

=item * C<0>, unknown

=item * C<1>, practice_1

=item * C<2>, practice_2

=item * C<3>, practice_3

=item * C<4>, short_practice

=item * C<5>, qualifying_1

=item * C<6>, qualifying_2

=item * C<7>, qualifying_3

=item * C<8>, short_qualifying

=item * C<9>, one_shot_qualifying

=item * C<10>, sprint_shootout_1

=item * C<11>, sprint_shootout_2

=item * C<12>, sprint_shootout_3

=item * C<13>, short_sprint_shootout

=item * C<14>, one_shot_sprint_shootout

=item * C<15>, race

=item * C<16>, race_2

=item * C<17>, race_3

=item * C<18>, time_trial

=back

=item $packet->session_type_name

Return the name of the C<session_type> value.

=item $packet->track_id

Track, C<-1> if unknown.

Type: int8.

Values:

=over

=item * C<-1>, unknown

=item * C<0>, melbourne

=item * C<1>, paul_ricard

=item * C<2>, shanghai

=item * C<3>, sakhir

=item * C<4>, catalunya

=item * C<5>, monaco

=item * C<6>, montreal

=item * C<7>, silverstone

=item * C<8>, hockenheim

=item * C<9>, hungaroring

=item * C<10>, spa

=item * C<11>, monza

=item * C<12>, singapore

=item * C<13>, suzuka

=item * C<14>, abu_dhabi

=item * C<15>, texas

=item * C<16>, brazil

=item * C<17>, austria

=item * C<18>, sochi

=item * C<19>, mexico

=item * C<20>, baku

=item * C<21>, sakhir_short

=item * C<22>, silverstone_short

=item * C<23>, texas_short

=item * C<24>, suzuka_short

=item * C<25>, hanoi

=item * C<26>, zandvoort

=item * C<27>, imola

=item * C<28>, portimao

=item * C<29>, jeddah

=item * C<30>, miami

=item * C<31>, las_vegas

=item * C<32>, losail

=item * C<39>, silverstone_reverse

=item * C<40>, austria_reverse

=item * C<41>, zandvoort_reverse

=item * C<42>, madrid

=back

=item $packet->track_id_name

Return the name of the C<track_id> value.

=item $packet->formula

Formula.

Type: uint8.

Values:

=over

=item * C<0>, f1_modern

=item * C<1>, f1_classic

=item * C<2>, f2

=item * C<3>, f1_generic

=item * C<4>, beta

=item * C<5>, supercars

=item * C<6>, esports

=item * C<7>, f2_2021

=item * C<8>, f1_world

=item * C<9>, f1_elimination

=item * C<13>, f1_26

=back

=item $packet->formula_name

Return the name of the C<formula> value.

=item $packet->session_time_left

Time left in session in seconds.

Unit: s.

Type: uint16.

=item $packet->session_duration

Session duration in seconds.

Unit: s.

Type: uint16.

=item $packet->pit_speed_limit

Pit speed limit in kilometres per hour.

Unit: km/h.

Type: uint8.

=item $packet->game_paused

Whether the game is paused - network game only.

Type: uint8.

=item $packet->is_spectating

Whether the player is spectating.

Type: uint8.

=item $packet->spectator_car_index

Index of the car being spectated.

Type: uint8.

=item $packet->sli_pro_native_support

SLI Pro support.

Type: uint8.

Values:

=over

=item * C<0>, inactive

=item * C<1>, active

=back

=item $packet->sli_pro_native_support_name

Return the name of the C<sli_pro_native_support> value.

=item $packet->num_marshal_zones

Number of marshal zones in use.

Type: uint8.

=item $packet->marshal_zones

Marshal zones. See C<active_marshal_zones>.

Array of L<Games::F1::Telemetry::Packet::Session::MarshalZone>: 21 items.

=item $packet->safety_car_status

Type of safety car on track.

Type: uint8.

Values:

=over

=item * C<0>, none

=item * C<1>, full

=item * C<2>, virtual

=item * C<3>, formation_lap

=back

=item $packet->safety_car_status_name

Return the name of the C<safety_car_status> value.

=item $packet->network_game

Whether the game is online.

Type: uint8.

Values:

=over

=item * C<0>, offline

=item * C<1>, online

=back

=item $packet->network_game_name

Return the name of the C<network_game> value.

=item $packet->num_weather_forecast_samples

Number of weather forecast samples in use.

Type: uint8.

=item $packet->weather_forecast_samples

Weather forecast. See C<active_weather_forecast_samples>.

Array of L<Games::F1::Telemetry::Packet::Session::WeatherForecastSample>: 56
items until the 2023 format, 64 items since the 2024 format.

=item $packet->forecast_accuracy

Accuracy of the weather forecast.

Type: uint8.

Values:

=over

=item * C<0>, perfect

=item * C<1>, approximate

=back

=item $packet->forecast_accuracy_name

Return the name of the C<forecast_accuracy> value.

=item $packet->ai_difficulty

AI difficulty - 0-110.

Type: uint8.

=item $packet->season_link_identifier

Identifier for season - persists across saves.

Type: uint32.

=item $packet->weekend_link_identifier

Identifier for weekend - persists across saves.

Type: uint32.

=item $packet->session_link_identifier

Identifier for session - persists across saves.

Type: uint32.

=item $packet->pit_stop_window_ideal_lap

Ideal lap to pit on for current strategy (player).

Type: uint8.

=item $packet->pit_stop_window_latest_lap

Latest lap to pit on for current strategy (player).

Type: uint8.

=item $packet->pit_stop_rejoin_position

Predicted position to rejoin at (player).

Type: uint8.

=item $packet->steering_assist

Steering assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->steering_assist_name

Return the name of the C<steering_assist> value.

=item $packet->braking_assist

Braking assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, low

=item * C<2>, medium

=item * C<3>, high

=back

=item $packet->braking_assist_name

Return the name of the C<braking_assist> value.

=item $packet->gearbox_assist

Gearbox assist.

Type: uint8.

Values:

=over

=item * C<1>, manual

=item * C<2>, manual_suggested_gear

=item * C<3>, auto

=back

=item $packet->gearbox_assist_name

Return the name of the C<gearbox_assist> value.

=item $packet->pit_assist

Pit assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->pit_assist_name

Return the name of the C<pit_assist> value.

=item $packet->pit_release_assist

Pit release assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->pit_release_assist_name

Return the name of the C<pit_release_assist> value.

=item $packet->ers_assist

ERS assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->ers_assist_name

Return the name of the C<ers_assist> value.

=item $packet->drs_assist

DRS assist.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->drs_assist_name

Return the name of the C<drs_assist> value.

=item $packet->dynamic_racing_line

Dynamic racing line.

Type: uint8.

Values:

=over

=item * C<0>, off

=item * C<1>, corners_only

=item * C<2>, full

=back

=item $packet->dynamic_racing_line_name

Return the name of the C<dynamic_racing_line> value.

=item $packet->dynamic_racing_line_type

Type of dynamic racing line.

Type: uint8.

Values:

=over

=item * C<0>, 2d

=item * C<1>, 3d

=back

=item $packet->dynamic_racing_line_type_name

Return the name of the C<dynamic_racing_line_type> value.

=item $packet->game_mode

Game mode.

Type: uint8.

Values:

=over

=item * C<0>, event_mode

=item * C<3>, grand_prix

=item * C<4>, grand_prix_23

=item * C<5>, time_trial

=item * C<6>, splitscreen

=item * C<7>, online_custom

=item * C<8>, online_league

=item * C<11>, career_invitational

=item * C<12>, championship_invitational

=item * C<13>, championship

=item * C<14>, online_championship

=item * C<15>, online_weekly_event

=item * C<17>, story_mode

=item * C<19>, career_22

=item * C<20>, career_22_online

=item * C<21>, career_23

=item * C<22>, career_23_online

=item * C<23>, driver_career_24

=item * C<24>, career_24_online

=item * C<25>, my_team_career_24

=item * C<26>, curated_career_24

=item * C<27>, my_team_career_25

=item * C<28>, driver_career_25

=item * C<29>, career_25_online

=item * C<30>, challenge_career_25

=item * C<75>, story_mode_apxgp

=item * C<127>, benchmark

=back

=item $packet->game_mode_name

Return the name of the C<game_mode> value.

=item $packet->rule_set

Ruleset.

Type: uint8.

Values:

=over

=item * C<0>, practice_and_qualifying

=item * C<1>, race

=item * C<2>, time_trial

=item * C<4>, time_attack

=item * C<6>, checkpoint_challenge

=item * C<8>, autocross

=item * C<9>, drift

=item * C<10>, average_speed_zone

=item * C<11>, rival_duel

=item * C<12>, elimination

=back

=item $packet->rule_set_name

Return the name of the C<rule_set> value.

=item $packet->time_of_day

Local time of day - minutes since midnight.

Unit: min.

Type: uint32.

=item $packet->session_length

Length of the session.

Type: uint8.

Values:

=over

=item * C<0>, none

=item * C<2>, very_short

=item * C<3>, short

=item * C<4>, medium

=item * C<5>, medium_long

=item * C<6>, long

=item * C<7>, full

=back

=item $packet->session_length_name

Return the name of the C<session_length> value.

=item $packet->speed_units_lead_player

Speed unit of the lead player.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, mph

=item * C<1>, kph

=back

=item $packet->speed_units_lead_player_name

Return the name of the C<speed_units_lead_player> value.

=item $packet->temperature_units_lead_player

Temperature unit of the lead player.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, celsius

=item * C<1>, fahrenheit

=back

=item $packet->temperature_units_lead_player_name

Return the name of the C<temperature_units_lead_player> value.

=item $packet->speed_units_secondary_player

Speed unit of the secondary player.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, mph

=item * C<1>, kph

=back

=item $packet->speed_units_secondary_player_name

Return the name of the C<speed_units_secondary_player> value.

=item $packet->temperature_units_secondary_player

Temperature unit of the secondary player.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, celsius

=item * C<1>, fahrenheit

=back

=item $packet->temperature_units_secondary_player_name

Return the name of the C<temperature_units_secondary_player> value.

=item $packet->num_safety_car_periods

Number of safety cars called during session.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->num_virtual_safety_car_periods

Number of virtual safety cars called during session.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->num_red_flag_periods

Number of red flags called during session.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->equal_car_performance

Equal car performance.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->equal_car_performance_name

Return the name of the C<equal_car_performance> value.

=item $packet->recovery_mode

Recovery mode.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, none

=item * C<1>, flashbacks

=item * C<2>, auto_recovery

=back

=item $packet->recovery_mode_name

Return the name of the C<recovery_mode> value.

=item $packet->flashback_limit

Flashback limit.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, low

=item * C<1>, medium

=item * C<2>, high

=item * C<3>, unlimited

=back

=item $packet->flashback_limit_name

Return the name of the C<flashback_limit> value.

=item $packet->surface_type

Surface simulation.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, simplified

=item * C<1>, realistic

=back

=item $packet->surface_type_name

Return the name of the C<surface_type> value.

=item $packet->low_fuel_mode

Low fuel mode.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, easy

=item * C<1>, hard

=back

=item $packet->low_fuel_mode_name

Return the name of the C<low_fuel_mode> value.

=item $packet->race_starts

Race starts.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, manual

=item * C<1>, assisted

=back

=item $packet->race_starts_name

Return the name of the C<race_starts> value.

=item $packet->tyre_temperature

Tyre temperature simulation.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, surface_only

=item * C<1>, surface_and_carcass

=back

=item $packet->tyre_temperature_name

Return the name of the C<tyre_temperature> value.

=item $packet->pit_lane_tyre_sim

Tyre simulation in the pit lane. Here 0 is on and 1 is off.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, on

=item * C<1>, off

=back

=item $packet->pit_lane_tyre_sim_name

Return the name of the C<pit_lane_tyre_sim> value.

=item $packet->car_damage

Car damage.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, reduced

=item * C<2>, standard

=item * C<3>, simulation

=back

=item $packet->car_damage_name

Return the name of the C<car_damage> value.

=item $packet->car_damage_rate

Car damage rate.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, reduced

=item * C<1>, standard

=item * C<2>, simulation

=back

=item $packet->car_damage_rate_name

Return the name of the C<car_damage_rate> value.

=item $packet->collisions

Collisions.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, player_to_player_off

=item * C<2>, on

=back

=item $packet->collisions_name

Return the name of the C<collisions> value.

=item $packet->collisions_off_for_first_lap_only

Collisions off for the first lap only.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, disabled

=item * C<1>, enabled

=back

=item $packet->collisions_off_for_first_lap_only_name

Return the name of the C<collisions_off_for_first_lap_only> value.

=item $packet->mp_unsafe_pit_release

Unsafe pit release in multiplayer. Here 0 is on and 1 is off.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, on

=item * C<1>, off

=back

=item $packet->mp_unsafe_pit_release_name

Return the name of the C<mp_unsafe_pit_release> value.

=item $packet->mp_off_for_griefing

Collisions off for griefing in multiplayer.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, disabled

=item * C<1>, enabled

=back

=item $packet->mp_off_for_griefing_name

Return the name of the C<mp_off_for_griefing> value.

=item $packet->corner_cutting_stringency

Corner cutting stringency.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, regular

=item * C<1>, strict

=back

=item $packet->corner_cutting_stringency_name

Return the name of the C<corner_cutting_stringency> value.

=item $packet->parc_ferme_rules

Parc ferme rules.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->parc_ferme_rules_name

Return the name of the C<parc_ferme_rules> value.

=item $packet->pit_stop_experience

Pit stop experience.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, automatic

=item * C<1>, broadcast

=item * C<2>, immersive

=back

=item $packet->pit_stop_experience_name

Return the name of the C<pit_stop_experience> value.

=item $packet->safety_car

Safety car frequency.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, reduced

=item * C<2>, standard

=item * C<3>, increased

=back

=item $packet->safety_car_name

Return the name of the C<safety_car> value.

=item $packet->safety_car_experience

Safety car experience.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, broadcast

=item * C<1>, immersive

=item * C<255>, not_applicable

=back

=item $packet->safety_car_experience_name

Return the name of the C<safety_car_experience> value.

=item $packet->formation_lap

Formation lap.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->formation_lap_name

Return the name of the C<formation_lap> value.

=item $packet->formation_lap_experience

Formation lap experience.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, broadcast

=item * C<1>, immersive

=item * C<255>, not_applicable

=back

=item $packet->formation_lap_experience_name

Return the name of the C<formation_lap_experience> value.

=item $packet->red_flags

Red flag frequency.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, reduced

=item * C<2>, standard

=item * C<3>, increased

=back

=item $packet->red_flags_name

Return the name of the C<red_flags> value.

=item $packet->affects_licence_level_solo

Whether the session affects the licence level, solo.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->affects_licence_level_solo_name

Return the name of the C<affects_licence_level_solo> value.

=item $packet->affects_licence_level_mp

Whether the session affects the licence level, multiplayer.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->affects_licence_level_mp_name

Return the name of the C<affects_licence_level_mp> value.

=item $packet->num_sessions_in_weekend

Number of sessions in C<weekend_structure>.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->weekend_structure

Sessions of the weekend, with the values of C<session_type>.

Type: uint8[12].

Available since the 2024 format, C<undef> in the other formats.

=item $packet->sector2_lap_distance_start

Distance from the start line where sector 2 starts.

Unit: m.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->sector3_lap_distance_start

Distance from the start line where sector 3 starts.

Unit: m.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->active_aero_track_status

Which active aero zones are in use.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, full

=item * C<1>, partial

=back

=item $packet->active_aero_track_status_name

Return the name of the C<active_aero_track_status> value.

=item $packet->num_active_aero_zones_full

Number of full active aero zones in use.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->active_aero_zones_full

Active aero zones with the full status. See C<active_aero_zones>.

Array of L<Games::F1::Telemetry::Packet::Session::Zone>: 8 items.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->num_active_aero_zones_partial

Number of partial active aero zones in use.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->active_aero_zones_partial

Active aero zones with the partial status. See C<active_aero_zones>.

Array of L<Games::F1::Telemetry::Packet::Session::Zone>: 8 items.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->num_drs_zones

Number of DRS zones in use.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->drs_zones

DRS zones. See C<active_drs_zones>.

Array of L<Games::F1::Telemetry::Packet::Session::Zone>: 4 items.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->start_reaction_time

Reaction time of the driver at the start, 0 with assisted starts.

Unit: s.

Type: float.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->anti_lock_brakes_assist

Anti-lock brakes.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->anti_lock_brakes_assist_name

Return the name of the C<anti_lock_brakes_assist> value.

=item $packet->traction_control_assist

Traction control.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, medium

=item * C<2>, full

=back

=item $packet->traction_control_assist_name

Return the name of the C<traction_control_assist> value.

=item $packet->dynamic_racing_line_hi_vis

High visibility dynamic racing line.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->dynamic_racing_line_hi_vis_name

Return the name of the C<dynamic_racing_line_hi_vis> value.

=item $packet->dynamic_racing_line_colour_blind

Colour blind mode of the dynamic racing line.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, protanopia

=item * C<2>, deuteranopia

=item * C<3>, tritanopia

=back

=item $packet->dynamic_racing_line_colour_blind_name

Return the name of the C<dynamic_racing_line_colour_blind> value.

=item $packet->recurring_rewind_prompt

Recurring rewind prompt.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $packet->recurring_rewind_prompt_name

Return the name of the C<recurring_rewind_prompt> value.

=item $packet->is_practice

Return C<1> if the session is a practice, C<0> otherwise.

=item $packet->is_qualifying

Return C<1> if the session is a qualifying or a sprint shootout, C<0>
otherwise.

=item $packet->is_race

Return C<1> if the session is a race, C<0> otherwise.

=item $packet->is_time_trial

Return C<1> if the session is a time trial, C<0> otherwise.

=item $packet->active_marshal_zones

Return an array reference with the marshal zones in use.

=item $packet->active_weather_forecast_samples

Return an array reference with the forecast samples in use.

=item $packet->active_drs_zones

Return an array reference with the DRS zones in use.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->active_aero_zones

Return an array reference with the active aero zones in use, full or partial
according to C<active_aero_track_status>.

Available since the 2026 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<1>.

=item $packet->type

Return the packet type, C<session>.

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
