package Games::F1::Telemetry::Packet::TimeTrial;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::TimeTrial::DataSet;

sub id   {PACKET_TIME_TRIAL}
sub type {'time_trial'}

my %DATA_SET = (
    struct     => 'Games::F1::Telemetry::Packet::TimeTrial::DataSet',
    count      => 1,
    decode     => sub { $_[0][0] },
    min_format => 2024
);

define_fields(
    {name => 'player_session_best_data_set', %DATA_SET},
    {name => 'personal_best_data_set',       %DATA_SET},
    {name => 'rival_data_set',               %DATA_SET}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::TimeTrial - Time trial packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(time_trial => sub {
        my ($packet) = @_;
        say $packet->player_session_best_data_set;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::TimeTrial> is the packet with the time trial.

=head2 METHODS

L<Games::F1::Telemetry::Packet::TimeTrial> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->player_session_best_data_set

Best lap of the player in this session.

L<Games::F1::Telemetry::Packet::TimeTrial::DataSet> object.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->personal_best_data_set

Personal best of the player.

L<Games::F1::Telemetry::Packet::TimeTrial::DataSet> object.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->rival_data_set

Lap of the rival.

L<Games::F1::Telemetry::Packet::TimeTrial::DataSet> object.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<14>.

=item $packet->type

Return the packet type, C<time_trial>.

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
