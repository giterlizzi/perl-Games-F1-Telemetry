package Games::F1::Telemetry::Constants;

use strict;
use warnings;
use Exporter 'import';

my %EVENT;
my @PACKET;

BEGIN {
    @PACKET = qw(
        motion session lap_data event participants car_setups car_telemetry
        car_status final_classification lobby_info car_damage session_history
        tyre_sets motion_ex time_trial lap_positions car_telemetry_2
    );

    %EVENT = (
        SESSION_STARTED      => [SSTA => 'Session Started'],
        SESSION_ENDED        => [SEND => 'Session Ended'],
        FASTEST_LAP          => [FTLP => 'Fastest Lap'],
        RETIREMENT           => [RTMT => 'Retirement'],
        DRS_ENABLED          => [DRSE => 'DRS enabled'],
        DRS_DISABLED         => [DRSD => 'DRS disabled'],
        TEAM_MATE_IN_PITS    => [TMPT => 'Team mate in pits'],
        CHEQUERED_FLAG       => [CHQF => 'Chequered flag'],
        RACE_WINNER          => [RCWN => 'Race Winner'],
        PENALTY_ISSUED       => [PENA => 'Penalty Issued'],
        SPEED_TRAP_TRIGGERED => [SPTP => 'Speed Trap Triggered'],
        START_LIGHTS         => [STLG => 'Start lights'],
        LIGHTS_OUT           => [LGOT => 'Lights out'],
        DRIVE_THROUGH_SERVED => [DTSV => 'Drive through served'],
        STOP_GO_SERVED       => [SGSV => 'Stop go served'],
        FLASHBACK            => [FLBK => 'Flashback'],
        BUTTON_STATUS        => [BUTN => 'Button status'],
        RED_FLAG             => [RDFL => 'Red Flag'],
        OVERTAKE             => [OVTK => 'Overtake'],
        SAFETY_CAR           => [SCAR => 'Safety Car'],
        COLLISION            => [COLL => 'Collision'],
    );
}

use constant {map { ('PACKET_' . uc $PACKET[$_] => $_) } 0 .. $#PACKET};

our %PACKET_TYPE = map { $_ => $PACKET[$_] } 0 .. $#PACKET;
our %PACKET_ID   = reverse %PACKET_TYPE;

use constant {map { ("EVENT_$_" => $EVENT{$_}[0]) } keys %EVENT};

our %EVENT_NAME        = map { $EVENT{$_}[0] => "EVENT_$_" } keys %EVENT;
our %EVENT_DESCRIPTION = map { $EVENT{$_}[0] => $EVENT{$_}[1] } keys %EVENT;

our %EXPORT_TAGS = (
    packet => [(map { 'PACKET_' . uc } @PACKET), qw(%PACKET_TYPE %PACKET_ID)],
    event  => [(map {"EVENT_$_"} keys %EVENT),   qw(%EVENT_NAME %EVENT_DESCRIPTION)]
);
our @EXPORT_OK = map { @{$_} } values %EXPORT_TAGS;

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Constants - Packet ids and event codes

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Constants qw(:packet :event);

    say PACKET_LAP_DATA;                      # 2
    say $PACKET_TYPE{2};                      # lap_data
    say EVENT_FASTEST_LAP;                    # FTLP
    say $EVENT_DESCRIPTION{+EVENT_RED_FLAG};  # Red Flag

=head1 DESCRIPTION

Nothing is exported by default. Import single names or the C<:packet> and C<:event>
tags.

=head2 :packet

=over

=item C<PACKET_MOTION>, 0

=item C<PACKET_SESSION>, 1

=item C<PACKET_LAP_DATA>, 2

=item C<PACKET_EVENT>, 3

=item C<PACKET_PARTICIPANTS>, 4

=item C<PACKET_CAR_SETUPS>, 5

=item C<PACKET_CAR_TELEMETRY>, 6

=item C<PACKET_CAR_STATUS>, 7

=item C<PACKET_FINAL_CLASSIFICATION>, 8

=item C<PACKET_LOBBY_INFO>, 9

=item C<PACKET_CAR_DAMAGE>, 10

=item C<PACKET_SESSION_HISTORY>, 11

=item C<PACKET_TYRE_SETS>, 12

=item C<PACKET_MOTION_EX>, 13

=item C<PACKET_TIME_TRIAL>, 14

=item C<PACKET_LAP_POSITIONS>, 15

=item C<PACKET_CAR_TELEMETRY_2>, 16

=item C<%PACKET_TYPE>

Type of each packet id.

=item C<%PACKET_ID>

Id of each packet type.

=back

=head2 :event

=over

=item C<EVENT_BUTTON_STATUS>, BUTN

=item C<EVENT_CHEQUERED_FLAG>, CHQF

=item C<EVENT_COLLISION>, COLL

=item C<EVENT_DRIVE_THROUGH_SERVED>, DTSV

=item C<EVENT_DRS_DISABLED>, DRSD

=item C<EVENT_DRS_ENABLED>, DRSE

=item C<EVENT_FASTEST_LAP>, FTLP

=item C<EVENT_FLASHBACK>, FLBK

=item C<EVENT_LIGHTS_OUT>, LGOT

=item C<EVENT_OVERTAKE>, OVTK

=item C<EVENT_PENALTY_ISSUED>, PENA

=item C<EVENT_RACE_WINNER>, RCWN

=item C<EVENT_RED_FLAG>, RDFL

=item C<EVENT_RETIREMENT>, RTMT

=item C<EVENT_SAFETY_CAR>, SCAR

=item C<EVENT_SESSION_ENDED>, SEND

=item C<EVENT_SESSION_STARTED>, SSTA

=item C<EVENT_SPEED_TRAP_TRIGGERED>, SPTP

=item C<EVENT_START_LIGHTS>, STLG

=item C<EVENT_STOP_GO_SERVED>, SGSV

=item C<EVENT_TEAM_MATE_IN_PITS>, TMPT

=item C<%EVENT_NAME>

Name of the constant for each event code, such as C<EVENT_FASTEST_LAP>.

=item C<%EVENT_DESCRIPTION>

Description of each event code, such as C<Fastest Lap>.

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
