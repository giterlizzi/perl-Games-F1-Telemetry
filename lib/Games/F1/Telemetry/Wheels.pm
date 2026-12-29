package Games::F1::Telemetry::Wheels;

use strict;
use warnings;
use utf8;

use List::Util ();

use Exporter 'import';
our @EXPORT_OK = qw(wheels);

sub wheels { return bless [@{$_[0]}], __PACKAGE__ }

sub rear_left   { shift->[0] }
sub rear_right  { shift->[1] }
sub front_left  { shift->[2] }
sub front_right { shift->[3] }

sub RL { shift->[0] }
sub RR { shift->[1] }
sub FL { shift->[2] }
sub FR { shift->[3] }

sub max     { List::Util::max(@{$_[0]}) }
sub average { List::Util::sum(@{$_[0]}) / @{$_[0]} }

sub TO_JSON { return [@{$_[0]}] }

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Wheels - Values of the four wheels

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(car_telemetry => sub {
        my ($packet) = @_;
        my $car   = $packet->player or return;
        my $tyres = $car->tyres_surface_temperature;
        say 'Front left: ', $tyres->front_left, ', hottest: ', $tyres->max;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Wheels> holds the values of the fields with one value for each
wheel. It is an array reference in the order used by the game: rear left, rear right,
front left, front right.

=head2 METHODS

=over

=item $wheels->rear_left

=item $wheels->rear_right

=item $wheels->front_left

=item $wheels->front_right

Return the value of a wheel.

=item $wheels->RL

=item $wheels->RR

=item $wheels->FL

=item $wheels->FR

Short names of the methods above.

=item $wheels->max

Return the highest value.

=item $wheels->average

Return the average of the four values.

=item $wheels->TO_JSON

Return the values as a plain array reference, for JSON encoders such as L<JSON::PP> with
C<convert_blessed>.

=back

=head2 FUNCTIONS

=over

=item wheels($values)

Create an object from an array reference. Exported on request, to be used as C<decode> in
the definition of a field: see L<Games::F1::Telemetry::Struct>.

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
