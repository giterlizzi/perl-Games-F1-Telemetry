package Games::F1::Telemetry::Packet;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Struct';

sub id {
    my $self = shift // __PACKAGE__;
    Carp::croak(sprintf "%s must implement 'id'", ref $self || $self);
}

sub type {
    my $self = shift // __PACKAGE__;
    Carp::croak(sprintf "%s must implement 'type'", ref $self || $self);
}

sub parse {
    my ($class, $header, $body) = @_;

    my $layout = $class->layout($header->packet_format);
    Carp::croak sprintf('Invalid %s size', $class->type) if length $body != $layout->{size};

    my $self = $class->SUPER::parse($body, $layout);
    $self->{header} = $header;
    return $self;
}

sub header { shift->{header} }

sub TO_JSON {
    my $self = shift;
    return {%{$self->SUPER::TO_JSON}, header => $self->header};
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet - Base class for telemetry packets

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(packet => sub {
        my ($packet) = @_;
        say $packet->type, ' ', $packet->header->session_time;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet> is the base class of the packets returned by
L<Games::F1::Telemetry/parse>, except L<Games::F1::Telemetry::Packet::Event>, which has the same
C<id>, C<type> and C<header> methods.

=head2 METHODS

L<Games::F1::Telemetry::Packet> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $packet->id

Return the packet id. The ids are listed in L<Games::F1::Telemetry/PACKETS>.

=item $packet->type

Return the packet type, such as C<lap_data>.

=item $packet->header

Return the L<Games::F1::Telemetry::Header> of the packet.

=item Games::F1::Telemetry::Packet->parse($header, $body)

Decode the body of a packet. Called by L<Games::F1::Telemetry/parse> on the class of the
packet. Croak if the size of the body is wrong for the format in the header.

=item $packet->TO_JSON

Return a hash reference with the fields and the header, for JSON encoders such as
L<JSON::PP> with C<convert_blessed>.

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
