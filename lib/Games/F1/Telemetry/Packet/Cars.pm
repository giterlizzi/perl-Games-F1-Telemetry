package Games::F1::Telemetry::Packet::Cars;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Packet';

use Exporter 'import';
our @EXPORT = qw(cars_field);

sub cars_field {
    my $car_class = shift;
    return (
        {name => 'cars', struct => $car_class, count => 22, max_format => 2025},
        {name => 'cars', struct => $car_class, count => 24, min_format => 2026}
    );
}

sub car {
    my ($self, $idx) = @_;
    Carp::croak('Invalid vehicle index') unless defined $idx && $idx =~ /^\d+$/ && $idx < @{$self->{cars}};
    return $self->{cars}[$idx];
}

sub player {
    my $self = shift;
    my $idx  = $self->header->player_car_index;
    return if $idx == 255;
    return $self->car($idx);
}

sub secondary_player {
    my $self = shift;
    my $idx  = $self->header->secondary_player_car_index;
    return if $idx == 255;
    return $self->car($idx);
}

sub TO_JSON {
    my $self = shift;
    return {
        %{$self->SUPER::TO_JSON},
        player           => scalar $self->player,
        secondary_player => scalar $self->secondary_player,
    };
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Cars - Base class for packets with data of all the cars

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(lap_data => sub {
        my ($packet) = @_;
        my $car = $packet->player or return;
        say $car->current_lap_num;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Cars> is the base class of the packets with a C<cars>
field, which has one item for each car. The index of a car is the same in all the
packets of a session.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Cars> inherits all methods from
L<Games::F1::Telemetry::Packet> and implements the following new ones.

=over

=item $packet->car($index)

Return the data of a car. Croak if the index is not valid.

=item $packet->player

Return the data of the player's car, C<undef> if there is none.

=item $packet->secondary_player

Return the data of the secondary player's car in splitscreen, C<undef> if there is
none.

=item $packet->TO_JSON

Like L<Games::F1::Telemetry::Packet>, with the C<player> and C<secondary_player> data
added.

=back

=head2 FUNCTIONS

=over

=item cars_field($class)

Return the definition of the C<cars> field for C<define_fields>, with C<$class> as the
class of each item: 22 items until the 2025 format, 24 since the 2026 format.
Exported by default, for the packet classes.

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
