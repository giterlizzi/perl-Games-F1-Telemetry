package Games::F1::Telemetry::Packet::TimeTrial::DataSet;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%GEARBOX_ASSIST %TRACTION_CONTROL %OFF_ON %TEAM_2024);

define_fields(
    {name => 'car_idx',               type => 'C', min_format => 2024},
    {name => 'team_id',               type => 'C', min_format => 2024, max_format => 2025, enum => \%TEAM_2024},
    {name => 'team_id',               type => 'v', min_format => 2026, enum => \%TEAM_2024},
    {name => 'lap_time_in_ms',        type => 'V', min_format => 2024},
    {name => 'sector1_time_in_ms',    type => 'V', min_format => 2024},
    {name => 'sector2_time_in_ms',    type => 'V', min_format => 2024},
    {name => 'sector3_time_in_ms',    type => 'V', min_format => 2024},
    {name => 'traction_control',      type => 'C', min_format => 2024, max_format => 2024, enum => \%TRACTION_CONTROL},
    {name => 'traction_control',      type => 'C', min_format => 2025, enum       => \%OFF_ON},
    {name => 'gearbox_assist',        type => 'C', min_format => 2024, max_format => 2024, enum => \%GEARBOX_ASSIST},
    {name => 'gearbox_assist',        type => 'C', min_format => 2025, enum       => \%OFF_ON},
    {name => 'anti_lock_brakes',      type => 'C', min_format => 2024, enum       => \%OFF_ON},
    {name => 'equal_car_performance', type => 'C', min_format => 2024, enum       => {0 => 'realistic', 1 => 'equal'}},
    {name => 'custom_setup',          type => 'C', min_format => 2024, enum       => {0 => 'no',        1 => 'yes'}},
    {name => 'valid',                 type => 'C', min_format => 2024, enum       => {0 => 'invalid',   1 => 'valid'}}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::TimeTrial::DataSet - Data set

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(time_trial => sub {
        my ($packet) = @_;
        my $data_set = $packet->player_session_best_data_set;
        say $data_set->car_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::TimeTrial::DataSet> is the data set used by
L<Games::F1::Telemetry::Packet::TimeTrial>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::TimeTrial::DataSet> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $data_set->car_idx

Index of the car this data relates to.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

=item $data_set->team_id

Team id.

Type: uint8 from the 2024 to the 2025 format, uint16 since the 2026 format.

Available since the 2024 format, C<undef> in the other formats.

Values from the 2024 to the 2025 format:

=over

=item * C<0>, Mercedes

=item * C<1>, Ferrari

=item * C<2>, Red Bull Racing

=item * C<3>, Williams

=item * C<4>, Aston Martin

=item * C<5>, Alpine

=item * C<6>, RB

=item * C<7>, Haas

=item * C<8>, McLaren

=item * C<9>, Sauber

=item * C<41>, F1 Generic

=item * C<85>, Mercedes 2020

=item * C<86>, Ferrari 2020

=item * C<87>, Red Bull 2020

=item * C<88>, Williams 2020

=item * C<89>, Racing Point 2020

=item * C<90>, Renault 2020

=item * C<91>, Alpha Tauri 2020

=item * C<92>, Haas 2020

=item * C<93>, McLaren 2020

=item * C<94>, Alfa Romeo 2020

=item * C<95>, Aston Martin DB11 V12

=item * C<96>, Aston Martin Vantage F1 Edition

=item * C<97>, Aston Martin Vantage Safety Car

=item * C<98>, Ferrari F8 Tributo

=item * C<99>, Ferrari Roma

=item * C<100>, McLaren 720S

=item * C<101>, McLaren Artura

=item * C<102>, Mercedes AMG GT Black Series Safety Car

=item * C<103>, Mercedes AMG GTR Pro

=item * C<104>, F1 Custom Team

=item * C<106>, Prema '21

=item * C<107>, Uni-Virtuosi '21

=item * C<108>, Carlin '21

=item * C<109>, Hitech '21

=item * C<110>, Art GP '21

=item * C<111>, MP Motorsport '21

=item * C<112>, Charouz '21

=item * C<113>, Dams '21

=item * C<114>, Campos '21

=item * C<115>, BWT '21

=item * C<116>, Trident '21

=item * C<117>, Mercedes AMG GT Black Series

=item * C<118>, Mercedes '22

=item * C<119>, Ferrari '22

=item * C<120>, Red Bull Racing '22

=item * C<121>, Williams '22

=item * C<122>, Aston Martin '22

=item * C<123>, Alpine '22

=item * C<124>, Alpha Tauri '22

=item * C<125>, Haas '22

=item * C<126>, McLaren '22

=item * C<127>, Alfa Romeo '22

=item * C<128>, Konnersport '22

=item * C<129>, Konnersport

=item * C<130>, Prema '22

=item * C<131>, Virtuosi '22

=item * C<132>, Carlin '22

=item * C<133>, MP Motorsport '22

=item * C<134>, Charouz '22

=item * C<135>, Dams '22

=item * C<136>, Campos '22

=item * C<137>, Van Amersfoort Racing '22

=item * C<138>, Trident '22

=item * C<139>, Hitech '22

=item * C<140>, Art GP '22

=item * C<142>, APXGP '24

=item * C<143>, Art GP '23

=item * C<144>, Campos '23

=item * C<145>, Carlin '23

=item * C<146>, PHM '23

=item * C<147>, Dams '23

=item * C<148>, Hitech '23

=item * C<149>, MP Motorsport '23

=item * C<150>, Prema '23

=item * C<151>, Trident '23

=item * C<152>, Van Amersfoort Racing '23

=item * C<153>, Virtuosi '23

=item * C<154>, APXGP '25

=item * C<155>, Konnersport '24

=item * C<158>, Art GP '24

=item * C<159>, Campos '24

=item * C<160>, Rodin Motorsport '24

=item * C<161>, AIX Racing '24

=item * C<162>, DAMS '24

=item * C<163>, Hitech '24

=item * C<164>, MP Motorsport '24

=item * C<165>, Prema '24

=item * C<166>, Trident '24

=item * C<167>, Van Amersfoort Racing '24

=item * C<168>, Invicta '24

=item * C<185>, Mercedes '24

=item * C<186>, Ferrari '24

=item * C<187>, Red Bull Racing '24

=item * C<188>, Williams '24

=item * C<189>, Aston Martin '24

=item * C<190>, Alpine '24

=item * C<191>, RB '24

=item * C<192>, Haas '24

=item * C<193>, McLaren '24

=item * C<194>, Sauber '24

=item * C<255>, none

=item * C<465>, Art GP '25

=item * C<466>, Campos '25

=item * C<467>, Rodin Motorsport '25

=item * C<468>, AIX Racing '25

=item * C<469>, DAMS '25

=item * C<470>, Hitech '25

=item * C<471>, MP Motorsport '25

=item * C<472>, Prema '25

=item * C<473>, Trident '25

=item * C<474>, Van Amersfoort Racing '25

=item * C<475>, Invicta '25

=item * C<476>, Mercedes '26

=item * C<477>, Ferrari '26

=item * C<478>, Red Bull Racing '26

=item * C<479>, Williams '26

=item * C<480>, Aston Martin '26

=item * C<481>, Alpine '26

=item * C<482>, RB '26

=item * C<483>, Haas '26

=item * C<484>, McLaren '26

=item * C<485>, Audi '26

=item * C<486>, Cadillac '26

=item * C<489>, Art GP '26

=item * C<490>, Campos '26

=item * C<491>, Rodin Motorsport '26

=item * C<492>, AIX Racing '26

=item * C<493>, DAMS '26

=item * C<494>, Hitech '26

=item * C<495>, MP Motorsport '26

=item * C<496>, Prema '26

=item * C<497>, Trident '26

=item * C<498>, Van Amersfoort Racing '26

=item * C<499>, Invicta '26

=item * C<65535>, none

=back

Values since the 2026 format:

=over

=item * C<0>, Mercedes

=item * C<1>, Ferrari

=item * C<2>, Red Bull Racing

=item * C<3>, Williams

=item * C<4>, Aston Martin

=item * C<5>, Alpine

=item * C<6>, RB

=item * C<7>, Haas

=item * C<8>, McLaren

=item * C<9>, Sauber

=item * C<41>, F1 Generic

=item * C<85>, Mercedes 2020

=item * C<86>, Ferrari 2020

=item * C<87>, Red Bull 2020

=item * C<88>, Williams 2020

=item * C<89>, Racing Point 2020

=item * C<90>, Renault 2020

=item * C<91>, Alpha Tauri 2020

=item * C<92>, Haas 2020

=item * C<93>, McLaren 2020

=item * C<94>, Alfa Romeo 2020

=item * C<95>, Aston Martin DB11 V12

=item * C<96>, Aston Martin Vantage F1 Edition

=item * C<97>, Aston Martin Vantage Safety Car

=item * C<98>, Ferrari F8 Tributo

=item * C<99>, Ferrari Roma

=item * C<100>, McLaren 720S

=item * C<101>, McLaren Artura

=item * C<102>, Mercedes AMG GT Black Series Safety Car

=item * C<103>, Mercedes AMG GTR Pro

=item * C<104>, F1 Custom Team

=item * C<106>, Prema '21

=item * C<107>, Uni-Virtuosi '21

=item * C<108>, Carlin '21

=item * C<109>, Hitech '21

=item * C<110>, Art GP '21

=item * C<111>, MP Motorsport '21

=item * C<112>, Charouz '21

=item * C<113>, Dams '21

=item * C<114>, Campos '21

=item * C<115>, BWT '21

=item * C<116>, Trident '21

=item * C<117>, Mercedes AMG GT Black Series

=item * C<118>, Mercedes '22

=item * C<119>, Ferrari '22

=item * C<120>, Red Bull Racing '22

=item * C<121>, Williams '22

=item * C<122>, Aston Martin '22

=item * C<123>, Alpine '22

=item * C<124>, Alpha Tauri '22

=item * C<125>, Haas '22

=item * C<126>, McLaren '22

=item * C<127>, Alfa Romeo '22

=item * C<128>, Konnersport '22

=item * C<129>, Konnersport

=item * C<130>, Prema '22

=item * C<131>, Virtuosi '22

=item * C<132>, Carlin '22

=item * C<133>, MP Motorsport '22

=item * C<134>, Charouz '22

=item * C<135>, Dams '22

=item * C<136>, Campos '22

=item * C<137>, Van Amersfoort Racing '22

=item * C<138>, Trident '22

=item * C<139>, Hitech '22

=item * C<140>, Art GP '22

=item * C<142>, APXGP '24

=item * C<143>, Art GP '23

=item * C<144>, Campos '23

=item * C<145>, Carlin '23

=item * C<146>, PHM '23

=item * C<147>, Dams '23

=item * C<148>, Hitech '23

=item * C<149>, MP Motorsport '23

=item * C<150>, Prema '23

=item * C<151>, Trident '23

=item * C<152>, Van Amersfoort Racing '23

=item * C<153>, Virtuosi '23

=item * C<154>, APXGP '25

=item * C<155>, Konnersport '24

=item * C<158>, Art GP '24

=item * C<159>, Campos '24

=item * C<160>, Rodin Motorsport '24

=item * C<161>, AIX Racing '24

=item * C<162>, DAMS '24

=item * C<163>, Hitech '24

=item * C<164>, MP Motorsport '24

=item * C<165>, Prema '24

=item * C<166>, Trident '24

=item * C<167>, Van Amersfoort Racing '24

=item * C<168>, Invicta '24

=item * C<185>, Mercedes '24

=item * C<186>, Ferrari '24

=item * C<187>, Red Bull Racing '24

=item * C<188>, Williams '24

=item * C<189>, Aston Martin '24

=item * C<190>, Alpine '24

=item * C<191>, RB '24

=item * C<192>, Haas '24

=item * C<193>, McLaren '24

=item * C<194>, Sauber '24

=item * C<255>, none

=item * C<465>, Art GP '25

=item * C<466>, Campos '25

=item * C<467>, Rodin Motorsport '25

=item * C<468>, AIX Racing '25

=item * C<469>, DAMS '25

=item * C<470>, Hitech '25

=item * C<471>, MP Motorsport '25

=item * C<472>, Prema '25

=item * C<473>, Trident '25

=item * C<474>, Van Amersfoort Racing '25

=item * C<475>, Invicta '25

=item * C<476>, Mercedes '26

=item * C<477>, Ferrari '26

=item * C<478>, Red Bull Racing '26

=item * C<479>, Williams '26

=item * C<480>, Aston Martin '26

=item * C<481>, Alpine '26

=item * C<482>, RB '26

=item * C<483>, Haas '26

=item * C<484>, McLaren '26

=item * C<485>, Audi '26

=item * C<486>, Cadillac '26

=item * C<489>, Art GP '26

=item * C<490>, Campos '26

=item * C<491>, Rodin Motorsport '26

=item * C<492>, AIX Racing '26

=item * C<493>, DAMS '26

=item * C<494>, Hitech '26

=item * C<495>, MP Motorsport '26

=item * C<496>, Prema '26

=item * C<497>, Trident '26

=item * C<498>, Van Amersfoort Racing '26

=item * C<499>, Invicta '26

=item * C<65535>, none

=back

=item $data_set->team_id_name

Return the name of the C<team_id> value.

=item $data_set->lap_time_in_ms

Lap time in milliseconds.

Type: uint32.

Available since the 2024 format, C<undef> in the other formats.

=item $data_set->sector1_time_in_ms

Sector 1 time in milliseconds.

Type: uint32.

Available since the 2024 format, C<undef> in the other formats.

=item $data_set->sector2_time_in_ms

Sector 2 time in milliseconds.

Type: uint32.

Available since the 2024 format, C<undef> in the other formats.

=item $data_set->sector3_time_in_ms

Sector 3 time in milliseconds.

Type: uint32.

Available since the 2024 format, C<undef> in the other formats.

=item $data_set->traction_control

Traction control.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values in the 2024 format:

=over

=item * C<0>, off

=item * C<1>, medium

=item * C<2>, full

=back

Values since the 2025 format:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $data_set->traction_control_name

Return the name of the C<traction_control> value.

=item $data_set->gearbox_assist

Gearbox assist.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values in the 2024 format:

=over

=item * C<1>, manual

=item * C<2>, manual_suggested_gear

=item * C<3>, auto

=back

Values since the 2025 format:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $data_set->gearbox_assist_name

Return the name of the C<gearbox_assist> value.

=item $data_set->anti_lock_brakes

Anti-lock brakes.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $data_set->anti_lock_brakes_name

Return the name of the C<anti_lock_brakes> value.

=item $data_set->equal_car_performance

Car performance.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, realistic

=item * C<1>, equal

=back

=item $data_set->equal_car_performance_name

Return the name of the C<equal_car_performance> value.

=item $data_set->custom_setup

Whether the car has a custom setup.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, no

=item * C<1>, yes

=back

=item $data_set->custom_setup_name

Return the name of the C<custom_setup> value.

=item $data_set->valid

Whether the lap is valid.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, invalid

=item * C<1>, valid

=back

=item $data_set->valid_name

Return the name of the C<valid> value.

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
