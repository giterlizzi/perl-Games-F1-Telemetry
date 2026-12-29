package Games::F1::Telemetry::Constants;

use strict;
use warnings;
use Exporter 'import';

use constant {
    PACKET_MOTION               => 0,
    PACKET_SESSION              => 1,
    PACKET_LAP_DATA             => 2,
    PACKET_EVENT                => 3,
    PACKET_PARTICIPANTS         => 4,
    PACKET_CAR_SETUPS           => 5,
    PACKET_CAR_TELEMETRY        => 6,
    PACKET_CAR_STATUS           => 7,
    PACKET_FINAL_CLASSIFICATION => 8,
    PACKET_LOBBY_INFO           => 9,
    PACKET_CAR_DAMAGE           => 10,
    PACKET_SESSION_HISTORY      => 11,
    PACKET_TYRE_SETS            => 12,
    PACKET_MOTION_EX            => 13,
    PACKET_TIME_TRIAL           => 14,
    PACKET_LAP_POSITIONS        => 15,
    PACKET_CAR_TELEMETRY_2      => 16,
};

use constant {
    EVENT_SESSION_STARTED      => 'SSTA',
    EVENT_SESSION_ENDED        => 'SEND',
    EVENT_FASTEST_LAP          => 'FTLP',
    EVENT_RETIREMENT           => 'RTMT',
    EVENT_DRS_ENABLED          => 'DRSE',
    EVENT_DRS_DISABLED         => 'DRSD',
    EVENT_TEAM_MATE_IN_PITS    => 'TMPT',
    EVENT_CHEQUERED_FLAG       => 'CHQF',
    EVENT_RACE_WINNER          => 'RCWN',
    EVENT_PENALTY_ISSUED       => 'PENA',
    EVENT_SPEED_TRAP_TRIGGERED => 'SPTP',
    EVENT_START_LIGHTS         => 'STLG',
    EVENT_LIGHTS_OUT           => 'LGOT',
    EVENT_DRIVE_THROUGH_SERVED => 'DTSV',
    EVENT_STOP_GO_SERVED       => 'SGSV',
    EVENT_FLASHBACK            => 'FLBK',
    EVENT_BUTTON_STATUS        => 'BUTN',
    EVENT_RED_FLAG             => 'RDFL',
    EVENT_OVERTAKE             => 'OVTK',
    EVENT_SAFETY_CAR           => 'SCAR',
    EVENT_COLLISION            => 'COLL',
};

our %PACKET_TYPE = (
    PACKET_MOTION()               => 'motion',
    PACKET_SESSION()              => 'session',
    PACKET_LAP_DATA()             => 'lap_data',
    PACKET_EVENT()                => 'event',
    PACKET_PARTICIPANTS()         => 'participants',
    PACKET_CAR_SETUPS()           => 'car_setups',
    PACKET_CAR_TELEMETRY()        => 'car_telemetry',
    PACKET_CAR_STATUS()           => 'car_status',
    PACKET_FINAL_CLASSIFICATION() => 'final_classification',
    PACKET_LOBBY_INFO()           => 'lobby_info',
    PACKET_CAR_DAMAGE()           => 'car_damage',
    PACKET_SESSION_HISTORY()      => 'session_history',
    PACKET_TYRE_SETS()            => 'tyre_sets',
    PACKET_MOTION_EX()            => 'motion_ex',
    PACKET_TIME_TRIAL()           => 'time_trial',
    PACKET_LAP_POSITIONS()        => 'lap_positions',
    PACKET_CAR_TELEMETRY_2()      => 'car_telemetry_2',
);

our %PACKET_ID = reverse %PACKET_TYPE;

our %EVENT_NAME = (
    EVENT_SESSION_STARTED()      => 'EVENT_SESSION_STARTED',
    EVENT_SESSION_ENDED()        => 'EVENT_SESSION_ENDED',
    EVENT_FASTEST_LAP()          => 'EVENT_FASTEST_LAP',
    EVENT_RETIREMENT()           => 'EVENT_RETIREMENT',
    EVENT_DRS_ENABLED()          => 'EVENT_DRS_ENABLED',
    EVENT_DRS_DISABLED()         => 'EVENT_DRS_DISABLED',
    EVENT_TEAM_MATE_IN_PITS()    => 'EVENT_TEAM_MATE_IN_PITS',
    EVENT_CHEQUERED_FLAG()       => 'EVENT_CHEQUERED_FLAG',
    EVENT_RACE_WINNER()          => 'EVENT_RACE_WINNER',
    EVENT_PENALTY_ISSUED()       => 'EVENT_PENALTY_ISSUED',
    EVENT_SPEED_TRAP_TRIGGERED() => 'EVENT_SPEED_TRAP_TRIGGERED',
    EVENT_START_LIGHTS()         => 'EVENT_START_LIGHTS',
    EVENT_LIGHTS_OUT()           => 'EVENT_LIGHTS_OUT',
    EVENT_DRIVE_THROUGH_SERVED() => 'EVENT_DRIVE_THROUGH_SERVED',
    EVENT_STOP_GO_SERVED()       => 'EVENT_STOP_GO_SERVED',
    EVENT_FLASHBACK()            => 'EVENT_FLASHBACK',
    EVENT_BUTTON_STATUS()        => 'EVENT_BUTTON_STATUS',
    EVENT_RED_FLAG()             => 'EVENT_RED_FLAG',
    EVENT_OVERTAKE()             => 'EVENT_OVERTAKE',
    EVENT_SAFETY_CAR()           => 'EVENT_SAFETY_CAR',
    EVENT_COLLISION()            => 'EVENT_COLLISION',
);

our %EVENT_DESCRIPTION = (
    EVENT_SESSION_STARTED()      => 'Session Started',
    EVENT_SESSION_ENDED()        => 'Session Ended',
    EVENT_FASTEST_LAP()          => 'Fastest Lap',
    EVENT_RETIREMENT()           => 'Retirement',
    EVENT_DRS_ENABLED()          => 'DRS enabled',
    EVENT_DRS_DISABLED()         => 'DRS disabled',
    EVENT_TEAM_MATE_IN_PITS()    => 'Team mate in pits',
    EVENT_CHEQUERED_FLAG()       => 'Chequered flag',
    EVENT_RACE_WINNER()          => 'Race Winner',
    EVENT_PENALTY_ISSUED()       => 'Penalty Issued',
    EVENT_SPEED_TRAP_TRIGGERED() => 'Speed Trap Triggered',
    EVENT_START_LIGHTS()         => 'Start lights',
    EVENT_LIGHTS_OUT()           => 'Lights out',
    EVENT_DRIVE_THROUGH_SERVED() => 'Drive through served',
    EVENT_STOP_GO_SERVED()       => 'Stop go served',
    EVENT_FLASHBACK()            => 'Flashback',
    EVENT_BUTTON_STATUS()        => 'Button status',
    EVENT_RED_FLAG()             => 'Red Flag',
    EVENT_OVERTAKE()             => 'Overtake',
    EVENT_SAFETY_CAR()           => 'Safety Car',
    EVENT_COLLISION()            => 'Collision',
);

our %EXPORT_TAGS = (
    packet => [qw(%PACKET_TYPE %PACKET_ID
        PACKET_MOTION
        PACKET_SESSION
        PACKET_LAP_DATA
        PACKET_EVENT
        PACKET_PARTICIPANTS
        PACKET_CAR_SETUPS
        PACKET_CAR_TELEMETRY
        PACKET_CAR_STATUS
        PACKET_FINAL_CLASSIFICATION
        PACKET_LOBBY_INFO
        PACKET_CAR_DAMAGE
        PACKET_SESSION_HISTORY
        PACKET_TYRE_SETS
        PACKET_MOTION_EX
        PACKET_TIME_TRIAL
        PACKET_LAP_POSITIONS
        PACKET_CAR_TELEMETRY_2
    )],
    event => [qw(%EVENT_NAME %EVENT_DESCRIPTION
        EVENT_SESSION_STARTED
        EVENT_SESSION_ENDED
        EVENT_FASTEST_LAP
        EVENT_RETIREMENT
        EVENT_DRS_ENABLED
        EVENT_DRS_DISABLED
        EVENT_TEAM_MATE_IN_PITS
        EVENT_CHEQUERED_FLAG
        EVENT_RACE_WINNER
        EVENT_PENALTY_ISSUED
        EVENT_SPEED_TRAP_TRIGGERED
        EVENT_START_LIGHTS
        EVENT_LIGHTS_OUT
        EVENT_DRIVE_THROUGH_SERVED
        EVENT_STOP_GO_SERVED
        EVENT_FLASHBACK
        EVENT_BUTTON_STATUS
        EVENT_RED_FLAG
        EVENT_OVERTAKE
        EVENT_SAFETY_CAR
        EVENT_COLLISION
    )]
);

our @EXPORT_OK = (@{$EXPORT_TAGS{packet}}, @{$EXPORT_TAGS{event}});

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
