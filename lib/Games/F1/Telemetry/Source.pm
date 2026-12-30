package Games::F1::Telemetry::Source;

use strict;
use warnings;
use utf8;
use Carp ();

use Games::F1::Telemetry;
use Games::F1::Telemetry::Constants qw(:packet :event);

my %EVENT = map { $_ => lc($EVENT_NAME{$_} =~ s/^EVENT_//r) } keys %EVENT_NAME;
my %TYPE  = map { $_ => 1 } keys %PACKET_ID, values %EVENT, qw(raw packet session_change error);

sub new {
    my ($class, %params) = @_;
    return bless {%params, parser => Games::F1::Telemetry->new, cb => {}, session_uid => 0}, $class;
}

sub on {
    my ($self, $type, $cb) = @_;
    Carp::croak("Unknown packet type '$type'") unless exists $TYPE{$type};

    push @{$self->{cb}{$type}}, $cb;
    return $self;
}

sub on_change {
    my ($self, $type, $value, $cb) = @_;
    Carp::croak("Unknown packet type '$type'") unless exists $PACKET_ID{$type};

    my ($uid, $last) = (0);

    return $self->on(
        $type => sub {
            my $packet  = shift;
            my $session = $packet->header->session_uid or return;
            my $new     = $value->($packet) // return;
            my $old     = $session eq $uid ? $last : undef;
            return if defined $old && $old eq $new;

            ($uid, $last) = ($session, $new);
            $cb->($new, $old, $packet);
        }
    );
}

sub parse {
    my ($self, $datagram) = @_;

    for my $cb ($self->_callbacks('raw')) {
        $self->_call(undef, $cb, $datagram);
    }

    return $self->_call(undef, sub { $self->{parser}->parse($datagram) });
}

sub emit {
    my ($self, $packet, $cb) = @_;
    my $uid = $packet->header->session_uid;

    if ($uid && $uid ne $self->{session_uid}) {
        $self->{session_uid} = $uid;

        for my $callback ($self->_callbacks('session_change')) {
            $self->_call($packet, $callback, $uid, $packet);
        }
    }

    my $event = $packet->type eq 'event' ? $EVENT{$packet->code} : undef;

    for my $callback ($cb // (), $self->_callbacks($packet->type, $event // (), 'packet')) {
        $self->_call($packet, $callback, $packet);
    }

    return $self;
}

sub dispatch {
    my $self = shift;
    Carp::croak(sprintf "%s must implement 'dispatch'", ref $self || $self);
}

sub _callbacks {
    my ($self, @types) = @_;
    return map { @{$self->{cb}{$_} // []} } @types;
}

sub _call {
    my ($self, $packet, $cb, @args) = @_;
    my @handlers = $self->_callbacks('error');
    return scalar $cb->(@args) unless @handlers;

    my $result;
    return $result if eval { $result = $cb->(@args); 1 };

    my $error = $@;

    for my $handler (@handlers) {
        $handler->($error, $packet);
    }

    return undef;
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Source - Base class for telemetry sources

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session_change => sub {
        my ($uid, $packet) = @_;
        say "New session: $uid";
    });

    $source->on_change(
        car_status => sub { $_[0]->player->visual_tyre_compound_name },
        sub { my ($new, $old, $packet) = @_; say "Tyres: $new" }
    );

    $source->on(error => sub { my ($error, $packet) = @_; warn $error });


=head1 DESCRIPTION

L<Games::F1::Telemetry::Source> decodes datagrams and calls the callbacks
registered for them. It does not read any data itself: use
L<Games::F1::Telemetry::Source::UDP>, or write a subclass (see L</SUBCLASSING>).

=head2 METHODS

=over

=item $source->on($type => $callback)

Register a callback. C<$type> is one of:

=over

=item * a packet type, such as C<lap_data> (see L<Games::F1::Telemetry/PACKETS>)

=item * an event (see L</EVENTS>)

=item * C<packet>, for every packet

=item * C<raw>, for every datagram, before it is decoded. The callback receives the
original bytes, even if they are not a valid packet

=item * C<session_change>, when a packet has a different session UID from the
previous ones. The callback receives the new UID and the packet

=item * C<error> (see L</ERRORS>)

=back

The callback receives the packet, except where noted. More callbacks can be
registered for the same type: they are called in order of registration.

For each datagram, C<raw> callbacks run first, then C<session_change>, then those
for the packet type, the event and C<packet>.

Return the source. Croak if the type is unknown.

=item $source->on_change($type => $value, $callback)

Call C<$callback> when a value changes. C<$value> is a function that receives each
packet of the given type and returns the value to watch, compared as a string.
C<$callback> receives the new value, the old one and the packet.

The first value of each session counts as a change, with C<undef> as the old value.
Undefined values and packets without a session UID are ignored.

Only packet types are accepted. Return the source.

=item $source->dispatch

Read the available packets and call the callbacks. Implemented by the subclasses.

=item $source->parse($datagram)

Call the C<raw> callbacks and decode a datagram, like L<Games::F1::Telemetry/parse>.
The other callbacks are called by C<emit>. Decoding errors go to the C<error> callbacks, if any.

=item $source->emit($packet, $callback)

Call the callbacks for a packet. The optional C<$callback> is called for this
packet before those registered with C<on>, but after C<session_change>.
Return the source.

=back

=head2 EVENTS

These types select a single event of the C<event> packet:

=over

=item * C<button_status>

=item * C<chequered_flag>

=item * C<collision>

=item * C<drive_through_served>

=item * C<drs_disabled>

=item * C<drs_enabled>

=item * C<fastest_lap>

=item * C<flashback>

=item * C<lights_out>

=item * C<overtake>

=item * C<penalty_issued>

=item * C<race_winner>

=item * C<red_flag>

=item * C<retirement>

=item * C<safety_car>

=item * C<session_ended>

=item * C<session_started>

=item * C<speed_trap_triggered>

=item * C<start_lights>

=item * C<stop_go_served>

=item * C<team_mate_in_pits>

=back

The callback receives the L<Games::F1::Telemetry::Packet::Event> packet; the data
of the event is in C<< $packet->details >>, C<undef> for the events without data.

=head2 ERRORS

Without C<error> callbacks, a datagram that cannot be decoded or a callback that
dies stops C<dispatch> with an exception.

With at least one, the error is passed to the C<error> callbacks and the source
goes on with the next callback or packet. They receive the error and the packet,
C<undef> if the datagram was not decoded or the callback is a C<raw> one. An C<error> callback that dies is not
caught.


=head1 SUBCLASSING

A subclass implements C<dispatch>, which gets the datagrams and passes them to
C<parse> and C<emit>. This one reads them from an array:

    package My::Source;

    use parent 'Games::F1::Telemetry::Source';

    sub dispatch {
        my ($self, $callback) = @_;

        while (defined(my $datagram = shift @{$self->{datagrams}})) {
            my $packet = $self->parse($datagram) or next;
            $self->emit($packet, $callback);
        }
    }

    my $source = My::Source->new(datagrams => \@datagrams);

The parameters of C<new> become keys of the object. The keys C<parser>, C<cb> and
C<session_uid> are reserved.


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
