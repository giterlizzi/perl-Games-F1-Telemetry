package Games::F1::Telemetry::Packet::Participants::Car;

use strict;
use warnings;
use utf8;
use Encode ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums
    qw(%PLATFORM %TELEMETRY_SETTING %OFF_ON %TEAM_2022 %TEAM_2024 %DRIVER_2022 %DRIVER_2025 %NATIONALITY);
use Games::F1::Telemetry::Packet::Participants::LiveryColour;

my $decode_name = sub { Encode::decode('UTF-8', $_[0]) };

define_fields(
    {name => 'ai_controlled',     type => 'C'},
    {name => 'driver_id',         type => 'C', max_format => 2024, enum       => \%DRIVER_2022},
    {name => 'driver_id',         type => 'C', min_format => 2025, max_format => 2025, enum => \%DRIVER_2025},
    {name => 'driver_id',         type => 'v', min_format => 2026, enum       => \%DRIVER_2025},
    {name => 'network_id',        type => 'C', max_format => 2025},
    {name => 'network_id',        type => 'v', min_format => 2026},
    {name => 'team_id',           type => 'C', max_format => 2023, enum       => \%TEAM_2022},
    {name => 'team_id',           type => 'C', min_format => 2024, max_format => 2025, enum => \%TEAM_2024},
    {name => 'team_id',           type => 'v', min_format => 2026, enum       => \%TEAM_2024},
    {name => 'my_team',           type => 'C'},
    {name => 'race_number',       type => 'C'},
    {name => 'nationality',       type => 'C',   enum       => \%NATIONALITY},
    {name => 'name',              type => 'Z48', max_format => 2024, decode => $decode_name},
    {name => 'name',              type => 'Z32', min_format => 2025, decode => $decode_name},
    {name => 'your_telemetry',    type => 'C',   enum       => \%TELEMETRY_SETTING},
    {name => 'show_online_names', type => 'C',   min_format => 2023, enum => \%OFF_ON},
    {name => 'tech_level',        type => 'v',   min_format => 2024},
    {name => 'platform',          type => 'C',   min_format => 2023, enum => \%PLATFORM},
    {name => 'num_colours',       type => 'C',   min_format => 2025},
    {
        name       => 'livery_colours',
        struct     => 'Games::F1::Telemetry::Packet::Participants::LiveryColour',
        count      => 4,
        min_format => 2025
    }
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Participants::Car - Participants of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(participants => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->ai_controlled;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Participants::Car> is the participants of a
single car in L<Games::F1::Telemetry::Packet::Participants>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Participants::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->ai_controlled

Whether the vehicle is AI (1) or Human (0) controlled.

Type: uint8.

=item $car->driver_id

Driver, 255 for a human in a network game (65535 since the 2026 format).

Type: uint8 until the 2024 format, uint8 in the 2025 format, uint16 since the
2026 format.

Values until the 2024 format:

=over

=item * C<0>, Carlos Sainz

=item * C<1>, Daniil Kvyat

=item * C<2>, Daniel Ricciardo

=item * C<3>, Fernando Alonso

=item * C<4>, Felipe Massa

=item * C<6>, Kimi Räikkönen

=item * C<7>, Lewis Hamilton

=item * C<9>, Max Verstappen

=item * C<10>, Nico Hülkenberg

=item * C<11>, Kevin Magnussen

=item * C<12>, Romain Grosjean

=item * C<13>, Sebastian Vettel

=item * C<14>, Sergio Pérez

=item * C<15>, Valtteri Bottas

=item * C<17>, Esteban Ocon

=item * C<19>, Lance Stroll

=item * C<20>, Arron Barnes

=item * C<21>, Martin Giles

=item * C<22>, Alex Murray

=item * C<23>, Lucas Roth

=item * C<24>, Igor Correia

=item * C<25>, Sophie Levasseur

=item * C<26>, Jonas Schiffer

=item * C<27>, Alain Forest

=item * C<28>, Jay Letourneau

=item * C<29>, Esto Saari

=item * C<30>, Yasar Atiyeh

=item * C<31>, Callisto Calabresi

=item * C<32>, Naota Izumi

=item * C<33>, Howard Clarke

=item * C<34>, Wilheim Kaufmann

=item * C<35>, Marie Laursen

=item * C<36>, Flavio Nieves

=item * C<37>, Peter Belousov

=item * C<38>, Klimek Michalski

=item * C<39>, Santiago Moreno

=item * C<40>, Benjamin Coppens

=item * C<41>, Noah Visser

=item * C<42>, Gert Waldmuller

=item * C<43>, Julian Quesada

=item * C<44>, Daniel Jones

=item * C<45>, Artem Markelov

=item * C<46>, Tadasuke Makino

=item * C<47>, Sean Gelael

=item * C<48>, Nyck De Vries

=item * C<49>, Jack Aitken

=item * C<50>, George Russell

=item * C<51>, Maximilian Günther

=item * C<52>, Nirei Fukuzumi

=item * C<53>, Luca Ghiotto

=item * C<54>, Lando Norris

=item * C<55>, Sérgio Sette Câmara

=item * C<56>, Louis Delétraz

=item * C<57>, Antonio Fuoco

=item * C<58>, Charles Leclerc

=item * C<59>, Pierre Gasly

=item * C<62>, Alexander Albon

=item * C<63>, Nicholas Latifi

=item * C<64>, Dorian Boccolacci

=item * C<65>, Niko Kari

=item * C<66>, Roberto Merhi

=item * C<67>, Arjun Maini

=item * C<68>, Alessio Lorandi

=item * C<69>, Ruben Meijer

=item * C<70>, Rashid Nair

=item * C<71>, Jack Tremblay

=item * C<72>, Devon Butler

=item * C<73>, Lukas Weber

=item * C<74>, Antonio Giovinazzi

=item * C<75>, Robert Kubica

=item * C<76>, Alain Prost

=item * C<77>, Ayrton Senna

=item * C<78>, Nobuharu Matsushita

=item * C<79>, Nikita Mazepin

=item * C<80>, Guanyu Zhou

=item * C<81>, Mick Schumacher

=item * C<82>, Callum Ilott

=item * C<83>, Juan Manuel Correa

=item * C<84>, Jordan King

=item * C<85>, Mahaveer Raghunathan

=item * C<86>, Tatiana Calderon

=item * C<87>, Anthoine Hubert

=item * C<88>, Giuliano Alesi

=item * C<89>, Ralph Boschung

=item * C<90>, Michael Schumacher

=item * C<91>, Dan Ticktum

=item * C<92>, Marcus Armstrong

=item * C<93>, Christian Lundgaard

=item * C<94>, Yuki Tsunoda

=item * C<95>, Jehan Daruvala

=item * C<96>, Guilherme Samaia

=item * C<97>, Pedro Piquet

=item * C<98>, Felipe Drugovich

=item * C<99>, Robert Shwartzman

=item * C<100>, Roy Nissany

=item * C<101>, Marino Sato

=item * C<102>, Aidan Jackson

=item * C<103>, Casper Akkerman

=item * C<109>, Jenson Button

=item * C<110>, David Coulthard

=item * C<111>, Nico Rosberg

=item * C<112>, Oscar Piastri

=item * C<113>, Liam Lawson

=item * C<114>, Juri Vips

=item * C<115>, Theo Pourchaire

=item * C<116>, Richard Verschoor

=item * C<117>, Lirim Zendeli

=item * C<118>, David Beckmann

=item * C<121>, Alessio Deledda

=item * C<122>, Bent Viscaal

=item * C<123>, Enzo Fittipaldi

=item * C<125>, Mark Webber

=item * C<126>, Jacques Villeneuve

=item * C<127>, Callie Mayer

=item * C<128>, Noah Bell

=item * C<129>, Jake Hughes

=item * C<130>, Frederik Vesti

=item * C<131>, Olli Caldwell

=item * C<132>, Logan Sargeant

=item * C<133>, Cem Bolukbasi

=item * C<134>, Ayumu Iwasa

=item * C<135>, Clement Novalak

=item * C<136>, Jack Doohan

=item * C<137>, Amaury Cordeel

=item * C<138>, Dennis Hauger

=item * C<139>, Calan Williams

=item * C<140>, Jamie Chadwick

=item * C<141>, Kamui Kobayashi

=item * C<142>, Pastor Maldonado

=item * C<143>, Mika Hakkinen

=item * C<144>, Nigel Mansell

=item * C<145>, Zane Maloney

=item * C<146>, Victor Martins

=item * C<147>, Oliver Bearman

=item * C<148>, Jak Crawford

=item * C<149>, Isack Hadjar

=item * C<150>, Arthur Leclerc

=item * C<151>, Brad Benavides

=item * C<152>, Roman Stanek

=item * C<153>, Kush Maini

=item * C<154>, James Hunt

=item * C<155>, Juan Pablo Montoya

=item * C<156>, Brendon Leigh

=item * C<157>, David Tonizza

=item * C<158>, Jarno Opmeer

=item * C<159>, Lucas Blakeley

=item * C<160>, Paul Aron

=item * C<161>, Gabriel Bortoleto

=item * C<162>, Franco Colapinto

=item * C<163>, Taylor Barnard

=item * C<164>, Joshua Dürksen

=item * C<165>, Andrea-Kimi Antonelli

=item * C<166>, Ritomo Miyata

=item * C<167>, Rafael Villagómez

=item * C<168>, Zak O'Sullivan

=item * C<169>, Pepe Marti

=item * C<170>, Sonny Hayes

=item * C<171>, Joshua Pearce

=item * C<172>, Callum Voisin

=item * C<173>, Matias Zagazeta

=item * C<174>, Nikola Tsolov

=item * C<175>, Tim Tramnitz

=item * C<185>, Luca Cortez

=item * C<186>, Luke Browning

=item * C<187>, Cian Shields

=item * C<188>, Arvid Lindblad

=item * C<189>, Dino Beganovic

=item * C<190>, Leonardo Fornaroli

=item * C<191>, Oliver Goethe

=item * C<192>, Gabriele Minì

=item * C<193>, Sebastián Montoya

=item * C<194>, Alexander Dunne

=item * C<195>, Max Esterson

=item * C<196>, Sami Meguetounif

=item * C<197>, John Bennett

=item * C<198>, Emerson Fittipaldi

=item * C<199>, Tasanopol Inthraphuvasak

=item * C<200>, Noel León

=item * C<201>, Roman Bilinski

=item * C<202>, Colton Herta

=item * C<203>, Rafael Câmara

=item * C<204>, Mari Boya

=item * C<205>, Martinius Stenshorne

=item * C<206>, Laurens van Hoepen

=item * C<207>, Nico Varrone

=item * C<255>, network_human

=item * C<65535>, network_human

=back

Values in the 2025 format:

=over

=item * C<0>, Carlos Sainz

=item * C<1>, Daniil Kvyat

=item * C<2>, Daniel Ricciardo

=item * C<3>, Fernando Alonso

=item * C<4>, Felipe Massa

=item * C<6>, Kimi Räikkönen

=item * C<7>, Lewis Hamilton

=item * C<9>, Max Verstappen

=item * C<10>, Nico Hülkenberg

=item * C<11>, Kevin Magnussen

=item * C<12>, Romain Grosjean

=item * C<13>, Sebastian Vettel

=item * C<14>, Sergio Pérez

=item * C<15>, Valtteri Bottas

=item * C<17>, Esteban Ocon

=item * C<19>, Lance Stroll

=item * C<20>, Arron Barnes

=item * C<21>, Martin Giles

=item * C<22>, Alex Murray

=item * C<23>, Lucas Roth

=item * C<24>, Igor Correia

=item * C<25>, Sophie Levasseur

=item * C<26>, Jonas Schiffer

=item * C<27>, Alain Forest

=item * C<28>, Jay Letourneau

=item * C<29>, Esto Saari

=item * C<30>, Yasar Atiyeh

=item * C<31>, Callisto Calabresi

=item * C<32>, Naota Izumi

=item * C<33>, Howard Clarke

=item * C<34>, Lars Kaufmann

=item * C<35>, Marie Laursen

=item * C<36>, Flavio Nieves

=item * C<37>, Peter Belousov

=item * C<38>, Klimek Michalski

=item * C<39>, Santiago Moreno

=item * C<40>, Benjamin Coppens

=item * C<41>, Noah Visser

=item * C<42>, Gert Waldmuller

=item * C<43>, Julian Quesada

=item * C<44>, Daniel Jones

=item * C<45>, Artem Markelov

=item * C<46>, Tadasuke Makino

=item * C<47>, Sean Gelael

=item * C<48>, Nyck De Vries

=item * C<49>, Jack Aitken

=item * C<50>, George Russell

=item * C<51>, Maximilian Günther

=item * C<52>, Nirei Fukuzumi

=item * C<53>, Luca Ghiotto

=item * C<54>, Lando Norris

=item * C<55>, Sérgio Sette Câmara

=item * C<56>, Louis Delétraz

=item * C<57>, Antonio Fuoco

=item * C<58>, Charles Leclerc

=item * C<59>, Pierre Gasly

=item * C<62>, Alexander Albon

=item * C<63>, Nicholas Latifi

=item * C<64>, Dorian Boccolacci

=item * C<65>, Niko Kari

=item * C<66>, Roberto Merhi

=item * C<67>, Arjun Maini

=item * C<68>, Alessio Lorandi

=item * C<69>, Ruben Meijer

=item * C<70>, Rashid Nair

=item * C<71>, Jack Tremblay

=item * C<72>, Devon Butler

=item * C<73>, Lukas Weber

=item * C<74>, Antonio Giovinazzi

=item * C<75>, Robert Kubica

=item * C<76>, Alain Prost

=item * C<77>, Ayrton Senna

=item * C<78>, Nobuharu Matsushita

=item * C<79>, Nikita Mazepin

=item * C<80>, Guanyu Zhou

=item * C<81>, Mick Schumacher

=item * C<82>, Callum Ilott

=item * C<83>, Juan Manuel Correa

=item * C<84>, Jordan King

=item * C<85>, Mahaveer Raghunathan

=item * C<86>, Tatiana Calderon

=item * C<87>, Anthoine Hubert

=item * C<88>, Giuliano Alesi

=item * C<89>, Ralph Boschung

=item * C<90>, Michael Schumacher

=item * C<91>, Dan Ticktum

=item * C<92>, Marcus Armstrong

=item * C<93>, Christian Lundgaard

=item * C<94>, Yuki Tsunoda

=item * C<95>, Jehan Daruvala

=item * C<96>, Guilherme Samaia

=item * C<97>, Pedro Piquet

=item * C<98>, Felipe Drugovich

=item * C<99>, Robert Shwartzman

=item * C<100>, Roy Nissany

=item * C<101>, Marino Sato

=item * C<102>, Aidan Jackson

=item * C<103>, Casper Akkerman

=item * C<109>, Jenson Button

=item * C<110>, David Coulthard

=item * C<111>, Nico Rosberg

=item * C<112>, Oscar Piastri

=item * C<113>, Liam Lawson

=item * C<114>, Juri Vips

=item * C<115>, Theo Pourchaire

=item * C<116>, Richard Verschoor

=item * C<117>, Lirim Zendeli

=item * C<118>, David Beckmann

=item * C<121>, Alessio Deledda

=item * C<122>, Bent Viscaal

=item * C<123>, Enzo Fittipaldi

=item * C<125>, Mark Webber

=item * C<126>, Jacques Villeneuve

=item * C<127>, Callie Mayer

=item * C<128>, Noah Bell

=item * C<129>, Jake Hughes

=item * C<130>, Frederik Vesti

=item * C<131>, Olli Caldwell

=item * C<132>, Logan Sargeant

=item * C<133>, Cem Bolukbasi

=item * C<134>, Ayumu Iwasa

=item * C<135>, Clement Novalak

=item * C<136>, Jack Doohan

=item * C<137>, Amaury Cordeel

=item * C<138>, Dennis Hauger

=item * C<139>, Calan Williams

=item * C<140>, Jamie Chadwick

=item * C<141>, Kamui Kobayashi

=item * C<142>, Pastor Maldonado

=item * C<143>, Mika Hakkinen

=item * C<144>, Nigel Mansell

=item * C<145>, Zane Maloney

=item * C<146>, Victor Martins

=item * C<147>, Oliver Bearman

=item * C<148>, Jak Crawford

=item * C<149>, Isack Hadjar

=item * C<150>, Arthur Leclerc

=item * C<151>, Brad Benavides

=item * C<152>, Roman Stanek

=item * C<153>, Kush Maini

=item * C<154>, James Hunt

=item * C<155>, Juan Pablo Montoya

=item * C<156>, Brendon Leigh

=item * C<157>, David Tonizza

=item * C<158>, Jarno Opmeer

=item * C<159>, Lucas Blakeley

=item * C<160>, Paul Aron

=item * C<161>, Gabriel Bortoleto

=item * C<162>, Franco Colapinto

=item * C<163>, Taylor Barnard

=item * C<164>, Joshua Dürksen

=item * C<165>, Andrea-Kimi Antonelli

=item * C<166>, Ritomo Miyata

=item * C<167>, Rafael Villagómez

=item * C<168>, Zak O'Sullivan

=item * C<169>, Pepe Marti

=item * C<170>, Sonny Hayes

=item * C<171>, Joshua Pearce

=item * C<172>, Callum Voisin

=item * C<173>, Matias Zagazeta

=item * C<174>, Nikola Tsolov

=item * C<175>, Tim Tramnitz

=item * C<185>, Luca Cortez

=item * C<186>, Luke Browning

=item * C<187>, Cian Shields

=item * C<188>, Arvid Lindblad

=item * C<189>, Dino Beganovic

=item * C<190>, Leonardo Fornaroli

=item * C<191>, Oliver Goethe

=item * C<192>, Gabriele Minì

=item * C<193>, Sebastián Montoya

=item * C<194>, Alexander Dunne

=item * C<195>, Max Esterson

=item * C<196>, Sami Meguetounif

=item * C<197>, John Bennett

=item * C<198>, Emerson Fittipaldi

=item * C<199>, Tasanopol Inthraphuvasak

=item * C<200>, Noel León

=item * C<201>, Roman Bilinski

=item * C<202>, Colton Herta

=item * C<203>, Rafael Câmara

=item * C<204>, Mari Boya

=item * C<205>, Martinius Stenshorne

=item * C<206>, Laurens van Hoepen

=item * C<207>, Nico Varrone

=item * C<255>, network_human

=item * C<65535>, network_human

=back

Values since the 2026 format:

=over

=item * C<0>, Carlos Sainz

=item * C<1>, Daniil Kvyat

=item * C<2>, Daniel Ricciardo

=item * C<3>, Fernando Alonso

=item * C<4>, Felipe Massa

=item * C<6>, Kimi Räikkönen

=item * C<7>, Lewis Hamilton

=item * C<9>, Max Verstappen

=item * C<10>, Nico Hülkenberg

=item * C<11>, Kevin Magnussen

=item * C<12>, Romain Grosjean

=item * C<13>, Sebastian Vettel

=item * C<14>, Sergio Pérez

=item * C<15>, Valtteri Bottas

=item * C<17>, Esteban Ocon

=item * C<19>, Lance Stroll

=item * C<20>, Arron Barnes

=item * C<21>, Martin Giles

=item * C<22>, Alex Murray

=item * C<23>, Lucas Roth

=item * C<24>, Igor Correia

=item * C<25>, Sophie Levasseur

=item * C<26>, Jonas Schiffer

=item * C<27>, Alain Forest

=item * C<28>, Jay Letourneau

=item * C<29>, Esto Saari

=item * C<30>, Yasar Atiyeh

=item * C<31>, Callisto Calabresi

=item * C<32>, Naota Izumi

=item * C<33>, Howard Clarke

=item * C<34>, Lars Kaufmann

=item * C<35>, Marie Laursen

=item * C<36>, Flavio Nieves

=item * C<37>, Peter Belousov

=item * C<38>, Klimek Michalski

=item * C<39>, Santiago Moreno

=item * C<40>, Benjamin Coppens

=item * C<41>, Noah Visser

=item * C<42>, Gert Waldmuller

=item * C<43>, Julian Quesada

=item * C<44>, Daniel Jones

=item * C<45>, Artem Markelov

=item * C<46>, Tadasuke Makino

=item * C<47>, Sean Gelael

=item * C<48>, Nyck De Vries

=item * C<49>, Jack Aitken

=item * C<50>, George Russell

=item * C<51>, Maximilian Günther

=item * C<52>, Nirei Fukuzumi

=item * C<53>, Luca Ghiotto

=item * C<54>, Lando Norris

=item * C<55>, Sérgio Sette Câmara

=item * C<56>, Louis Delétraz

=item * C<57>, Antonio Fuoco

=item * C<58>, Charles Leclerc

=item * C<59>, Pierre Gasly

=item * C<62>, Alexander Albon

=item * C<63>, Nicholas Latifi

=item * C<64>, Dorian Boccolacci

=item * C<65>, Niko Kari

=item * C<66>, Roberto Merhi

=item * C<67>, Arjun Maini

=item * C<68>, Alessio Lorandi

=item * C<69>, Ruben Meijer

=item * C<70>, Rashid Nair

=item * C<71>, Jack Tremblay

=item * C<72>, Devon Butler

=item * C<73>, Lukas Weber

=item * C<74>, Antonio Giovinazzi

=item * C<75>, Robert Kubica

=item * C<76>, Alain Prost

=item * C<77>, Ayrton Senna

=item * C<78>, Nobuharu Matsushita

=item * C<79>, Nikita Mazepin

=item * C<80>, Guanyu Zhou

=item * C<81>, Mick Schumacher

=item * C<82>, Callum Ilott

=item * C<83>, Juan Manuel Correa

=item * C<84>, Jordan King

=item * C<85>, Mahaveer Raghunathan

=item * C<86>, Tatiana Calderon

=item * C<87>, Anthoine Hubert

=item * C<88>, Giuliano Alesi

=item * C<89>, Ralph Boschung

=item * C<90>, Michael Schumacher

=item * C<91>, Dan Ticktum

=item * C<92>, Marcus Armstrong

=item * C<93>, Christian Lundgaard

=item * C<94>, Yuki Tsunoda

=item * C<95>, Jehan Daruvala

=item * C<96>, Guilherme Samaia

=item * C<97>, Pedro Piquet

=item * C<98>, Felipe Drugovich

=item * C<99>, Robert Shwartzman

=item * C<100>, Roy Nissany

=item * C<101>, Marino Sato

=item * C<102>, Aidan Jackson

=item * C<103>, Casper Akkerman

=item * C<109>, Jenson Button

=item * C<110>, David Coulthard

=item * C<111>, Nico Rosberg

=item * C<112>, Oscar Piastri

=item * C<113>, Liam Lawson

=item * C<114>, Juri Vips

=item * C<115>, Theo Pourchaire

=item * C<116>, Richard Verschoor

=item * C<117>, Lirim Zendeli

=item * C<118>, David Beckmann

=item * C<121>, Alessio Deledda

=item * C<122>, Bent Viscaal

=item * C<123>, Enzo Fittipaldi

=item * C<125>, Mark Webber

=item * C<126>, Jacques Villeneuve

=item * C<127>, Callie Mayer

=item * C<128>, Noah Bell

=item * C<129>, Jake Hughes

=item * C<130>, Frederik Vesti

=item * C<131>, Olli Caldwell

=item * C<132>, Logan Sargeant

=item * C<133>, Cem Bolukbasi

=item * C<134>, Ayumu Iwasa

=item * C<135>, Clement Novalak

=item * C<136>, Jack Doohan

=item * C<137>, Amaury Cordeel

=item * C<138>, Dennis Hauger

=item * C<139>, Calan Williams

=item * C<140>, Jamie Chadwick

=item * C<141>, Kamui Kobayashi

=item * C<142>, Pastor Maldonado

=item * C<143>, Mika Hakkinen

=item * C<144>, Nigel Mansell

=item * C<145>, Zane Maloney

=item * C<146>, Victor Martins

=item * C<147>, Oliver Bearman

=item * C<148>, Jak Crawford

=item * C<149>, Isack Hadjar

=item * C<150>, Arthur Leclerc

=item * C<151>, Brad Benavides

=item * C<152>, Roman Stanek

=item * C<153>, Kush Maini

=item * C<154>, James Hunt

=item * C<155>, Juan Pablo Montoya

=item * C<156>, Brendon Leigh

=item * C<157>, David Tonizza

=item * C<158>, Jarno Opmeer

=item * C<159>, Lucas Blakeley

=item * C<160>, Paul Aron

=item * C<161>, Gabriel Bortoleto

=item * C<162>, Franco Colapinto

=item * C<163>, Taylor Barnard

=item * C<164>, Joshua Dürksen

=item * C<165>, Andrea-Kimi Antonelli

=item * C<166>, Ritomo Miyata

=item * C<167>, Rafael Villagómez

=item * C<168>, Zak O'Sullivan

=item * C<169>, Pepe Marti

=item * C<170>, Sonny Hayes

=item * C<171>, Joshua Pearce

=item * C<172>, Callum Voisin

=item * C<173>, Matias Zagazeta

=item * C<174>, Nikola Tsolov

=item * C<175>, Tim Tramnitz

=item * C<185>, Luca Cortez

=item * C<186>, Luke Browning

=item * C<187>, Cian Shields

=item * C<188>, Arvid Lindblad

=item * C<189>, Dino Beganovic

=item * C<190>, Leonardo Fornaroli

=item * C<191>, Oliver Goethe

=item * C<192>, Gabriele Minì

=item * C<193>, Sebastián Montoya

=item * C<194>, Alexander Dunne

=item * C<195>, Max Esterson

=item * C<196>, Sami Meguetounif

=item * C<197>, John Bennett

=item * C<198>, Emerson Fittipaldi

=item * C<199>, Tasanopol Inthraphuvasak

=item * C<200>, Noel León

=item * C<201>, Roman Bilinski

=item * C<202>, Colton Herta

=item * C<203>, Rafael Câmara

=item * C<204>, Mari Boya

=item * C<205>, Martinius Stenshorne

=item * C<206>, Laurens van Hoepen

=item * C<207>, Nico Varrone

=item * C<255>, network_human

=item * C<65535>, network_human

=back

=item $car->driver_id_name

Return the name of the C<driver_id> value.

=item $car->network_id

Unique identifier of the network players.

Type: uint8 until the 2025 format, uint16 since the 2026 format.

=item $car->team_id

Team id.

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

=item $car->team_id_name

Return the name of the C<team_id> value.

=item $car->my_team

Whether the team is a My Team: 0 = no, 1 = yes.

Type: uint8.

=item $car->race_number

Race number of the car.

Type: uint8.

=item $car->nationality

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

=item $car->nationality_name

Return the name of the C<nationality> value.

=item $car->name

Name of the driver.

Type: char[48] until the 2024 format, char[32] since the 2025 format.

=item $car->your_telemetry

The player's UDP setting.

Type: uint8.

Values:

=over

=item * C<0>, restricted

=item * C<1>, public

=back

=item $car->your_telemetry_name

Return the name of the C<your_telemetry> value.

=item $car->show_online_names

The player's show online names setting.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, off

=item * C<1>, on

=back

=item $car->show_online_names_name

Return the name of the C<show_online_names> value.

=item $car->tech_level

F1 World tech level.

Type: uint16.

Available since the 2024 format, C<undef> in the other formats.

=item $car->platform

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

=item $car->platform_name

Return the name of the C<platform> value.

=item $car->num_colours

Number of colours valid for this car.

Type: uint8.

Available since the 2025 format, C<undef> in the other formats.

=item $car->livery_colours

Colours for the car.

Array of L<Games::F1::Telemetry::Packet::Participants::LiveryColour>: 4 items.

Available since the 2025 format, C<undef> in the other formats.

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
