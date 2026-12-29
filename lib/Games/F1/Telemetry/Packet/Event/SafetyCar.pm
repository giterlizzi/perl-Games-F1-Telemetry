package Games::F1::Telemetry::Packet::Event::SafetyCar;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%SAFETY_CAR_STATUS);

# SCAR

define_fields(
    {name => 'safety_car_type', type => 'C', enum => \%SAFETY_CAR_STATUS},
    {
        name => 'event_type',
        type => 'C',
        enum => {0 => 'deployed', 1 => 'returning', 2 => 'returned', 3 => 'resume_race'}
    }
);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::SafetyCar - Details of the "SafetyCar" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(safety_car => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->safety_car_type;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::SafetyCar> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::SafetyCar> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->safety_car_type

Type of safety car.

Type: uint8.

Values:

=over

=item * C<0>, none

=item * C<1>, full

=item * C<2>, virtual

=item * C<3>, formation_lap

=back

=item $details->safety_car_type_name

Return the name of the C<safety_car_type> value.

=item $details->event_type

What the safety car is doing.

Type: uint8.

Values:

=over

=item * C<0>, deployed

=item * C<1>, returning

=item * C<2>, returned

=item * C<3>, resume_race

=back

=item $details->event_type_name

Return the name of the C<event_type> value.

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
