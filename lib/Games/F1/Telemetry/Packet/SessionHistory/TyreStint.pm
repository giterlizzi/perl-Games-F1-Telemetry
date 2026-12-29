package Games::F1::Telemetry::Packet::SessionHistory::TyreStint;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%ACTUAL_TYRE_COMPOUND %VISUAL_TYRE_COMPOUND);

define_fields(
    {name => 'end_lap',              type => 'C'},
    {name => 'tyre_actual_compound', type => 'C', enum => \%ACTUAL_TYRE_COMPOUND},
    {name => 'tyre_visual_compound', type => 'C', enum => \%VISUAL_TYRE_COMPOUND},
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::SessionHistory::TyreStint - Tyre stint

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session_history => sub {
        my ($packet) = @_;
        my $tyre_stint = $packet->tyre_stints_history_data->[0];
        say $tyre_stint->end_lap;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::SessionHistory::TyreStint> is the tyre stint
used by L<Games::F1::Telemetry::Packet::SessionHistory>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::SessionHistory::TyreStint> inherits all
methods from L<Games::F1::Telemetry::Struct> and implements the following new
ones.

=over

=item $tyre_stint->end_lap

Last lap of the stint, 255 for the current tyres.

Type: uint8.

=item $tyre_stint->tyre_actual_compound

Compound of the tyres.

Type: uint8.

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

=item $tyre_stint->tyre_actual_compound_name

Return the name of the C<tyre_actual_compound> value.

=item $tyre_stint->tyre_visual_compound

Compound shown by the game: soft, medium and hard for the dry tyres.

Type: uint8.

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

=item $tyre_stint->tyre_visual_compound_name

Return the name of the C<tyre_visual_compound> value.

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
