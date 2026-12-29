package Games::F1::Telemetry::Packet::Session::Zone;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields({name => 'zone_start', type => 'f<'}, {name => 'zone_end', type => 'f<'});

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Session::Zone - Zone

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session => sub {
        my ($packet) = @_;
        my $active_aero_zones_full = $packet->active_aero_zones_full or return;
        my $zone = $active_aero_zones_full->[0];
        say $zone->zone_start;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Session::Zone> is the zone used by
L<Games::F1::Telemetry::Packet::Session>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Session::Zone> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $zone->zone_start

Start of the zone, as a fraction of the lap (0 to 1).

Type: float.

=item $zone->zone_end

End of the zone, as a fraction of the lap (0 to 1).

Type: float.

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
