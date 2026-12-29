package Games::F1::Telemetry::Packet::Event;

use strict;
use warnings;
use utf8;
use Carp ();

use Games::F1::Telemetry::Constants qw(:event :packet);

my %DETAILS_CLASS = (
    BUTN => 'Buttons',
    COLL => 'Collision',
    DRSD => 'DRSDisabled',
    DTSV => 'DriveThroughPenaltyServed',
    FLBK => 'Flashback',
    FTLP => 'FastestLap',
    OVTK => 'Overtake',
    PENA => 'Penalty',
    RCWN => 'RaceWinner',
    RTMT => 'Retirement',
    SCAR => 'SafetyCar',
    SGSV => 'StopGoPenaltyServed',
    SPTP => 'SpeedTrap',
    STLG => 'StartLights',
    TMPT => 'TeamMateInPits',
);

for my $class (values %DETAILS_CLASS) {
    $class = __PACKAGE__ . "::$class";
    eval "require $class; 1" or Carp::croak $@;
}

sub id   {PACKET_EVENT}
sub type {'event'}

sub new {
    my ($class, %params) = @_;
    return bless \%params, $class;
}

sub parse {
    my ($class, $header, $body) = @_;

    my $code = substr($body, 0, 4);
    my $details;

    if (my $details_class = $DETAILS_CLASS{$code}) {
        my $layout = $details_class->layout($header->packet_format);
        Carp::croak "Invalid event size ($code)" if length($body) < (4 + $layout->{size});
        $details = $details_class->parse(substr($body, 4), $layout);
    }
    elsif (!exists $EVENT_NAME{$code}) {
        Carp::carp("Unknown event code '$code'");
    }

    return $class->new(header => $header, code => $code, name => $EVENT_NAME{$code}, details => $details);

}

sub header  { shift->{header} }
sub name    { shift->{name} }
sub code    { shift->{code} }
sub details { shift->{details} }

sub TO_JSON {
    my $self = shift;
    return {header => $self->header, code => $self->code, name => $self->name, details => $self->details};
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event - Event packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(event => sub {
        my ($packet) = @_;
        say $packet->name;
        say $packet->details->lap_time if $packet->code eq 'FTLP';
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event> is the packet sent when something happens during
the session. To receive a single event use its type, such as C<fastest_lap>: see
L<Games::F1::Telemetry::Source/EVENTS>.

=head2 METHODS

=over

=item $packet->code

Return the four letter code of the event, such as C<FTLP>.

=item $packet->name

Return the name of the constant for the event, such as C<EVENT_FASTEST_LAP>, C<undef> if
the code is unknown.

=item $packet->details

Return the object with the data of the event, C<undef> for the events without data. The
class depends on the event: see L</EVENTS>.

=item $packet->header

Return the L<Games::F1::Telemetry::Header> of the packet.

=item $packet->id

Return the packet id, C<3>.

=item $packet->type

Return the packet type, C<event>.

=item Games::F1::Telemetry::Packet::Event->new(%params)

Create an event from C<header>, C<code>, C<name> and C<details>. Used by C<parse>.

=item Games::F1::Telemetry::Packet::Event->parse($header, $body)

Decode the body of a packet. Called by L<Games::F1::Telemetry/parse>. Croak if the data of the
event is too short. An unknown code is reported with a warning.

=item $packet->TO_JSON

Return a hash reference with C<header>, C<code>, C<name> and C<details>, for JSON encoders
such as L<JSON::PP> with C<convert_blessed>.

=back

=head2 EVENTS

The code, the type for L<Games::F1::Telemetry::Source/on> and the class of the details of each event:

=over

=item C<BUTN>, C<button_status>

L<Games::F1::Telemetry::Packet::Event::Buttons>

=item C<CHQF>, C<chequered_flag>

No details.

=item C<COLL>, C<collision>

L<Games::F1::Telemetry::Packet::Event::Collision>

=item C<DTSV>, C<drive_through_served>

L<Games::F1::Telemetry::Packet::Event::DriveThroughPenaltyServed>

=item C<DRSD>, C<drs_disabled>

L<Games::F1::Telemetry::Packet::Event::DRSDisabled>

=item C<DRSE>, C<drs_enabled>

No details.

=item C<FTLP>, C<fastest_lap>

L<Games::F1::Telemetry::Packet::Event::FastestLap>

=item C<FLBK>, C<flashback>

L<Games::F1::Telemetry::Packet::Event::Flashback>

=item C<LGOT>, C<lights_out>

No details.

=item C<OVTK>, C<overtake>

L<Games::F1::Telemetry::Packet::Event::Overtake>

=item C<PENA>, C<penalty_issued>

L<Games::F1::Telemetry::Packet::Event::Penalty>

=item C<RCWN>, C<race_winner>

L<Games::F1::Telemetry::Packet::Event::RaceWinner>

=item C<RDFL>, C<red_flag>

No details.

=item C<RTMT>, C<retirement>

L<Games::F1::Telemetry::Packet::Event::Retirement>

=item C<SCAR>, C<safety_car>

L<Games::F1::Telemetry::Packet::Event::SafetyCar>

=item C<SEND>, C<session_ended>

No details.

=item C<SSTA>, C<session_started>

No details.

=item C<SPTP>, C<speed_trap_triggered>

L<Games::F1::Telemetry::Packet::Event::SpeedTrap>

=item C<STLG>, C<start_lights>

L<Games::F1::Telemetry::Packet::Event::StartLights>

=item C<SGSV>, C<stop_go_served>

L<Games::F1::Telemetry::Packet::Event::StopGoPenaltyServed>

=item C<TMPT>, C<team_mate_in_pits>

L<Games::F1::Telemetry::Packet::Event::TeamMateInPits>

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
