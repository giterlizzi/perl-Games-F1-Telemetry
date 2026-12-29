package Games::F1::Telemetry::Header;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields(
    {name => 'packet_format',              type => 'v'},
    {name => 'game_year',                  type => 'C', min_format => 2023},
    {name => 'game_major_version',         type => 'C'},
    {name => 'game_minor_version',         type => 'C'},
    {name => 'packet_version',             type => 'C'},
    {name => 'packet_id',                  type => 'C'},
    {name => 'session_uid',                type => 'Q<', decode => sub {"$_[0]"}},
    {name => 'session_time',               type => 'f<'},
    {name => 'frame_identifier',           type => 'V'},
    {name => 'overall_frame_identifier',   type => 'V', min_format => 2023},
    {name => 'player_car_index',           type => 'C'},
    {name => 'secondary_player_car_index', type => 'C'}
);

sub size { shift->{_layout}{size} }

sub game_version { sprintf '%d.%02d', $_[0]->game_major_version, $_[0]->game_minor_version }

sub has_valid_time { $_[0]->session_time >= 0 && $_[0]->session_time < 1e6 ? 1 : 0 }

sub parse {
    my ($class, $buffer) = @_;
    Carp::croak 'Buffer too small' if length $buffer < 2;

    my $format = unpack 'v', $buffer;
    Carp::croak "Unsupported packet format ($format)" if $format < 2022 || $format > 2026;    # TODO

    my $layout = $class->layout($format);
    Carp::croak 'Buffer too small' if length $buffer < $layout->{size};

    return $class->SUPER::parse($buffer, $layout);
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Header - Header of a telemetry packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(packet => sub {
        my ($packet) = @_;
        my $header = $packet->header;
        say $header->packet_format;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Header> is the header of every telemetry packet.

=head2 METHODS

L<Games::F1::Telemetry::Header> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $header->packet_format

Format of the packet, from 2022 to 2026.

Type: uint16.

=item $header->game_year

Last two digits of the game year, such as C<24>.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $header->game_major_version

Game major version - "X.00".

Type: uint8.

=item $header->game_minor_version

Game minor version - "1.XX".

Type: uint8.

=item $header->packet_version

Version of this packet type.

Type: uint8.

=item $header->packet_id

Identifier for the packet type.

Type: uint8.

=item $header->session_uid

Unique identifier for the session, as a string.

Type: uint64.

=item $header->session_time

Session timestamp.

Type: float.

=item $header->frame_identifier

Identifier for the frame the data was retrieved on.

Type: uint32.

=item $header->overall_frame_identifier

Overall identifier for the frame the data was retrieved on, doesn't go back
after flashbacks.

Type: uint32.

Available since the 2023 format, C<undef> in the other formats.

=item $header->player_car_index

Index of player's car in the array.

Type: uint8.

=item $header->secondary_player_car_index

Index of secondary player's car in the array (splitscreen) - 255 if no second
player.

Type: uint8.

=item $header->game_version

Return the version of the game, such as C<1.21>.

=item $header->has_valid_time

Return C<1> if C<session_time> can be used, C<0> otherwise. At the end of a
session the game can send the largest float instead of the time.

=item $header->size

Return the size of the header in bytes.

=item Games::F1::Telemetry::Header->parse($datagram)

Decode the header at the start of a datagram. Croak if the format is not
supported or the datagram is too short.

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
