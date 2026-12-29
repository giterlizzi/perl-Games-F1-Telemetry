package Games::F1::Telemetry::Packet::FinalClassification::Car;

use strict;
use warnings;
use utf8;
use List::Util qw(min);

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%RESULT_STATUS %RESULT_REASON);
use Games::F1::Telemetry::Packet::SessionHistory::TyreStint;

define_fields(
    {name => 'position',             type => 'C'},
    {name => 'num_laps',             type => 'C'},
    {name => 'grid_position',        type => 'C'},
    {name => 'points',               type => 'C'},
    {name => 'num_pit_stops',        type => 'C'},
    {name => 'result_status',        type => 'C', enum => \%RESULT_STATUS},
    {name => 'result_reason',        type => 'C', min_format => 2025, enum => \%RESULT_REASON},
    {name => 'best_lap_time_in_ms',  type => 'V'},
    {name => 'total_race_time',      type => 'd<'},
    {name => 'penalties_time',       type => 'C'},
    {name => 'num_penalties',        type => 'C'},
    {name => 'num_tyre_stints',      type => 'C'},
    {name => 'tyre_stints_actual',   type => 'C', count => 8},
    {name => 'tyre_stints_visual',   type => 'C', count => 8},
    {name => 'tyre_stints_end_laps', type => 'C', count => 8}
);

sub tyre_stints {
    my $self   = shift;
    my $class  = 'Games::F1::Telemetry::Packet::SessionHistory::TyreStint';
    my $layout = $class->layout($self->{_layout}{format});
    my @fields = map { $self->$_ } qw(tyre_stints_end_laps tyre_stints_actual tyre_stints_visual);
    my $count  = min($self->num_tyre_stints, scalar @{$fields[0]});

    return [
        map {
            my $i = $_;
            $class->parse(pack('C3', map { $_->[$i] } @fields), $layout)
        } 0 .. $count - 1
    ];
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::FinalClassification::Car - Final classification of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(final_classification => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->position;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::FinalClassification::Car> is the final
classification of a single car in
L<Games::F1::Telemetry::Packet::FinalClassification>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::FinalClassification::Car> inherits all methods
from L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->position

Finishing position.

Type: uint8.

=item $car->num_laps

Number of laps completed.

Type: uint8.

=item $car->grid_position

Grid position of the car.

Type: uint8.

=item $car->points

Number of points scored.

Type: uint8.

=item $car->num_pit_stops

Number of pit stops made.

Type: uint8.

=item $car->result_status

Result status.

Type: uint8.

Values:

=over

=item * C<0>, invalid

=item * C<1>, inactive

=item * C<2>, active

=item * C<3>, finished

=item * C<4>, did_not_finish

=item * C<5>, disqualified

=item * C<6>, not_classified

=item * C<7>, retired

=back

=item $car->result_status_name

Return the name of the C<result_status> value.

=item $car->result_reason

Result reason.

Type: uint8.

Available since the 2025 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, invalid

=item * C<1>, retired

=item * C<2>, finished

=item * C<3>, terminal_damage

=item * C<4>, inactive

=item * C<5>, not_enough_laps_completed

=item * C<6>, black_flagged

=item * C<7>, red_flagged

=item * C<8>, mechanical_failure

=item * C<9>, session_skipped

=item * C<10>, session_simulated

=back

=item $car->result_reason_name

Return the name of the C<result_reason> value.

=item $car->best_lap_time_in_ms

Best lap time of the session in milliseconds.

Type: uint32.

=item $car->total_race_time

Total race time in seconds without penalties.

Type: double.

=item $car->penalties_time

Total penalties accumulated in seconds.

Type: uint8.

=item $car->num_penalties

Number of penalties applied to this driver.

Type: uint8.

=item $car->num_tyre_stints

Number of tyre stints.

Type: uint8.

=item $car->tyre_stints_actual

Compound of the tyres in each stint. See C<tyre_stints>.

Type: uint8[8].

=item $car->tyre_stints_visual

Compound shown by the game in each stint. See C<tyre_stints>.

Type: uint8[8].

=item $car->tyre_stints_end_laps

Last lap of each stint. See C<tyre_stints>.

Type: uint8[8].

=item $car->tyre_stints

Return an array reference with a
L<Games::F1::Telemetry::Packet::SessionHistory::TyreStint> object for each
stint.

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
