package Games::F1::Telemetry::Packet::Event::SpeedTrap;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# SPTP

define_fields(
    {name => 'vehicle_idx',                    type => 'C'},
    {name => 'speed',                          type => 'f<'},
    {name => 'is_overall_fastest_in_session',  type => 'C'},
    {name => 'is_driver_fastest_in_session',   type => 'C'},
    {name => 'fastest_vehicle_idx_in_session', type => 'C'},
    {name => 'fastest_speed_in_session',       type => 'f<'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::SpeedTrap - Details of the "SpeedTrap" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(speed_trap_triggered => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->vehicle_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::SpeedTrap> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::SpeedTrap> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->vehicle_idx

Vehicle index of the vehicle triggering speed trap.

Type: uint8.

=item $details->speed

Top speed achieved in kilometres per hour.

Type: float.

=item $details->is_overall_fastest_in_session

Overall fastest speed in session = 1, otherwise 0.

Type: uint8.

=item $details->is_driver_fastest_in_session

Fastest speed for driver in session = 1, otherwise 0.

Type: uint8.

=item $details->fastest_vehicle_idx_in_session

Vehicle index of the vehicle that is the fastest in this session.

Type: uint8.

=item $details->fastest_speed_in_session

Speed of the vehicle that is the fastest in this session.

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
