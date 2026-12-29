package Games::F1::Telemetry::Packet::Session::WeatherForecastSample;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

use Games::F1::Telemetry::Enums qw(%WEATHER %SESSION_TYPE_2022 %SESSION_TYPE_2024);

my %CHANGE = (0 => 'up', 1 => 'down', 2 => 'no_change');

define_fields(
    {name => 'session_type',             type => 'C', max_format => 2023, enum => \%SESSION_TYPE_2022},
    {name => 'session_type',             type => 'C', min_format => 2024, enum => \%SESSION_TYPE_2024},
    {name => 'time_offset',              type => 'C', unit       => 'min'},
    {name => 'weather',                  type => 'C', enum       => \%WEATHER},
    {name => 'track_temperature',        type => 'c', unit       => '°C'},
    {name => 'track_temperature_change', type => 'c', enum       => \%CHANGE},
    {name => 'air_temperature',          type => 'c', unit       => '°C'},
    {name => 'air_temperature_change',   type => 'c', enum       => \%CHANGE},
    {name => 'rain_percentage',          type => 'C', unit       => '%'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Session::WeatherForecastSample - Weather forecast sample

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session => sub {
        my ($packet) = @_;
        my $weather_forecast_sample = $packet->weather_forecast_samples->[0];
        say $weather_forecast_sample->session_type;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Session::WeatherForecastSample> is the weather
forecast sample used by L<Games::F1::Telemetry::Packet::Session>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Session::WeatherForecastSample> inherits all
methods from L<Games::F1::Telemetry::Struct> and implements the following new
ones.

=over

=item $weather_forecast_sample->session_type

Type of session the forecast is for.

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

=item $weather_forecast_sample->session_type_name

Return the name of the C<session_type> value.

=item $weather_forecast_sample->time_offset

Time of the forecast, in minutes from now.

Unit: min.

Type: uint8.

=item $weather_forecast_sample->weather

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

=item $weather_forecast_sample->weather_name

Return the name of the C<weather> value.

=item $weather_forecast_sample->track_temperature

Track temp. in degrees celsius.

Unit: °C.

Type: int8.

=item $weather_forecast_sample->track_temperature_change

Track temp. change.

Type: int8.

Values:

=over

=item * C<0>, up

=item * C<1>, down

=item * C<2>, no_change

=back

=item $weather_forecast_sample->track_temperature_change_name

Return the name of the C<track_temperature_change> value.

=item $weather_forecast_sample->air_temperature

Air temp. in degrees celsius.

Unit: °C.

Type: int8.

=item $weather_forecast_sample->air_temperature_change

Air temp. change.

Type: int8.

Values:

=over

=item * C<0>, up

=item * C<1>, down

=item * C<2>, no_change

=back

=item $weather_forecast_sample->air_temperature_change_name

Return the name of the C<air_temperature_change> value.

=item $weather_forecast_sample->rain_percentage

Rain percentage (0-100).

Unit: %.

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
