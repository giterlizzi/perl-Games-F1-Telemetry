package Games::F1::Telemetry::Enums;

use strict;
use warnings;
use utf8;

use Exporter 'import';
our @EXPORT_OK = qw(
    %WEATHER %TRACK %FORMULA %GAME_MODE %RULESET
    %ACTUAL_TYRE_COMPOUND %VISUAL_TYRE_COMPOUND
    %SESSION_TYPE_2022 %SESSION_TYPE_2024
    %RESULT_REASON %RESULT_STATUS %SAFETY_CAR_STATUS
    %OFF_ON %PLATFORM %TELEMETRY_SETTING %GEARBOX_ASSIST
    %TRACTION_CONTROL %SURFACE_TYPE %BUTTON
    %TEAM_2022 %TEAM_2024 %DRIVER_2022 %DRIVER_2025 %NATIONALITY
);

our %WEATHER = (0 => 'clear', 1 => 'light_cloud', 2 => 'overcast', 3 => 'light_rain', 4 => 'heavy_rain', 5 => 'storm');

my %SESSION_TYPE = (
    0 => 'unknown',
    1 => 'practice_1',
    2 => 'practice_2',
    3 => 'practice_3',
    4 => 'short_practice',
    5 => 'qualifying_1',
    6 => 'qualifying_2',
    7 => 'qualifying_3',
    8 => 'short_qualifying',
    9 => 'one_shot_qualifying'
);

our %SESSION_TYPE_2022 = (%SESSION_TYPE, 10 => 'race', 11 => 'race_2', 12 => 'race_3', 13 => 'time_trial');

our %SESSION_TYPE_2024 = (
    %SESSION_TYPE,
    10 => 'sprint_shootout_1',
    11 => 'sprint_shootout_2',
    12 => 'sprint_shootout_3',
    13 => 'short_sprint_shootout',
    14 => 'one_shot_sprint_shootout',
    15 => 'race',
    16 => 'race_2',
    17 => 'race_3',
    18 => 'time_trial'
);

our %TRACK = (
    -1 => 'unknown',
    0  => 'melbourne',
    1  => 'paul_ricard',
    2  => 'shanghai',
    3  => 'sakhir',
    4  => 'catalunya',
    5  => 'monaco',
    6  => 'montreal',
    7  => 'silverstone',
    8  => 'hockenheim',
    9  => 'hungaroring',
    10 => 'spa',
    11 => 'monza',
    12 => 'singapore',
    13 => 'suzuka',
    14 => 'abu_dhabi',
    15 => 'texas',
    16 => 'brazil',
    17 => 'austria',
    18 => 'sochi',
    19 => 'mexico',
    20 => 'baku',
    21 => 'sakhir_short',
    22 => 'silverstone_short',
    23 => 'texas_short',
    24 => 'suzuka_short',
    25 => 'hanoi',
    26 => 'zandvoort',
    27 => 'imola',
    28 => 'portimao',
    29 => 'jeddah',
    30 => 'miami',
    31 => 'las_vegas',
    32 => 'losail',
    39 => 'silverstone_reverse',
    40 => 'austria_reverse',
    41 => 'zandvoort_reverse',
    42 => 'madrid'
);

our %FORMULA = (
    0  => 'f1_modern',
    1  => 'f1_classic',
    2  => 'f2',
    3  => 'f1_generic',
    4  => 'beta',
    5  => 'supercars',
    6  => 'esports',
    7  => 'f2_2021',
    8  => 'f1_world',
    9  => 'f1_elimination',
    13 => 'f1_26'
);

our %GAME_MODE = (
    0   => 'event_mode',
    3   => 'grand_prix',
    4   => 'grand_prix_23',
    5   => 'time_trial',
    6   => 'splitscreen',
    7   => 'online_custom',
    8   => 'online_league',
    11  => 'career_invitational',
    12  => 'championship_invitational',
    13  => 'championship',
    14  => 'online_championship',
    15  => 'online_weekly_event',
    17  => 'story_mode',
    19  => 'career_22',
    20  => 'career_22_online',
    21  => 'career_23',
    22  => 'career_23_online',
    23  => 'driver_career_24',
    24  => 'career_24_online',
    25  => 'my_team_career_24',
    26  => 'curated_career_24',
    27  => 'my_team_career_25',
    28  => 'driver_career_25',
    29  => 'career_25_online',
    30  => 'challenge_career_25',
    75  => 'story_mode_apxgp',
    127 => 'benchmark'
);

our %RULESET = (
    0  => 'practice_and_qualifying',
    1  => 'race',
    2  => 'time_trial',
    4  => 'time_attack',
    6  => 'checkpoint_challenge',
    8  => 'autocross',
    9  => 'drift',
    10 => 'average_speed_zone',
    11 => 'rival_duel',
    12 => 'elimination'
);

our %ACTUAL_TYRE_COMPOUND = (

    # F1 Modern
    16 => 'C5',
    17 => 'C4',
    18 => 'C3',
    19 => 'C2',
    20 => 'C1',
    21 => 'C0',
    22 => 'C6',
    7  => 'inter',
    8  => 'wet',

    # F1 Classic
    9  => 'dry',
    10 => 'wet',

    # F2
    11 => 'super_soft',
    12 => 'soft',
    13 => 'medium',
    14 => 'hard',
    15 => 'wet',
);

our %VISUAL_TYRE_COMPOUND = (

    # F1 visual & F1 Classic
    16 => 'soft',
    17 => 'medium',
    18 => 'hard',
    7  => 'inter',
    8  => 'wet',

    # F2 ‘20
    15 => 'wet',
    19 => 'super_soft',
    20 => 'soft',
    21 => 'medium',
    22 => 'hard',
);

our %RESULT_STATUS = (
    0 => 'invalid',
    1 => 'inactive',
    2 => 'active',
    3 => 'finished',
    4 => 'did_not_finish',
    5 => 'disqualified',
    6 => 'not_classified',
    7 => 'retired'
);

our %RESULT_REASON = (
    0  => 'invalid',
    1  => 'retired',
    2  => 'finished',
    3  => 'terminal_damage',
    4  => 'inactive',
    5  => 'not_enough_laps_completed',
    6  => 'black_flagged',
    7  => 'red_flagged',
    8  => 'mechanical_failure',
    9  => 'session_skipped',
    10 => 'session_simulated'
);

our %SAFETY_CAR_STATUS = (0 => 'none', 1 => 'full', 2 => 'virtual', 3 => 'formation_lap');

our %OFF_ON = (0 => 'off', 1 => 'on');

our %PLATFORM = (1 => 'steam', 3 => 'playstation', 4 => 'xbox', 6 => 'origin', 255 => 'unknown');

our %TELEMETRY_SETTING = (0 => 'restricted', 1 => 'public');

our %GEARBOX_ASSIST = (1 => 'manual', 2 => 'manual_suggested_gear', 3 => 'auto');

our %TRACTION_CONTROL = (0 => 'off', 1 => 'medium', 2 => 'full');

our %SURFACE_TYPE = (
    0  => 'tarmac',
    1  => 'rumble_strip',
    2  => 'concrete',
    3  => 'rock',
    4  => 'gravel',
    5  => 'mud',
    6  => 'sand',
    7  => 'grass',
    8  => 'water',
    9  => 'cobblestone',
    10 => 'metal',
    11 => 'ridged'
);

our %BUTTON = (
    0x00000001 => 'cross',
    0x00000002 => 'triangle',
    0x00000004 => 'circle',
    0x00000008 => 'square',
    0x00000010 => 'dpad_left',
    0x00000020 => 'dpad_right',
    0x00000040 => 'dpad_up',
    0x00000080 => 'dpad_down',
    0x00000100 => 'options',
    0x00000200 => 'l1',
    0x00000400 => 'r1',
    0x00000800 => 'l2',
    0x00001000 => 'r2',
    0x00002000 => 'left_stick_click',
    0x00004000 => 'right_stick_click',
    0x00008000 => 'right_stick_left',
    0x00010000 => 'right_stick_right',
    0x00020000 => 'right_stick_up',
    0x00040000 => 'right_stick_down',
    0x00080000 => 'special',
    0x00100000 => 'udp_action_1',
    0x00200000 => 'udp_action_2',
    0x00400000 => 'udp_action_3',
    0x00800000 => 'udp_action_4',
    0x01000000 => 'udp_action_5',
    0x02000000 => 'udp_action_6',
    0x04000000 => 'udp_action_7',
    0x08000000 => 'udp_action_8',
    0x10000000 => 'udp_action_9',
    0x20000000 => 'udp_action_10',
    0x40000000 => 'udp_action_11',
    0x80000000 => 'udp_action_12'
);

my %TEAM = (
    0     => 'Mercedes',
    1     => 'Ferrari',
    2     => 'Red Bull Racing',
    3     => 'Williams',
    4     => 'Aston Martin',
    5     => 'Alpine',
    7     => 'Haas',
    8     => 'McLaren',
    41    => 'F1 Generic',
    85    => 'Mercedes 2020',
    86    => 'Ferrari 2020',
    87    => 'Red Bull 2020',
    88    => 'Williams 2020',
    89    => 'Racing Point 2020',
    90    => 'Renault 2020',
    91    => 'Alpha Tauri 2020',
    92    => 'Haas 2020',
    93    => 'McLaren 2020',
    94    => 'Alfa Romeo 2020',
    95    => 'Aston Martin DB11 V12',
    96    => 'Aston Martin Vantage F1 Edition',
    97    => 'Aston Martin Vantage Safety Car',
    98    => 'Ferrari F8 Tributo',
    99    => 'Ferrari Roma',
    100   => 'McLaren 720S',
    101   => 'McLaren Artura',
    102   => 'Mercedes AMG GT Black Series Safety Car',
    103   => 'Mercedes AMG GTR Pro',
    104   => 'F1 Custom Team',
    106   => "Prema '21",
    107   => "Uni-Virtuosi '21",
    108   => "Carlin '21",
    109   => "Hitech '21",
    110   => "Art GP '21",
    111   => "MP Motorsport '21",
    112   => "Charouz '21",
    113   => "Dams '21",
    114   => "Campos '21",
    115   => "BWT '21",
    116   => "Trident '21",
    117   => 'Mercedes AMG GT Black Series',
    118   => "Mercedes '22",
    119   => "Ferrari '22",
    120   => "Red Bull Racing '22",
    121   => "Williams '22",
    122   => "Aston Martin '22",
    123   => "Alpine '22",
    124   => "Alpha Tauri '22",
    125   => "Haas '22",
    126   => "McLaren '22",
    127   => "Alfa Romeo '22",
    128   => "Konnersport '22",
    129   => 'Konnersport',
    130   => "Prema '22",
    131   => "Virtuosi '22",
    132   => "Carlin '22",
    133   => "MP Motorsport '22",
    134   => "Charouz '22",
    135   => "Dams '22",
    136   => "Campos '22",
    137   => "Van Amersfoort Racing '22",
    138   => "Trident '22",
    139   => "Hitech '22",
    140   => "Art GP '22",
    142   => "APXGP '24",
    143   => "Art GP '23",
    144   => "Campos '23",
    145   => "Carlin '23",
    146   => "PHM '23",
    147   => "Dams '23",
    148   => "Hitech '23",
    149   => "MP Motorsport '23",
    150   => "Prema '23",
    151   => "Trident '23",
    152   => "Van Amersfoort Racing '23",
    153   => "Virtuosi '23",
    154   => "APXGP '25",
    155   => "Konnersport '24",
    158   => "Art GP '24",
    159   => "Campos '24",
    160   => "Rodin Motorsport '24",
    161   => "AIX Racing '24",
    162   => "DAMS '24",
    163   => "Hitech '24",
    164   => "MP Motorsport '24",
    165   => "Prema '24",
    166   => "Trident '24",
    167   => "Van Amersfoort Racing '24",
    168   => "Invicta '24",
    185   => "Mercedes '24",
    186   => "Ferrari '24",
    187   => "Red Bull Racing '24",
    188   => "Williams '24",
    189   => "Aston Martin '24",
    190   => "Alpine '24",
    191   => "RB '24",
    192   => "Haas '24",
    193   => "McLaren '24",
    194   => "Sauber '24",
    255   => 'none',
    465   => "Art GP '25",
    466   => "Campos '25",
    467   => "Rodin Motorsport '25",
    468   => "AIX Racing '25",
    469   => "DAMS '25",
    470   => "Hitech '25",
    471   => "MP Motorsport '25",
    472   => "Prema '25",
    473   => "Trident '25",
    474   => "Van Amersfoort Racing '25",
    475   => "Invicta '25",
    476   => "Mercedes '26",
    477   => "Ferrari '26",
    478   => "Red Bull Racing '26",
    479   => "Williams '26",
    480   => "Aston Martin '26",
    481   => "Alpine '26",
    482   => "RB '26",
    483   => "Haas '26",
    484   => "McLaren '26",
    485   => "Audi '26",
    486   => "Cadillac '26",
    489   => "Art GP '26",
    490   => "Campos '26",
    491   => "Rodin Motorsport '26",
    492   => "AIX Racing '26",
    493   => "DAMS '26",
    494   => "Hitech '26",
    495   => "MP Motorsport '26",
    496   => "Prema '26",
    497   => "Trident '26",
    498   => "Van Amersfoort Racing '26",
    499   => "Invicta '26",
    65535 => 'none'
);

our %TEAM_2022 = (%TEAM, 6 => 'Alpha Tauri', 9 => 'Alfa Romeo');
our %TEAM_2024 = (%TEAM, 6 => 'RB',          9 => 'Sauber');

my %DRIVER = (
    0     => 'Carlos Sainz',
    1     => 'Daniil Kvyat',
    2     => 'Daniel Ricciardo',
    3     => 'Fernando Alonso',
    4     => 'Felipe Massa',
    6     => 'Kimi Räikkönen',
    7     => 'Lewis Hamilton',
    9     => 'Max Verstappen',
    10    => 'Nico Hülkenberg',
    11    => 'Kevin Magnussen',
    12    => 'Romain Grosjean',
    13    => 'Sebastian Vettel',
    14    => 'Sergio Pérez',
    15    => 'Valtteri Bottas',
    17    => 'Esteban Ocon',
    19    => 'Lance Stroll',
    20    => 'Arron Barnes',
    21    => 'Martin Giles',
    22    => 'Alex Murray',
    23    => 'Lucas Roth',
    24    => 'Igor Correia',
    25    => 'Sophie Levasseur',
    26    => 'Jonas Schiffer',
    27    => 'Alain Forest',
    28    => 'Jay Letourneau',
    29    => 'Esto Saari',
    30    => 'Yasar Atiyeh',
    31    => 'Callisto Calabresi',
    32    => 'Naota Izumi',
    33    => 'Howard Clarke',
    35    => 'Marie Laursen',
    36    => 'Flavio Nieves',
    37    => 'Peter Belousov',
    38    => 'Klimek Michalski',
    39    => 'Santiago Moreno',
    40    => 'Benjamin Coppens',
    41    => 'Noah Visser',
    42    => 'Gert Waldmuller',
    43    => 'Julian Quesada',
    44    => 'Daniel Jones',
    45    => 'Artem Markelov',
    46    => 'Tadasuke Makino',
    47    => 'Sean Gelael',
    48    => 'Nyck De Vries',
    49    => 'Jack Aitken',
    50    => 'George Russell',
    51    => 'Maximilian Günther',
    52    => 'Nirei Fukuzumi',
    53    => 'Luca Ghiotto',
    54    => 'Lando Norris',
    55    => 'Sérgio Sette Câmara',
    56    => 'Louis Delétraz',
    57    => 'Antonio Fuoco',
    58    => 'Charles Leclerc',
    59    => 'Pierre Gasly',
    62    => 'Alexander Albon',
    63    => 'Nicholas Latifi',
    64    => 'Dorian Boccolacci',
    65    => 'Niko Kari',
    66    => 'Roberto Merhi',
    67    => 'Arjun Maini',
    68    => 'Alessio Lorandi',
    69    => 'Ruben Meijer',
    70    => 'Rashid Nair',
    71    => 'Jack Tremblay',
    72    => 'Devon Butler',
    73    => 'Lukas Weber',
    74    => 'Antonio Giovinazzi',
    75    => 'Robert Kubica',
    76    => 'Alain Prost',
    77    => 'Ayrton Senna',
    78    => 'Nobuharu Matsushita',
    79    => 'Nikita Mazepin',
    80    => 'Guanyu Zhou',
    81    => 'Mick Schumacher',
    82    => 'Callum Ilott',
    83    => 'Juan Manuel Correa',
    84    => 'Jordan King',
    85    => 'Mahaveer Raghunathan',
    86    => 'Tatiana Calderon',
    87    => 'Anthoine Hubert',
    88    => 'Giuliano Alesi',
    89    => 'Ralph Boschung',
    90    => 'Michael Schumacher',
    91    => 'Dan Ticktum',
    92    => 'Marcus Armstrong',
    93    => 'Christian Lundgaard',
    94    => 'Yuki Tsunoda',
    95    => 'Jehan Daruvala',
    96    => 'Guilherme Samaia',
    97    => 'Pedro Piquet',
    98    => 'Felipe Drugovich',
    99    => 'Robert Shwartzman',
    100   => 'Roy Nissany',
    101   => 'Marino Sato',
    102   => 'Aidan Jackson',
    103   => 'Casper Akkerman',
    109   => 'Jenson Button',
    110   => 'David Coulthard',
    111   => 'Nico Rosberg',
    112   => 'Oscar Piastri',
    113   => 'Liam Lawson',
    114   => 'Juri Vips',
    115   => 'Theo Pourchaire',
    116   => 'Richard Verschoor',
    117   => 'Lirim Zendeli',
    118   => 'David Beckmann',
    121   => 'Alessio Deledda',
    122   => 'Bent Viscaal',
    123   => 'Enzo Fittipaldi',
    125   => 'Mark Webber',
    126   => 'Jacques Villeneuve',
    127   => 'Callie Mayer',
    128   => 'Noah Bell',
    129   => 'Jake Hughes',
    130   => 'Frederik Vesti',
    131   => 'Olli Caldwell',
    132   => 'Logan Sargeant',
    133   => 'Cem Bolukbasi',
    134   => 'Ayumu Iwasa',
    135   => 'Clement Novalak',
    136   => 'Jack Doohan',
    137   => 'Amaury Cordeel',
    138   => 'Dennis Hauger',
    139   => 'Calan Williams',
    140   => 'Jamie Chadwick',
    141   => 'Kamui Kobayashi',
    142   => 'Pastor Maldonado',
    143   => 'Mika Hakkinen',
    144   => 'Nigel Mansell',
    145   => 'Zane Maloney',
    146   => 'Victor Martins',
    147   => 'Oliver Bearman',
    148   => 'Jak Crawford',
    149   => 'Isack Hadjar',
    150   => 'Arthur Leclerc',
    151   => 'Brad Benavides',
    152   => 'Roman Stanek',
    153   => 'Kush Maini',
    154   => 'James Hunt',
    155   => 'Juan Pablo Montoya',
    156   => 'Brendon Leigh',
    157   => 'David Tonizza',
    158   => 'Jarno Opmeer',
    159   => 'Lucas Blakeley',
    160   => 'Paul Aron',
    161   => 'Gabriel Bortoleto',
    162   => 'Franco Colapinto',
    163   => 'Taylor Barnard',
    164   => 'Joshua Dürksen',
    165   => 'Andrea-Kimi Antonelli',
    166   => 'Ritomo Miyata',
    167   => 'Rafael Villagómez',
    168   => "Zak O'Sullivan",
    169   => 'Pepe Marti',
    170   => 'Sonny Hayes',
    171   => 'Joshua Pearce',
    172   => 'Callum Voisin',
    173   => 'Matias Zagazeta',
    174   => 'Nikola Tsolov',
    175   => 'Tim Tramnitz',
    185   => 'Luca Cortez',
    186   => 'Luke Browning',
    187   => 'Cian Shields',
    188   => 'Arvid Lindblad',
    189   => 'Dino Beganovic',
    190   => 'Leonardo Fornaroli',
    191   => 'Oliver Goethe',
    192   => 'Gabriele Minì',
    193   => 'Sebastián Montoya',
    194   => 'Alexander Dunne',
    195   => 'Max Esterson',
    196   => 'Sami Meguetounif',
    197   => 'John Bennett',
    198   => 'Emerson Fittipaldi',
    199   => 'Tasanopol Inthraphuvasak',
    200   => 'Noel León',
    201   => 'Roman Bilinski',
    202   => 'Colton Herta',
    203   => 'Rafael Câmara',
    204   => 'Mari Boya',
    205   => 'Martinius Stenshorne',
    206   => 'Laurens van Hoepen',
    207   => 'Nico Varrone',
    255   => 'network_human',
    65535 => 'network_human'
);

our %DRIVER_2022 = (%DRIVER, 34 => 'Wilheim Kaufmann');
our %DRIVER_2025 = (%DRIVER, 34 => 'Lars Kaufmann');

our %NATIONALITY = (
    1  => 'american',
    2  => 'argentinean',
    3  => 'australian',
    4  => 'austrian',
    5  => 'azerbaijani',
    6  => 'bahraini',
    7  => 'belgian',
    8  => 'bolivian',
    9  => 'brazilian',
    10 => 'british',
    11 => 'bulgarian',
    12 => 'cameroonian',
    13 => 'canadian',
    14 => 'chilean',
    15 => 'chinese',
    16 => 'colombian',
    17 => 'costa_rican',
    18 => 'croatian',
    19 => 'cypriot',
    20 => 'czech',
    21 => 'danish',
    22 => 'dutch',
    23 => 'ecuadorian',
    24 => 'english',
    25 => 'emirian',
    26 => 'estonian',
    27 => 'finnish',
    28 => 'french',
    29 => 'german',
    30 => 'ghanaian',
    31 => 'greek',
    32 => 'guatemalan',
    33 => 'honduran',
    34 => 'hong_konger',
    35 => 'hungarian',
    36 => 'icelander',
    37 => 'indian',
    38 => 'indonesian',
    39 => 'irish',
    40 => 'israeli',
    41 => 'italian',
    42 => 'jamaican',
    43 => 'japanese',
    44 => 'jordanian',
    45 => 'kuwaiti',
    46 => 'latvian',
    47 => 'lebanese',
    48 => 'lithuanian',
    49 => 'luxembourger',
    50 => 'malaysian',
    51 => 'maltese',
    52 => 'mexican',
    53 => 'monegasque',
    54 => 'new_zealander',
    55 => 'nicaraguan',
    56 => 'northern_irish',
    57 => 'norwegian',
    58 => 'omani',
    59 => 'pakistani',
    60 => 'panamanian',
    61 => 'paraguayan',
    62 => 'peruvian',
    63 => 'polish',
    64 => 'portuguese',
    65 => 'qatari',
    66 => 'romanian',
    67 => 'russian',
    68 => 'salvadoran',
    69 => 'saudi',
    70 => 'scottish',
    71 => 'serbian',
    72 => 'singaporean',
    73 => 'slovakian',
    74 => 'slovenian',
    75 => 'south_korean',
    76 => 'south_african',
    77 => 'spanish',
    78 => 'swedish',
    79 => 'swiss',
    80 => 'thai',
    81 => 'turkish',
    82 => 'uruguayan',
    83 => 'ukrainian',
    84 => 'venezuelan',
    85 => 'barbadian',
    86 => 'welsh',
    87 => 'vietnamese',
    88 => 'algerian',
    89 => 'bosnian',
    90 => 'filipino'
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Enums - Names of the values sent by the game

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Enums qw(%TRACK %TEAM_2024);

    say $TRACK{0};
    say "$_ $TEAM_2024{$_}" for sort { $a <=> $b } keys %TEAM_2024;

=head1 DESCRIPTION

Each hash gives the name of the values of one or more fields. To get the name of a
value in a packet there is no need for this module: use the method of the field that
ends in C<_name>, such as C<track_id_name>, which picks the hash for the format.

Nothing is exported by default.

=head2 HASHES

=over

=item C<%WEATHER>

Weather.

=item C<%TRACK>

Tracks.

=item C<%FORMULA>

Formulas.

=item C<%GAME_MODE>

Game modes.

=item C<%RULESET>

Rulesets.

=item C<%ACTUAL_TYRE_COMPOUND>

Tyre compounds.

=item C<%VISUAL_TYRE_COMPOUND>

Tyre compounds shown by the game.

=item C<%SESSION_TYPE_2022>

Session types, until the 2023 format.

=item C<%SESSION_TYPE_2024>

Session types, since the 2024 format.

=item C<%RESULT_REASON>

Reasons of a result.

=item C<%RESULT_STATUS>

Result status of a car.

=item C<%SAFETY_CAR_STATUS>

Types of safety car.

=item C<%OFF_ON>

Off and on.

=item C<%PLATFORM>

Platforms.

=item C<%TELEMETRY_SETTING>

Telemetry setting of a player.

=item C<%GEARBOX_ASSIST>

Gearbox assist.

=item C<%TRACTION_CONTROL>

Traction control.

=item C<%SURFACE_TYPE>

Surfaces, for C<surface_type> of L<Games::F1::Telemetry::Packet::CarTelemetry::Car>.

=item C<%BUTTON>

Buttons, by bit flag, for L<Games::F1::Telemetry::Packet::Event::Buttons>.

=item C<%TEAM_2022>

Teams, until the 2023 format.

=item C<%TEAM_2024>

Teams, since the 2024 format.

=item C<%DRIVER_2022>

Drivers, until the 2024 format.

=item C<%DRIVER_2025>

Drivers, since the 2025 format.

=item C<%NATIONALITY>

Nationalities.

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
