package Games::F1::Telemetry;

use strict;
use warnings;
use utf8;
use Carp ();

use Games::F1::Telemetry::Header;
use Games::F1::Telemetry::Constants qw(:packet);

our $VERSION = '1.00';

my %PACKET_CLASS = (

    # 0     Contains all motion data for player’s car – only sent while player is in control
    PACKET_MOTION() => 'Games::F1::Telemetry::Packet::Motion',

    # 1     Data about the session – track, time left
    PACKET_SESSION() => 'Games::F1::Telemetry::Packet::Session',

    # 2     Data about all the lap times of cars in the session
    PACKET_LAP_DATA() => 'Games::F1::Telemetry::Packet::LapData',

    # 3     Various notable events that happen during a session
    PACKET_EVENT() => 'Games::F1::Telemetry::Packet::Event',

    # 4     List of participants in the session, mostly relevant for multiplayer
    PACKET_PARTICIPANTS() => 'Games::F1::Telemetry::Packet::Participants',

    # 5     Packet detailing car setups for cars in the race
    PACKET_CAR_SETUPS() => 'Games::F1::Telemetry::Packet::CarSetups',

    # 6     Telemetry data for all cars
    PACKET_CAR_TELEMETRY() => 'Games::F1::Telemetry::Packet::CarTelemetry',

    # 7     Status data for all cars
    PACKET_CAR_STATUS() => 'Games::F1::Telemetry::Packet::CarStatus',

    # 8     Final classification confirmation at the end of a race
    PACKET_FINAL_CLASSIFICATION() => 'Games::F1::Telemetry::Packet::FinalClassification',

    # 9     Information about players in a multiplayer lobby
    PACKET_LOBBY_INFO() => 'Games::F1::Telemetry::Packet::LobbyInfo',

    # 10    Damage status for all cars
    PACKET_CAR_DAMAGE() => 'Games::F1::Telemetry::Packet::CarDamage',

    # 11    Lap and tyre data for session
    PACKET_SESSION_HISTORY() => 'Games::F1::Telemetry::Packet::SessionHistory',

    # 12    Extended tyre set data
    PACKET_TYRE_SETS() => 'Games::F1::Telemetry::Packet::TyreSets',

    # 13    Extended motion data for player car
    PACKET_MOTION_EX() => 'Games::F1::Telemetry::Packet::MotionEx',

    # 14    Time Trial specific data
    PACKET_TIME_TRIAL() => 'Games::F1::Telemetry::Packet::TimeTrial',

    # 15    Lap positions on each lap so a chart can be constructed
    PACKET_LAP_POSITIONS() => 'Games::F1::Telemetry::Packet::LapPositions',

    # 16    Additional telemetry data for all cars
    PACKET_CAR_TELEMETRY_2() => 'Games::F1::Telemetry::Packet::CarTelemetry2',
);

sub new {
    my ($class, %params) = @_;
    return bless {}, $class;
}

sub parse {
    my ($self, $buffer) = @_;
    return if length $buffer < 24;

    my $header = Games::F1::Telemetry::Header->parse($buffer);
    my $id     = $header->packet_id;
    my $packed = $PACKET_CLASS{$id};

    if (!defined $packed) {
        Carp::carp "Unknown packet id ($id)" unless $self->{unknown}{$id}++;
        return;
    }

    my $body = substr($buffer, $header->size);

    eval "require $packed; 1";
    Carp::croak sprintf('Failed to load packet class (%s)', $packed) if $@;

    return $packed->parse($header, $body);
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry - Telemetry library for EA F1 games

=head1 SYNOPSIS

    use v5.16;
    use IO::Socket::INET;
    use Games::F1::Telemetry;

    my $socket    = IO::Socket::INET->new(Proto => 'udp', LocalPort => 20777) or die $!;
    my $telemetry = Games::F1::Telemetry->new;

    while (defined $socket->recv(my $datagram, 2048)) {
        my $packet = $telemetry->parse($datagram) or next;
        next unless $packet->type eq 'car_telemetry';

        my $car = $packet->player or next;
        say sprintf '%d km/h, gear %d', $car->speed, $car->gear;
    }


=head1 DESCRIPTION

L<Games::F1::Telemetry> decodes the UDP packets sent by F1 22, F1 23, F1 24 and
F1 25, including the 2026 Season Pack.

This module decodes one datagram at a time. To receive the packets and register
callbacks for them, use L<Games::F1::Telemetry::Source::UDP>.

=head2 METHODS

=over

=item Games::F1::Telemetry->new

Create a new parser.

=item $telemetry->parse($datagram)

Decode a datagram and return a L<Games::F1::Telemetry::Packet> object. The format
(2022 to 2026) is read from the packet header.

Return nothing if the datagram is shorter than 24 bytes or the packet id is
unknown. Each unknown id is reported once with a warning.

Croak if the format is not supported or the size of the packet is wrong.

=back

=head2 PACKETS

The packet id, the value of C<< $packet->type >> and the class of each packet:

=over

=item 0 C<motion>

L<Games::F1::Telemetry::Packet::Motion>

=item 1 C<session>

L<Games::F1::Telemetry::Packet::Session>

=item 2 C<lap_data>

L<Games::F1::Telemetry::Packet::LapData>

=item 3 C<event>

L<Games::F1::Telemetry::Packet::Event>

=item 4 C<participants>

L<Games::F1::Telemetry::Packet::Participants>

=item 5 C<car_setups>

L<Games::F1::Telemetry::Packet::CarSetups>

=item 6 C<car_telemetry>

L<Games::F1::Telemetry::Packet::CarTelemetry>

=item 7 C<car_status>

L<Games::F1::Telemetry::Packet::CarStatus>

=item 8 C<final_classification>

L<Games::F1::Telemetry::Packet::FinalClassification>

=item 9 C<lobby_info>

L<Games::F1::Telemetry::Packet::LobbyInfo>

=item 10 C<car_damage>

L<Games::F1::Telemetry::Packet::CarDamage>

=item 11 C<session_history>

L<Games::F1::Telemetry::Packet::SessionHistory>

=item 12 C<tyre_sets>

L<Games::F1::Telemetry::Packet::TyreSets>

=item 13 C<motion_ex>

L<Games::F1::Telemetry::Packet::MotionEx>

=item 14 C<time_trial>

L<Games::F1::Telemetry::Packet::TimeTrial>

=item 15 C<lap_positions>

L<Games::F1::Telemetry::Packet::LapPositions>

=item 16 C<car_telemetry_2>

L<Games::F1::Telemetry::Packet::CarTelemetry2>

=back

Not every format has all the packets. A field missing from the format of the packet
returns C<undef>.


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


=head1 TRADEMARKS

This is an unofficial project, not affiliated with or endorsed by Electronic Arts,
Formula 1 or the FIA.

F1, FORMULA 1 and related marks are trademarks of Formula One Licensing B.V.
EA and EA SPORTS are trademarks of Electronic Arts Inc. All other trademarks
belong to their respective owners.

=cut
