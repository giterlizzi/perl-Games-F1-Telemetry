use strict;
use warnings;
use utf8;

use lib 't/lib';
use Test::More;

use Test::Games::F1::Telemetry qw(build);

my %expected = (
    2022 => ['Alpha Tauri', 'Alfa Romeo', 'Wilheim Kaufmann'],
    2023 => ['Alpha Tauri', 'Alfa Romeo', 'Wilheim Kaufmann'],
    2024 => ['RB',          'Sauber',     'Wilheim Kaufmann'],
    2025 => ['RB',          'Sauber',     'Lars Kaufmann'],
    2026 => ['RB',          'Sauber',     'Lars Kaufmann'],
);

for my $format (sort keys %expected) {
    my ($team6, $team9, $driver34) = @{$expected{$format}};
    my $human = $format >= 2026 ? 65535 : 255;

    my $participants = build(
        'Participants', $format,
        'cars.driver_id'   => sub { (34, 9,  10, $human, 254)[$_[0]] // 0 },
        'cars.team_id'     => sub { (6,  9,  1,  104, 253)[$_[0]] // 0 },
        'cars.nationality' => sub { (41, 54, 1,  10,  0)[$_[0]]   // 1 },
    );
    my @cars = map { $participants->car($_) } 0 .. 4;

    is_deeply [map { $_->driver_id_name } @cars],
        [$driver34, 'Max Verstappen', 'Nico Hülkenberg', 'network_human', 'unknown (254)'], "$format: drivers";
    is_deeply [map { $_->team_id_name } @cars], [$team6, $team9, 'Ferrari', 'F1 Custom Team', 'unknown (253)'],
        "$format: teams";
    is_deeply [map { $_->nationality_name } @cars], ['italian', 'new_zealander', 'american', 'british', 'unknown (0)'],
        "$format: nationalities";

    my $lobby = build(
        'LobbyInfo', $format,
        'lobby_players.team_id'     => sub { $_[0] ? 6 : $human },
        'lobby_players.nationality' => 41
    );
    is_deeply [map { $_->team_id_name } @{$lobby->lobby_players}[0, 1]], ['none', $team6], "$format: lobby teams";
    is $lobby->lobby_players->[0]->nationality_name, 'italian', "$format: lobby nationality";

    next if $format < 2024;
    my $trial = build('TimeTrial', $format, 'rival_data_set.team_id' => 9);
    is $trial->rival_data_set->team_id_name, $team9, "$format: time trial team";
}

is build('Participants', 2026, 'cars.team_id' => 477)->car(0)->team_id_name, "Ferrari '26", 'team of a given season';

done_testing;
