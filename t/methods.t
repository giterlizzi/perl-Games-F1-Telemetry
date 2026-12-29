use strict;
use warnings;

use lib 't/lib';
use Test::More;

use Games::F1::Telemetry::Enums qw(%BUTTON);
use Games::F1::Telemetry::Packet::Event::Buttons;
use Games::F1::Telemetry::Util   qw(format_time);
use Games::F1::Telemetry::Wheels qw(wheels);
use Test::Games::F1::Telemetry   qw(build);

for my $format (2022 .. 2026) {
    subtest "format $format" => sub {
        my $minutes = $format >= 2023 ? 60_000 : 0;

        my $car = build(
            'LapData', $format,
            'cars.sector1_time_ms_part'              => 5_123,
            'cars.sector1_time_minutes_part'         => 1,
            'cars.sector2_time_ms_part'              => 30_500,
            'cars.delta_to_car_in_front_ms_part'     => 250,
            'cars.delta_to_race_leader_ms_part'      => 2_000,
            'cars.delta_to_race_leader_minutes_part' => 1,
        )->car(0);

        is $car->sector1_time_in_ms,          $minutes + 5_123, 'sector 1';
        is $car->sector2_time_in_ms,          30_500,           'sector 2';
        is $car->delta_to_car_in_front_in_ms, $format >= 2023 ? 250 : undef, 'gap in front';
        is $car->delta_to_race_leader_in_ms, $format >= 2024 ? 62_000 : $format == 2023 ? 2_000 : undef,
            'gap to leader';

        my $laps = build(
            'LapData', $format,
            'cars.result_status' => sub { $_[0] < 8 ? $_[0] : 0 },
            'cars.driver_status' => sub { $_[0] },
            'cars.pit_status'    => sub { $_[0] < 3 ? $_[0] : 0 },
        );
        my %is;
        for my $method (qw(is_active is_finished is_retired is_in_garage is_in_pit)) {
            $is{$method} = join ' ', grep { $laps->car($_)->$method } 0 .. 7;
        }
        is_deeply \%is,
            {is_active => '2', is_finished => '3', is_retired => '4 5 6 7', is_in_garage => '0', is_in_pit => '1 2'},
            'car status';
        is_deeply [$laps->active_car_indexes],                                                [1 .. 7], 'used slots';
        is_deeply [build('Participants', $format, num_active_cars => 3)->active_car_indexes], [0 .. 2], 'participants';
        is scalar(my @all = build('Participants', $format, num_active_cars => 99)->active_car_indexes),
            $format < 2026 ? 22 : 24, 'never more cars than the packet has';

        my $result = build(
            'FinalClassification', $format,
            num_cars                    => 2,
            'cars.num_tyre_stints'      => sub { [2, 99]->[$_[0]] // 0 },
            'cars.tyre_stints_actual'   => 16,
            'cars.tyre_stints_visual'   => sub { $_[1] ? 17  : 16 },
            'cars.tyre_stints_end_laps' => sub { $_[1] ? 255 : 12 },
        );
        is_deeply [$result->active_car_indexes], [0, 1], 'classified cars';
        is join(' ', map { $_->tyre_visual_compound_name . ':' . $_->end_lap } @{$result->car(0)->tyre_stints}),
            'soft:12 medium:255', 'tyre stints';
        is scalar @{$result->car(1)->tyre_stints}, 8, 'never more stints than the packet has';
        is_deeply $result->car(2)->tyre_stints, [], 'no tyre stints';

        my $year = $format >= 2023;
        for my $case ([110.5, 1], [0, 1], [-1, 0], [unpack('f<', pack 'V', 0x7f7fffff), 0]) {
            my $raw = pack 'v' . ($year ? 'C' : '') . 'C4 Q< f< V' . ($year ? 'V' : '') . 'C2', $format,
                ($year ? $format - 2000 : ()), 1, 5, 1, 2, 0, $case->[0], 0, ($year ? 0 : ()), 0, 255;
            my $header = Games::F1::Telemetry::Header->parse($raw);
            is $header->game_version,   '1.05',     'game version';
            is $header->has_valid_time, $case->[1], "time $case->[0]";
        }

        my $history = build(
            'SessionHistory', $format,
            num_laps                                     => 4,
            num_tyre_stints                              => 2,
            best_lap_time_lap_num                        => 2,
            'lap_history_data.lap_time_in_ms'            => sub { [91_000, 90_000, 92_000, 0]->[$_[0]] // 99_000 },
            'lap_history_data.sector3_time_ms_part'      => 1_000,
            'lap_history_data.sector3_time_minutes_part' => 1,
            'lap_history_data.lap_valid_bit_flags'       => sub { [15, 15, 0b1010]->[$_[0]] // 0 },
        );

        is $history->best_lap->lap_time_in_ms,                  90_000,             'best lap';
        is $history->last_lap->lap_time_in_ms,                  92_000,             'last lap skips the current one';
        is scalar @{$history->active_lap_history_data},         4,                  'laps';
        is scalar @{$history->active_tyre_stints_history_data}, 2,                  'stints';
        is $history->best_lap->sector3_time_in_ms,              $minutes + 1_000,   'sector 3';
        is $history->best_lap->is_valid,                        1,                  'valid lap';
        is $history->last_lap->is_valid,                        0,                  'invalid lap';
        is join('', map { $history->last_lap->is_sector_valid($_) } 1 .. 3), '101', 'valid sectors';
        ok !eval { $history->last_lap->is_sector_valid(4); 1 }, 'sector 4 is refused';

        my $empty = build('SessionHistory', $format);
        is $empty->best_lap, undef, 'no best lap';
        is $empty->last_lap, undef, 'no last lap';
        is_deeply $empty->active_lap_history_data, [], 'no laps';

        my $record = build('SessionHistory', $format, num_laps => 9, best_lap_time_lap_num => 199);
        is $record->best_lap, undef, 'best lap from another session';

        my %type = $format < 2024
            ? (
            1  => 'practice',
            4  => 'practice',
            5  => 'qualifying',
            9  => 'qualifying',
            10 => 'race',
            12 => 'race',
            13 => 'time_trial'
            )
            : (
            1  => 'practice',
            4  => 'practice',
            5  => 'qualifying',
            9  => 'qualifying',
            10 => 'qualifying',
            14 => 'qualifying',
            15 => 'race',
            17 => 'race',
            18 => 'time_trial'
            );

        for my $type (0, 99, sort { $a <=> $b } keys %type) {
            my $session = build('Session', $format, session_type => $type);
            my @is      = grep { my $method = "is_$_"; $session->$method } qw(practice qualifying race time_trial);
            is "@is", $type{$type} // '', "session type $type";
        }

        my $session = build(
            'Session', $format,
            num_marshal_zones             => 3,
            num_weather_forecast_samples  => 200,
            active_aero_track_status      => 1,
            num_active_aero_zones_full    => 1,
            num_active_aero_zones_partial => 2,
            num_drs_zones                 => 4,
        );
        is scalar @{$session->active_marshal_zones}, 3, 'marshal zones';
        is scalar @{$session->active_weather_forecast_samples}, $format < 2024 ? 56 : 64,
            'never more items than the packet has';
        is_deeply [map { $_ && scalar @{$_} } $session->active_aero_zones, $session->active_drs_zones],
            $format < 2026 ? [undef, undef] : [2, 4], 'aero and DRS zones';

        is scalar @{build('LobbyInfo', $format, num_players => 5)->active_lobby_players}, 5, 'lobby players';

        if ($format >= 2023) {
            my %sets = ('tyre_set_data.wear' => sub { $_[0] });
            is build('TyreSets', $format, %sets, fitted_idx => 7)->fitted_set->wear, 7,     'fitted set';
            is build('TyreSets', $format, %sets, fitted_idx => 255)->fitted_set,     undef, 'no fitted set';
        }

        my $class   = 'Games::F1::Telemetry::Packet::Event::Buttons';
        my $buttons = $class->parse(pack('V', 0x80000001), $class->layout($format));
        is $buttons->is_pressed('cross'),  1, 'cross';
        is $buttons->is_pressed('a'),      1, 'a is cross';
        is $buttons->is_pressed('circle'), 0, 'circle';
        is_deeply $buttons->pressed, [qw(cross udp_action_12)], 'pressed buttons';
        ok !eval { $buttons->is_pressed('turbo'); 1 }, 'unknown button is refused';
    };
}

is format_time(96_115),    '1:36.115',    'lap time';
is format_time(5_007),     '0:05.007',    'less than a minute';
is format_time(59_999.6),  '1:00.000',    'rounded up';
is format_time(3_723_456), '1:02:03.456', 'more than an hour';
is format_time($_),        '',            'no time' for 0, undef;

my $wheels = wheels([10, 20, 40, 30]);
is $wheels->max,     40, 'max';
is $wheels->average, 25, 'average';
is keys %BUTTON,     32, '32 buttons';

done_testing;
