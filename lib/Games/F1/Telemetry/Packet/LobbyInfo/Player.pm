package Games::F1::Telemetry::Packet::LobbyInfo::Player;

use strict;
use warnings;
use utf8;
use Encode ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%PLATFORM %TELEMETRY_SETTING %OFF_ON %TEAM_2022 %TEAM_2024 %NATIONALITY);

my $decode_name = sub { Encode::decode('UTF-8', $_[0]) };

define_fields(
    {name => 'ai_controlled',     type => 'C'},
    {name => 'team_id',           type => 'C',   max_format => 2023, enum       => \%TEAM_2022},
    {name => 'team_id',           type => 'C',   min_format => 2024, max_format => 2025, enum => \%TEAM_2024},
    {name => 'team_id',           type => 'v',   min_format => 2026, enum       => \%TEAM_2024},
    {name => 'nationality',       type => 'C',   enum       => \%NATIONALITY},
    {name => 'platform',          type => 'C',   min_format => 2023, enum   => \%PLATFORM},
    {name => 'name',              type => 'Z48', max_format => 2024, decode => $decode_name},
    {name => 'name',              type => 'Z32', min_format => 2025, decode => $decode_name},
    {name => 'car_number',        type => 'C'},
    {name => 'your_telemetry',    type => 'C', min_format => 2024, enum => \%TELEMETRY_SETTING},
    {name => 'show_online_names', type => 'C', min_format => 2024, enum => \%OFF_ON},
    {name => 'tech_level',        type => 'v', min_format => 2024},
    {name => 'ready_status',      type => 'C', enum       => {0 => 'not_ready', 1 => 'ready', 2 => 'spectating'}}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::LobbyInfo::Player - Player

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(lobby_info => sub {
        my ($packet) = @_;
        my $player = $packet->lobby_players->[0];
        say $player->ai_controlled;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::LobbyInfo::Player> is the player used by
L<Games::F1::Telemetry::Packet::LobbyInfo>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::LobbyInfo::Player> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $player->ai_controlled

Whether the vehicle is AI (1) or Human (0) controlled.

Type: uint8.

=item $player->team_id

Team, 255 if not selected (65535 since the 2026 format).

Type: uint8 until the 2023 format, uint8 from the 2024 to the 2025 format,
uint16 since the 2026 format.

Values until the 2023 format:

=over

=item * C<0>, Mercedes

=item * C<1>, Ferrari

=item * C<2>, Red Bull Racing

=item * C<3>, Williams

=item * C<4>, Aston Martin

=item * C<5>, Alpine

=item * C<6>, Alpha Tauri

=item * C<7>, Haas

=item * C<8>, McLaren

=item * C<9>, Alfa Romeo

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

=item $player->team_id_name

Return the name of the C<team_id> value.

=item $player->nationality

Nationality of the driver.

Type: uint8.

Values:

=over

=item * C<1>, american

=item * C<2>, argentinean

=item * C<3>, australian

=item * C<4>, austrian

=item * C<5>, azerbaijani

=item * C<6>, bahraini

=item * C<7>, belgian

=item * C<8>, bolivian

=item * C<9>, brazilian

=item * C<10>, british

=item * C<11>, bulgarian

=item * C<12>, cameroonian

=item * C<13>, canadian

=item * C<14>, chilean

=item * C<15>, chinese

=item * C<16>, colombian

=item * C<17>, costa_rican

=item * C<18>, croatian

=item * C<19>, cypriot

=item * C<20>, czech

=item * C<21>, danish

=item * C<22>, dutch

=item * C<23>, ecuadorian

=item * C<24>, english

=item * C<25>, emirian

=item * C<26>, estonian

=item * C<27>, finnish

=item * C<28>, french

=item * C<29>, german

=item * C<30>, ghanaian

=item * C<31>, greek

=item * C<32>, guatemalan

=item * C<33>, honduran

=item * C<34>, hong_konger

=item * C<35>, hungarian

=item * C<36>, icelander

=item * C<37>, indian

=item * C<38>, indonesian

=item * C<39>, irish

=item * C<40>, israeli

=item * C<41>, italian

=item * C<42>, jamaican

=item * C<43>, japanese

=item * C<44>, jordanian

=item * C<45>, kuwaiti

=item * C<46>, latvian

=item * C<47>, lebanese

=item * C<48>, lithuanian

=item * C<49>, luxembourger

=item * C<50>, malaysian

=item * C<51>, maltese

=item * C<52>, mexican

=item * C<53>, monegasque

=item * C<54>, new_zealander

=item * C<55>, nicaraguan

=item * C<56>, northern_irish

=item * C<57>, norwegian

=item * C<58>, omani

=item * C<59>, pakistani

=item * C<60>, panamanian

=item * C<61>, paraguayan

=item * C<62>, peruvian

=item * C<63>, polish

=item * C<64>, portuguese

=item * C<65>, qatari

=item * C<66>, romanian

=item * C<67>, russian

=item * C<68>, salvadoran

=item * C<69>, saudi

=item * C<70>, scottish

=item * C<71>, serbian

=item * C<72>, singaporean

=item * C<73>, slovakian

=item * C<74>, slovenian

=item * C<75>, south_korean

=item * C<76>, south_african

=item * C<77>, spanish

=item * C<78>, swedish

=item * C<79>, swiss

=item * C<80>, thai

=item * C<81>, turkish

=item * C<82>, uruguayan

=item * C<83>, ukrainian

=item * C<84>, venezuelan

=item * C<85>, barbadian

=item * C<86>, welsh

=item * C<87>, vietnamese

=item * C<88>, algerian

=item * C<89>, bosnian

=item * C<90>, filipino

=back

=item $player->nationality_name

Return the name of the C<nationality> value.

=item $player->platform

Platform of the player.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<1>, steam

=item * C<3>, playstation

=item * C<4>, xbox

=item * C<6>, origin

=item * C<255>, unknown

=back

=item $player->platform_name

Return the name of the C<platform> value.

=item $player->name

Name of the player.

Type: char[48] until the 2024 format, char[32] since the 2025 format.

=item $player->car_number

Car number of the player.

Type: uint8.

=item $player->your_telemetry

The player's UDP setting.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, restricted

=item * C<1>, public

=back

=item $player->your_telemetry_name

Return the name of the C<your_telemetry> value.

=item $player->show_online_names

The player's show online names setting.

Type: uint8.

Available since the 2024 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $player->show_online_names_name

Return the name of the C<show_online_names> value.

=item $player->tech_level

F1 World tech level.

Type: uint16.

Available since the 2024 format, C<undef> in the other formats.

=item $player->ready_status

Whether the player is ready.

Type: uint8.

Values:

=over

=item * C<0>, not_ready

=item * C<1>, ready

=item * C<2>, spectating

=back

=item $player->ready_status_name

Return the name of the C<ready_status> value.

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
