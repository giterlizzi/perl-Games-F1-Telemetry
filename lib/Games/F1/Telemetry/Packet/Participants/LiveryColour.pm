package Games::F1::Telemetry::Packet::Participants::LiveryColour;

use strict;
use warnings;
use utf8;
use Encode ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;

define_fields({name => 'red', type => 'C'}, {name => 'green', type => 'C'}, {name => 'blue', type => 'C'});

sub css {
    my $self = shift;
    return sprintf '#%02x%02x%02x', $self->red, $self->green, $self->blue;
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Participants::LiveryColour - Livery colour

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(participants => sub {
        my ($packet) = @_;
        my $livery_colours = $packet->player->livery_colours or return;
        my $livery_colour = $livery_colours->[0];
        say $livery_colour->red;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Participants::LiveryColour> is the livery
colour used by L<Games::F1::Telemetry::Packet::Participants::Car>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Participants::LiveryColour> inherits all
methods from L<Games::F1::Telemetry::Struct> and implements the following new
ones.

=over

=item $livery_colour->red

Red, 0 to 255.

Type: uint8.

=item $livery_colour->green

Green, 0 to 255.

Type: uint8.

=item $livery_colour->blue

Blue, 0 to 255.

Type: uint8.

=item $livery_colour->css

Return the colour in CSS format, such as C<#1e5bc6>.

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
