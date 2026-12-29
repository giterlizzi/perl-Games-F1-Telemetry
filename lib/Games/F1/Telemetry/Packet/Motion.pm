package Games::F1::Telemetry::Packet::Motion;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Packet::Cars';
use Games::F1::Telemetry::Packet::Cars;
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Wheels    qw(wheels);
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::Motion::Car;

sub id   {PACKET_MOTION}
sub type {'motion'}

define_fields(
    cars_field('Games::F1::Telemetry::Packet::Motion::Car'),
    {name => 'suspension_position',     type => 'f<', max_format => 2022, count => 4, decode => \&wheels},
    {name => 'suspension_velocity',     type => 'f<', max_format => 2022, count => 4, decode => \&wheels},
    {name => 'suspension_acceleration', type => 'f<', max_format => 2022, count => 4, decode => \&wheels},
    {name => 'wheel_speed',             type => 'f<', max_format => 2022, count => 4, decode => \&wheels},
    {name => 'wheel_slip',              type => 'f<', max_format => 2022, count => 4, decode => \&wheels},
    {name => 'local_velocity_x',        type => 'f<', max_format => 2022, unit  => 'm/s'},
    {name => 'local_velocity_y',        type => 'f<', max_format => 2022, unit  => 'm/s'},
    {name => 'local_velocity_z',        type => 'f<', max_format => 2022, unit  => 'm/s'},
    {name => 'angular_velocity_x',      type => 'f<', max_format => 2022, unit  => 'rad/s'},
    {name => 'angular_velocity_y',      type => 'f<', max_format => 2022, unit  => 'rad/s'},
    {name => 'angular_velocity_z',      type => 'f<', max_format => 2022, unit  => 'rad/s'},
    {name => 'angular_acceleration_x',  type => 'f<', max_format => 2022, unit  => 'rad/s2'},
    {name => 'angular_acceleration_y',  type => 'f<', max_format => 2022, unit  => 'rad/s2'},
    {name => 'angular_acceleration_z',  type => 'f<', max_format => 2022, unit  => 'rad/s2'},
    {name => 'front_wheels_angle',      type => 'f<', max_format => 2022, unit  => 'rad'}
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Motion - Motion packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(motion => sub {
        my ($packet) = @_;
        say $_->world_position_x for @{$packet->cars};
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Motion> is the packet with the motion of all
the cars.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Motion> inherits all methods from
L<Games::F1::Telemetry::Packet::Cars> and implements the following new ones.

=over

=item $packet->cars

One item for each car, in the order of the car indexes.

Array of L<Games::F1::Telemetry::Packet::Motion::Car>: 22 items until the 2025
format, 24 items since the 2026 format.

=item $packet->suspension_position

Suspension position.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->suspension_velocity

Suspension velocity.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->suspension_acceleration

Suspension acceleration.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->wheel_speed

Speed of each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->wheel_slip

Slip ratio for each wheel.

Type: float[4].

One value for each wheel: L<Games::F1::Telemetry::Wheels> object.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->local_velocity_x

Velocity in local space, x component.

Unit: m/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->local_velocity_y

Velocity in local space, y component.

Unit: m/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->local_velocity_z

Velocity in local space, z component.

Unit: m/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_velocity_x

Angular velocity, x component.

Unit: rad/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_velocity_y

Angular velocity, y component.

Unit: rad/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_velocity_z

Angular velocity, z component.

Unit: rad/s.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_acceleration_x

Angular acceleration, x component.

Unit: rad/s2.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_acceleration_y

Angular acceleration, y component.

Unit: rad/s2.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->angular_acceleration_z

Angular acceleration, z component.

Unit: rad/s2.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->front_wheels_angle

Angle of the front wheels.

Unit: rad.

Type: float.

Available until the 2022 format, C<undef> in the other formats.

=item $packet->id

Return the packet id, C<0>.

=item $packet->type

Return the packet type, C<motion>.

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
