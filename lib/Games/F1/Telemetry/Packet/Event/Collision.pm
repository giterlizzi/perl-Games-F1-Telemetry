package Games::F1::Telemetry::Packet::Event::Collision;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# COLL

define_fields(
    {name => 'vehicle1_idx', type => 'C'},
    {name => 'vehicle2_idx', type => 'C'},
    {name => 'severity',     type => 'C', min_format => 2026, enum => {0 => 'low', 1 => 'medium', 2 => 'high'}}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::Collision - Details of the "Collision" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(collision => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->vehicle1_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::Collision> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::Collision> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->vehicle1_idx

Vehicle index of the first vehicle involved in the collision.

Type: uint8.

=item $details->vehicle2_idx

Vehicle index of the second vehicle involved in the collision.

Type: uint8.

=item $details->severity

Severity of the collision.

Type: uint8.

Available since the 2026 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, low

=item * C<1>, medium

=item * C<2>, high

=back

=item $details->severity_name

Return the name of the C<severity> value.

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
