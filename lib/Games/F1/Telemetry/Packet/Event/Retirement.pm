package Games::F1::Telemetry::Packet::Event::Retirement;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%RESULT_REASON);

# RTMT

define_fields({name => 'vehicle_idx', type => 'C'},
    {name => 'reason', type => 'C', min_format => 2025, enum => \%RESULT_REASON});

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::Retirement - Details of the "Retirement" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(retirement => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->vehicle_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::Retirement> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::Retirement> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->vehicle_idx

Vehicle index of car retiring.

Type: uint8.

=item $details->reason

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

=item $details->reason_name

Return the name of the C<reason> value.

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
