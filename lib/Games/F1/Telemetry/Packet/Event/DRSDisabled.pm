package Games::F1::Telemetry::Packet::Event::DRSDisabled;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# DRSD

define_fields({
    name       => 'reason',
    type       => 'C',
    min_format => 2025,
    enum       => {0 => 'wet_track', 1 => 'safety_car_deployed', 2 => 'red_flag', 3 => 'min_lap_not_reached'}
});

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::DRSDisabled - Details of the "DRSDisabled" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(drs_disabled => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->reason;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::DRSDisabled> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::DRSDisabled> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->reason

Reason why DRS was disabled.

Type: uint8.

Available since the 2025 format, C<undef> in the other formats.

Values:

=over

=item * C<0>, wet_track

=item * C<1>, safety_car_deployed

=item * C<2>, red_flag

=item * C<3>, min_lap_not_reached

=back

=item $details->reason_name

Return the name of the C<reason> value.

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
