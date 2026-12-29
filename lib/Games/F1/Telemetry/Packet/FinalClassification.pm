package Games::F1::Telemetry::Packet::FinalClassification;

use strict;
use warnings;
use utf8;
use Carp       ();
use List::Util qw(min);

use parent 'Games::F1::Telemetry::Packet::Cars';

use Games::F1::Telemetry::Packet::Cars;
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Constants qw(:packet);
use Games::F1::Telemetry::Packet::FinalClassification::Car;

sub id   {PACKET_FINAL_CLASSIFICATION}
sub type {'final_classification'}

define_fields({name => 'num_cars', type => 'C'}, cars_field('Games::F1::Telemetry::Packet::FinalClassification::Car'));

sub active_car_indexes {
    my $self = shift;
    return 0 .. min($self->num_cars, scalar @{$self->cars}) - 1;
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::FinalClassification - Final classification packet

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(final_classification => sub {
        my ($packet) = @_;
        say $_->position for @{$packet->cars};
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::FinalClassification> is the packet with the
final classification of all the cars.

=head2 METHODS

L<Games::F1::Telemetry::Packet::FinalClassification> inherits all methods from
L<Games::F1::Telemetry::Packet::Cars> and implements the following new ones.

=over

=item $packet->num_cars

Number of cars in the final classification.

Type: uint8.

=item $packet->cars

One item for each car, in the order of the car indexes.

Array of L<Games::F1::Telemetry::Packet::FinalClassification::Car>: 22 items
until the 2025 format, 24 items since the 2026 format.

=item $packet->active_car_indexes

Return the list of the indexes in C<cars> used by a car.

=item $packet->id

Return the packet id, C<8>.

=item $packet->type

Return the packet type, C<final_classification>.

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
