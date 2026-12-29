package Games::F1::Telemetry::Packet::Motion::Car;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

my $normalise = sub { $_[0] / 32767 };
my $g_force   = sub { $_[0] / 1000 };

define_fields(
    {name => 'world_position_x',     type => 'f<', unit       => 'm'},
    {name => 'world_position_y',     type => 'f<', unit       => 'm'},
    {name => 'world_position_z',     type => 'f<', unit       => 'm'},
    {name => 'world_velocity_x',     type => 'f<', unit       => 'm/s'},
    {name => 'world_velocity_y',     type => 'f<', unit       => 'm/s'},
    {name => 'world_velocity_z',     type => 'f<', unit       => 'm/s'},
    {name => 'world_forward_dir_x',  type => 's<', decode     => $normalise},
    {name => 'world_forward_dir_y',  type => 's<', decode     => $normalise},
    {name => 'world_forward_dir_z',  type => 's<', decode     => $normalise},
    {name => 'world_right_dir_x',    type => 's<', decode     => $normalise},
    {name => 'world_right_dir_y',    type => 's<', decode     => $normalise},
    {name => 'world_right_dir_z',    type => 's<', decode     => $normalise},
    {name => 'g_force_lateral',      type => 'f<', max_format => 2025, unit => 'g'},
    {name => 'g_force_lateral',      type => 's<', min_format => 2026, unit => 'g', decode => $g_force},
    {name => 'g_force_longitudinal', type => 'f<', max_format => 2025, unit => 'g'},
    {name => 'g_force_longitudinal', type => 's<', min_format => 2026, unit => 'g', decode => $g_force},
    {name => 'g_force_vertical',     type => 'f<', max_format => 2025, unit => 'g'},
    {name => 'g_force_vertical',     type => 's<', min_format => 2026, unit => 'g', decode => $g_force},
    {name => 'yaw',                  type => 'f<', unit       => 'rad'},
    {name => 'pitch',                type => 'f<', unit       => 'rad'},
    {name => 'roll',                 type => 'f<', unit       => 'rad'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Motion::Car - Motion of a single car

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(motion => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->world_position_x;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Motion::Car> is the motion of a single car in
L<Games::F1::Telemetry::Packet::Motion>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Motion::Car> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $car->world_position_x

Position in world space, x component, in metres.

Unit: m.

Type: float.

=item $car->world_position_y

Position in world space, y component, in metres.

Unit: m.

Type: float.

=item $car->world_position_z

Position in world space, z component, in metres.

Unit: m.

Type: float.

=item $car->world_velocity_x

Velocity in world space, x component, in metres per second.

Unit: m/s.

Type: float.

=item $car->world_velocity_y

Velocity in world space, y component, in metres per second.

Unit: m/s.

Type: float.

=item $car->world_velocity_z

Velocity in world space, z component, in metres per second.

Unit: m/s.

Type: float.

=item $car->world_forward_dir_x

World space forward X direction (normalised).

Type: int16.

=item $car->world_forward_dir_y

World space forward Y direction (normalised).

Type: int16.

=item $car->world_forward_dir_z

World space forward Z direction (normalised).

Type: int16.

=item $car->world_right_dir_x

World space right X direction (normalised).

Type: int16.

=item $car->world_right_dir_y

World space right Y direction (normalised).

Type: int16.

=item $car->world_right_dir_z

World space right Z direction (normalised).

Type: int16.

=item $car->g_force_lateral

Lateral G-Force component (quantised).

Unit: g.

Type: float until the 2025 format, int16 since the 2026 format.

=item $car->g_force_longitudinal

Longitudinal G-Force component (quantised).

Unit: g.

Type: float until the 2025 format, int16 since the 2026 format.

=item $car->g_force_vertical

Vertical G-Force component (quantised).

Unit: g.

Type: float until the 2025 format, int16 since the 2026 format.

=item $car->yaw

Yaw angle in radians.

Unit: rad.

Type: float.

=item $car->pitch

Pitch angle in radians.

Unit: rad.

Type: float.

=item $car->roll

Roll angle in radians.

Unit: rad.

Type: float.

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
