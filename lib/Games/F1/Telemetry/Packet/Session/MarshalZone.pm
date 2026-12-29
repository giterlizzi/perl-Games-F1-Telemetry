package Games::F1::Telemetry::Packet::Session::MarshalZone;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields(
    {name => 'zone_start', type => 'f<'},
    {
        name => 'zone_flag',
        type => 'c',
        enum => {-1 => 'unknown', 0 => 'none', 1 => 'green', 2 => 'blue', 3 => 'yellow', 4 => 'red'}
    }
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Session::MarshalZone - Marshal zone

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session => sub {
        my ($packet) = @_;
        my $marshal_zone = $packet->marshal_zones->[0];
        say $marshal_zone->zone_start;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Session::MarshalZone> is the marshal zone used
by L<Games::F1::Telemetry::Packet::Session>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Session::MarshalZone> inherits all methods
from L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $marshal_zone->zone_start

Start of the zone, as a fraction of the lap (0 to 1).

Type: float.

=item $marshal_zone->zone_flag

Flag shown in the zone.

Type: int8.

Values:

=over

=item * C<-1>, unknown

=item * C<0>, none

=item * C<1>, green

=item * C<2>, blue

=item * C<3>, yellow

=item * C<4>, red

=back

=item $marshal_zone->zone_flag_name

Return the name of the C<zone_flag> value.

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
