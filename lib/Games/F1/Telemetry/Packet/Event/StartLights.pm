package Games::F1::Telemetry::Packet::Event::StartLights;

use strict;
use warnings;
use utf8;

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

# STLG

define_fields({name => 'num_lights', type => 'C'},);

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::StartLights - Details of the "StartLights" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(start_lights => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->num_lights;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::StartLights> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::StartLights> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->num_lights

Number of lights showing.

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
