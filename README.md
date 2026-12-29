[![Release](https://img.shields.io/github/release/giterlizzi/perl-Games-F1-Telemetry.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry/releases) [![Actions Status](https://github.com/giterlizzi/perl-Games-F1-Telemetry/actions/workflows/perltest.yml/badge.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry/actions) [![License](https://img.shields.io/github/license/giterlizzi/perl-Games-F1-Telemetry.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry) [![Stars](https://img.shields.io/github/stars/giterlizzi/perl-Games-F1-Telemetry.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry) [![Forks](https://img.shields.io/github/forks/giterlizzi/perl-Games-F1-Telemetry.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry) [![Issues](https://img.shields.io/github/issues/giterlizzi/perl-Games-F1-Telemetry.svg)](https://github.com/giterlizzi/perl-Games-F1-Telemetry/issues) [![Coverage Status](https://coveralls.io/repos/github/giterlizzi/perl-Games-F1-Telemetry/badge.svg)](https://coveralls.io/github/giterlizzi/perl-Games-F1-Telemetry)

# Games::F1::Telemetry - Telemetry library for EA F1 games

Decode the UDP telemetry sent by the EA F1 games (PC, PlayStation and Xbox) into Perl objects.

- All 17 packet types, in the 2022, 2023, 2024, 2025 and 2026 formats, detected from each packet
- Callbacks for packets, game events, session changes and value changes
- Readable names for teams, tracks, tyres and the other game codes
- Core Perl modules only

## Synopsis

### Games::F1::Telemetry

```perl
use v5.16;
use IO::Select;
use Games::F1::Telemetry::Source::UDP;

my $source = Games::F1::Telemetry::Source::UDP->new(port => 20777);

$source->on(fastest_lap => sub {
    my ($event) = @_;
    say sprintf 'Fastest lap: car %d, %.3f s', $event->details->vehicle_idx, $event->details->lap_time;
});

$source->on_change(
    lap_data => sub { $_[0]->player->current_lap_num },
    sub { my ($new, $old, $packet) = @_; say "Lap $new" }
);

my $select = IO::Select->new($source->handle);
$source->dispatch while $select->can_read;
```

## Requirements

- Perl 5.16 or later
- EA F1 22, F1 23, F1 24 or F1 25 (including the 2026 Season Pack) with UDP telemetry enabled

## Install

Using Makefile.PL:

To install `Games::F1::Telemetry` distribution, run the following commands.

    perl Makefile.PL
    make
    make test
    make install

Using `App::cpanminus`:

    cpanm Games::F1::Telemetry


## Documentation

- `perldoc Games::F1::Telemetry`
- https://metacpan.org/release/Games-F1-Telemetry


## License

Licensed under the [Artistic License 2.0](LICENSE).


## Copyright

- Copyright 2026 © Giuseppe Di Terlizzi


## Trademarks

This is an unofficial project, not affiliated with or endorsed by Electronic Arts,
Formula 1 or the FIA.

F1, FORMULA 1 and related marks are trademarks of Formula One Licensing B.V.
EA and EA SPORTS are trademarks of Electronic Arts Inc. All other trademarks
belong to their respective owners.
