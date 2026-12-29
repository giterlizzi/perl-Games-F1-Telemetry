package Games::F1::Telemetry::Source::UDP;

use strict;
use warnings;
use utf8;
use v5.16;

use IO::Socket::INET;
use Carp;

use parent 'Games::F1::Telemetry::Source';

sub new {
    my ($class, %params) = @_;
    my $sock = IO::Socket::INET->new(
        Proto     => 'udp',
        LocalPort => $params{port} // 20777,
        LocalAddr => $params{address},
        ReuseAddr => 1,
        Blocking  => 0,
    ) or Carp::croak "socket bind failed: $!";

    return $class->SUPER::new(sock => $sock);
}

sub handle { shift->{sock} }

sub dispatch {
    my ($self, $cb) = @_;
    my $n = 0;

    while (defined $self->{sock}->recv(my $buffer, 2048)) {
        my $packet = $self->parse($buffer) or next;
        $self->emit($packet, $cb);
        $n++;
    }

    return $n;
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Source::UDP - Receive telemetry packets from the game

=head1 SYNOPSIS

    use v5.16;
    use IO::Select;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new(port => 20777);

    $source->on(fastest_lap => sub {
        my ($event) = @_;
        say sprintf 'Fastest lap: car %d, %.3f s', $event->details->vehicle_idx, $event->details->lap_time;
    });

    my $select = IO::Select->new($source->handle);
    $source->dispatch while $select->can_read;


=head1 DESCRIPTION

L<Games::F1::Telemetry::Source::UDP> receives the packets on a UDP socket.

In the telemetry settings of the game, turn on UDP telemetry and set the IP address
of the computer running the script and the same port.

=head2 METHODS

L<Games::F1::Telemetry::Source::UDP> inherits all methods from
L<Games::F1::Telemetry::Source> and implements the following new ones.

=over

=item Games::F1::Telemetry::Source::UDP->new(%params)

Open the socket. Croak if the port is not available.

=over

=item * C<port>, local port (default: C<20777>)

=item * C<address>, local address (default: all the interfaces)

=back

=item $source->dispatch($callback)

Read all the packets waiting on the socket, call the callbacks and return the number
of packets read. It does not wait: with no packets it returns C<0>.

The optional C<$callback> is called for each packet.

=item $source->handle

Return the L<IO::Socket::INET> socket, to wait for packets with L<IO::Select> or an
event loop. With L<Mojo::IOLoop>:

    my $reactor = Mojo::IOLoop->singleton->reactor;
    $reactor->io($source->handle => sub { $source->dispatch });
    $reactor->watch($source->handle, 1, 0);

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
