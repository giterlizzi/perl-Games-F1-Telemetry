package Games::F1::Telemetry::Packet::Event::StopGoPenaltyServed;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# SGSV

define_fields({name => 'vehicle_idx', type => 'C'}, {name => 'stop_time', type => 'f<', min_format => 2025},);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::StopGoPenaltyServed - Details of the "StopGoPenaltyServed" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(stop_go_served => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->vehicle_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::StopGoPenaltyServed> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::StopGoPenaltyServed> inherits all
methods from L<Games::F1::Telemetry::Struct> and implements the following new
ones.

=over

=item $details->vehicle_idx

Vehicle index of the vehicle serving stop go.

Type: uint8.

=item $details->stop_time

Time spent serving stop go in seconds.

Type: float.

Available since the 2025 format, C<undef> in the other formats.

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
