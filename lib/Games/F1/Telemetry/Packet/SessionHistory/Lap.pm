package Games::F1::Telemetry::Packet::SessionHistory::Lap;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Util qw(join_time);

define_fields(
    {name => 'lap_time_in_ms',            type => 'L<'},
    {name => 'sector1_time_ms_part',      type => 'S<'},
    {name => 'sector1_time_minutes_part', type => 'C', min_format => 2023},
    {name => 'sector2_time_ms_part',      type => 'S<'},
    {name => 'sector2_time_minutes_part', type => 'C', min_format => 2023},
    {name => 'sector3_time_ms_part',      type => 'S<'},
    {name => 'sector3_time_minutes_part', type => 'C', min_format => 2023},
    {name => 'lap_valid_bit_flags',       type => 'C'},
);

sub sector1_time_in_ms { join_time(shift, 'sector1_time') }
sub sector2_time_in_ms { join_time(shift, 'sector2_time') }
sub sector3_time_in_ms { join_time(shift, 'sector3_time') }

sub is_valid { shift->lap_valid_bit_flags & 1 ? 1 : 0 }

sub is_sector_valid {
    my ($self, $sector) = @_;
    Carp::croak('Invalid sector') unless defined $sector && $sector =~ /^[123]$/;
    return $self->lap_valid_bit_flags & 1 << $sector ? 1 : 0;
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::SessionHistory::Lap - Lap

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(session_history => sub {
        my ($packet) = @_;
        my $lap = $packet->lap_history_data->[0];
        say $lap->lap_time_in_ms;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::SessionHistory::Lap> is the lap used by
L<Games::F1::Telemetry::Packet::SessionHistory>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::SessionHistory::Lap> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $lap->lap_time_in_ms

Lap time in milliseconds.

Type: uint32.

=item $lap->sector1_time_ms_part

Sector 1 milliseconds part.

Type: uint16.

=item $lap->sector1_time_minutes_part

Sector 1 whole minute part.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $lap->sector2_time_ms_part

Sector 2 time milliseconds part.

Type: uint16.

=item $lap->sector2_time_minutes_part

Sector 2 whole minute part.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $lap->sector3_time_ms_part

Sector 3 time milliseconds part.

Type: uint16.

=item $lap->sector3_time_minutes_part

Sector 3 whole minute part.

Type: uint8.

Available since the 2023 format, C<undef> in the other formats.

=item $lap->lap_valid_bit_flags

Bit flags: 1 = valid lap, 2, 4 and 8 = valid sector 1, 2 and 3. See
C<is_valid> and C<is_sector_valid>.

Type: uint8.

=item $lap->sector1_time_in_ms

Return the sector 1 time in milliseconds, minutes included.

=item $lap->sector2_time_in_ms

Return the sector 2 time in milliseconds, minutes included.

=item $lap->sector3_time_in_ms

Return the sector 3 time in milliseconds, minutes included.

=item $lap->is_valid

Return C<1> if the lap is valid, C<0> otherwise.

=item $lap->is_sector_valid($sector)

Return C<1> if the sector (1, 2 or 3) is valid, C<0> otherwise.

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
