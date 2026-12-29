package Games::F1::Telemetry::Packet::SessionHistory;

use strict;
use warnings;
use utf8;

use List::Util qw(first);

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Util      qw(first_items);
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::SessionHistory::Lap;
use Games::F1::Telemetry::Packet::SessionHistory::TyreStint;

sub id   {PACKET_SESSION_HISTORY}
sub type {'session_history'}

define_fields(
    {name => 'car_idx',               type   => 'C'},
    {name => 'num_laps',              type   => 'C'},
    {name => 'num_tyre_stints',       type   => 'C'},
    {name => 'best_lap_time_lap_num', type   => 'C'},
    {name => 'best_sector1_lap_num',  type   => 'C'},
    {name => 'best_sector2_lap_num',  type   => 'C'},
    {name => 'best_sector3_lap_num',  type   => 'C'},
    {name => 'lap_history_data',      struct => 'Games::F1::Telemetry::Packet::SessionHistory::Lap', count => 100},
    {
        name   => 'tyre_stints_history_data',
        struct => 'Games::F1::Telemetry::Packet::SessionHistory::TyreStint',
        count  => 8
    },
);

sub active_lap_history_data         { first_items($_[0]->lap_history_data,         $_[0]->num_laps) }
sub active_tyre_stints_history_data { first_items($_[0]->tyre_stints_history_data, $_[0]->num_tyre_stints) }

sub best_lap {
    my $self   = shift;
    my $number = $self->best_lap_time_lap_num or return undef;
    return $self->lap_history_data->[$number - 1];
}

sub last_lap {
    my $self = shift;
    return first { $_->lap_time_in_ms } reverse @{$self->active_lap_history_data};
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::SessionHistory - Session history packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session_history => sub {
        my ($packet) = @_;
        say $packet->car_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::SessionHistory> is the packet with the session
history.

=head2 METHODS

L<Games::F1::Telemetry::Packet::SessionHistory> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->car_idx

Index of the car this lap data relates to.

Type: uint8.

=item $packet->num_laps

Number of laps in the data, current lap included.

Type: uint8.

=item $packet->num_tyre_stints

Number of tyre stints in the data.

Type: uint8.

=item $packet->best_lap_time_lap_num

Lap with the best lap time, 0 if none. See C<best_lap>.

Type: uint8.

=item $packet->best_sector1_lap_num

Lap the best Sector 1 time was achieved on.

Type: uint8.

=item $packet->best_sector2_lap_num

Lap the best Sector 2 time was achieved on.

Type: uint8.

=item $packet->best_sector3_lap_num

Lap the best Sector 3 time was achieved on.

Type: uint8.

=item $packet->lap_history_data

Laps of the car. See C<active_lap_history_data>.

Array of L<Games::F1::Telemetry::Packet::SessionHistory::Lap>: 100 items.

=item $packet->tyre_stints_history_data

Tyre stints of the car. See C<active_tyre_stints_history_data>.

Array of L<Games::F1::Telemetry::Packet::SessionHistory::TyreStint>: 8 items.

=item $packet->active_lap_history_data

Return an array reference with the first C<num_laps> laps.

=item $packet->active_tyre_stints_history_data

Return an array reference with the first C<num_tyre_stints> stints.

=item $packet->best_lap

Return the L<Games::F1::Telemetry::Packet::SessionHistory::Lap> with the best
time, C<undef> if there is none. In time trial the best lap can belong to
another session: its number is 199 and the method returns C<undef>.

=item $packet->last_lap

Return the L<Games::F1::Telemetry::Packet::SessionHistory::Lap> of the last
completed lap, C<undef> if there is none.

=item $packet->id

Return the packet id, C<11>.

=item $packet->type

Return the packet type, C<session_history>.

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
