package Games::F1::Telemetry::Packet::LobbyInfo;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Util      qw(first_items);
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::LobbyInfo::Player;

sub id   {PACKET_LOBBY_INFO}
sub type {'lobby_info'}

define_fields(
    {name => 'num_players', type => 'C'},
    {
        name       => 'lobby_players',
        struct     => 'Games::F1::Telemetry::Packet::LobbyInfo::Player',
        count      => 22,
        max_format => 2025
    },
    {
        name       => 'lobby_players',
        struct     => 'Games::F1::Telemetry::Packet::LobbyInfo::Player',
        count      => 24,
        min_format => 2026
    }
);

sub active_lobby_players { first_items($_[0]->lobby_players, $_[0]->num_players) }

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::LobbyInfo - Lobby info packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(lobby_info => sub {
        my ($packet) = @_;
        say $packet->num_players;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::LobbyInfo> is the packet with the lobby info.

=head2 METHODS

L<Games::F1::Telemetry::Packet::LobbyInfo> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->num_players

Number of players in the lobby data.

Type: uint8.

=item $packet->lobby_players

Players in the lobby. See C<active_lobby_players>.

Array of L<Games::F1::Telemetry::Packet::LobbyInfo::Player>: 22 items until
the 2025 format, 24 items since the 2026 format.

=item $packet->active_lobby_players

Return an array reference with the first C<num_players> players.

=item $packet->id

Return the packet id, C<9>.

=item $packet->type

Return the packet type, C<lobby_info>.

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
