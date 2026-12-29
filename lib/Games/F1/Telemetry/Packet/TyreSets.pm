package Games::F1::Telemetry::Packet::TyreSets;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::TyreSets::TyreSet;

sub id   {PACKET_TYRE_SETS}
sub type {'tyre_sets'}

define_fields(
    {name => 'car_idx', type => 'C', min_format => 2023},
    {
        name       => 'tyre_set_data',
        struct     => 'Games::F1::Telemetry::Packet::TyreSets::TyreSet',
        count      => 20,
        min_format => 2023
    },
    {name => 'fitted_idx', type => 'C', min_format => 2023}
);

sub fitted_set {
    my $self = shift;
    return $self->tyre_set_data->[$self->fitted_idx];
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::TyreSets - Tyre sets packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(tyre_sets => sub {
        my ($packet) = @_;
        say $packet->car_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::TyreSets> is the packet with the tyre sets.

=head2 METHODS

L<Games::F1::Telemetry::Packet::TyreSets> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->car_idx

Index of the car this data relates to.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->tyre_set_data

Tyre sets of the car: 13 dry and 7 wet.

Array of L<Games::F1::Telemetry::Packet::TyreSets::TyreSet>: 20 items.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->fitted_idx

Index in C<tyre_set_data> of the fitted set. See C<fitted_set>.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->fitted_set

Return the L<Games::F1::Telemetry::Packet::TyreSets::TyreSet> fitted to the
car, C<undef> if there is none.

=item $packet->id

Return the packet id, C<12>.

=item $packet->type

Return the packet type, C<tyre_sets>.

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
