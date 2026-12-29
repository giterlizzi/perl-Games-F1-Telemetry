package Games::F1::Telemetry::Packet::MotionEx;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Wheels    qw(wheels);
use Games::F1::Telemetry::Constants qw(:packet);

sub id   {PACKET_MOTION_EX}
sub type {'motion_ex'}

define_fields(
    {name => 'suspension_position',        type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'suspension_velocity',        type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'suspension_acceleration',    type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'wheel_speed',                type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'wheel_slip_ratio',           type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'wheel_slip_angle',           type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'wheel_lat_force',            type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'wheel_long_force',           type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'height_of_cog_above_ground', type => 'f<', min_format => 2023},
    {name => 'local_velocity_x',           type => 'f<', min_format => 2023, unit  => 'm/s'},
    {name => 'local_velocity_y',           type => 'f<', min_format => 2023, unit  => 'm/s'},
    {name => 'local_velocity_z',           type => 'f<', min_format => 2023, unit  => 'm/s'},
    {name => 'angular_velocity_x',         type => 'f<', min_format => 2023, unit  => 'rad/s'},
    {name => 'angular_velocity_y',         type => 'f<', min_format => 2023, unit  => 'rad/s'},
    {name => 'angular_velocity_z',         type => 'f<', min_format => 2023, unit  => 'rad/s'},
    {name => 'angular_acceleration_x',     type => 'f<', min_format => 2023, unit  => 'rad/s2'},
    {name => 'angular_acceleration_y',     type => 'f<', min_format => 2023, unit  => 'rad/s2'},
    {name => 'angular_acceleration_z',     type => 'f<', min_format => 2023, unit  => 'rad/s2'},
    {name => 'front_wheels_angle',         type => 'f<', min_format => 2023, unit  => 'rad'},
    {name => 'wheel_vert_force',           type => 'f<', min_format => 2023, count => 4, decode => \&wheels},
    {name => 'front_aero_height',          type => 'f<', min_format => 2024},
    {name => 'rear_aero_height',           type => 'f<', min_format => 2024},
    {name => 'front_roll_angle',           type => 'f<', min_format => 2024},
    {name => 'rear_roll_angle',            type => 'f<', min_format => 2024},
    {name => 'chassis_yaw',                type => 'f<', min_format => 2024, unit => 'rad'},
    {name => 'chassis_pitch',              type => 'f<', min_format => 2025, unit => 'rad'},
    {name => 'wheel_camber',      type => 'f<', min_format => 2025, count => 4, decode => \&wheels, unit => 'rad'},
    {name => 'wheel_camber_gain', type => 'f<', min_format => 2025, count => 4, decode => \&wheels, unit => 'rad'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::MotionEx - Motion ex packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(motion_ex => sub {
        my ($packet) = @_;
        say $packet->height_of_cog_above_ground;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::MotionEx> is the packet with the motion ex.

=head2 METHODS

L<Games::F1::Telemetry::Packet::MotionEx> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->suspension_position

Suspension position.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->suspension_velocity

Suspension velocity.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->suspension_acceleration

Suspension acceleration.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_speed

Speed of each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_slip_ratio

Slip ratio for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_slip_angle

Slip angles for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_lat_force

Lateral forces for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_long_force

Longitudinal forces for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->height_of_cog_above_ground

Height of centre of gravity above ground.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->local_velocity_x

Velocity in local space, x component.

Unit: m/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->local_velocity_y

Velocity in local space, y component.

Unit: m/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->local_velocity_z

Velocity in local space, z component.

Unit: m/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_velocity_x

Angular velocity, x component.

Unit: rad/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_velocity_y

Angular velocity, y component.

Unit: rad/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_velocity_z

Angular velocity, z component.

Unit: rad/s.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_acceleration_x

Angular acceleration, x component.

Unit: rad/s2.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_acceleration_y

Angular acceleration, y component.

Unit: rad/s2.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->angular_acceleration_z

Angular acceleration, z component.

Unit: rad/s2.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->front_wheels_angle

Angle of the front wheels.

Unit: rad.

Type: float.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->wheel_vert_force

Vertical forces for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2023 format, C<undef> in the other formats.

=item $packet->front_aero_height

Front plank edge height above road surface.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->rear_aero_height

Rear plank edge height above road surface.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->front_roll_angle

Roll angle of the front suspension.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->rear_roll_angle

Roll angle of the rear suspension.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->chassis_yaw

Yaw angle of the chassis relative to the direction of motion.

Unit: rad.

Type: float.

Available since the 2024 format, C<undef> in the other formats.

=item $packet->chassis_pitch

Pitch angle of the chassis relative to the direction of motion.

Unit: rad.

Type: float.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->wheel_camber

Camber of each wheel in radians.

Unit: rad.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->wheel_camber_gain

Camber gain for each wheel in radians, difference between active camber and
dynamic camber.

Unit: rad.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available since the 2025 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<13>.

=item $packet->type

Return the packet type, C<motion_ex>.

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
