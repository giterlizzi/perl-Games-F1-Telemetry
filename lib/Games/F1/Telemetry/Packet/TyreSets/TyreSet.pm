package Games::F1::Telemetry::Packet::TyreSets::TyreSet;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%ACTUAL_TYRE_COMPOUND %VISUAL_TYRE_COMPOUND %SESSION_TYPE_2022 %SESSION_TYPE_2024);

define_fields(
    {name => 'actual_tyre_compound', type => 'C',  min_format => 2023, enum => \%ACTUAL_TYRE_COMPOUND},
    {name => 'visual_tyre_compound', type => 'C',  min_format => 2023, enum => \%VISUAL_TYRE_COMPOUND},
    {name => 'wear',                 type => 'C',  min_format => 2023, unit => '%'},
    {name => 'available',            type => 'C',  min_format => 2023},
    {name => 'recommended_session',  type => 'C',  min_format => 2023, max_format => 2023, enum => \%SESSION_TYPE_2022},
    {name => 'recommended_session',  type => 'C',  min_format => 2024, enum => \%SESSION_TYPE_2024},
    {name => 'life_span',            type => 'C',  min_format => 2023},
    {name => 'usable_life',          type => 'C',  min_format => 2023},
    {name => 'lap_delta_time',       type => 's<', min_format => 2023, unit => 'ms'},
    {name => 'fitted',               type => 'C',  min_format => 2023}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::TyreSets::TyreSet - Tyre set

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(tyre_sets => sub {
        my ($packet) = @_;
        my $tyre_set = $packet->tyre_set_data->[0];
        say $tyre_set->actual_tyre_compound;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::TyreSets::TyreSet> is the tyre set used by
L<Games::F1::Telemetry::Packet::TyreSets>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::TyreSets::TyreSet> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $tyre_set->actual_tyre_compound

Compound of the tyres.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<7>, inter

=item * C<8>, wet

=item * C<9>, dry

=item * C<10>, wet

=item * C<11>, super_soft

=item * C<12>, soft

=item * C<13>, medium

=item * C<14>, hard

=item * C<15>, wet

=item * C<16>, C5

=item * C<17>, C4

=item * C<18>, C3

=item * C<19>, C2

=item * C<20>, C1

=item * C<21>, C0

=item * C<22>, C6

=back

=item $tyre_set->actual_tyre_compound_name

Return the name of the C<actual_tyre_compound> value.

=item $tyre_set->visual_tyre_compound

Compound shown by the game: soft, medium and hard for the dry tyres.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values:

=over

=item * C<7>, inter

=item * C<8>, wet

=item * C<15>, wet

=item * C<16>, soft

=item * C<17>, medium

=item * C<18>, hard

=item * C<19>, super_soft

=item * C<20>, soft

=item * C<21>, medium

=item * C<22>, hard

=back

=item $tyre_set->visual_tyre_compound_name

Return the name of the C<visual_tyre_compound> value.

=item $tyre_set->wear

Tyre wear (percentage).

Unit: %.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $tyre_set->available

Whether this set is currently available.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $tyre_set->recommended_session

Recommended session for the set.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

Values in the 2023 format:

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

=item $tyre_set->recommended_session_name

Return the name of the C<recommended_session> value.

=item $tyre_set->life_span

Laps left in this tyre set.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $tyre_set->usable_life

Max number of laps recommended for this compound.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $tyre_set->lap_delta_time

Lap delta time in milliseconds compared to fitted set.

Unit: ms.

Type: int16.

Available since the 2023 format, C<undef> in the other formats.

=item $tyre_set->fitted

Whether the set is fitted.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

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
