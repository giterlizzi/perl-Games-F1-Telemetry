package Games::F1::Telemetry::Packet::Event::Overtake;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# OVTK

define_fields({name => 'overtaking_vehicle_idx', type => 'C'}, {name => 'being_overtaken_vehicle_idx', type => 'C'},);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::Overtake - Details of the "Overtake" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(overtake => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->overtaking_vehicle_idx;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::Overtake> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::Overtake> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->overtaking_vehicle_idx

Vehicle index of the vehicle overtaking.

Type: uint8.

=item $details->being_overtaken_vehicle_idx

Vehicle index of the vehicle being overtaken.

Type: uint8.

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
