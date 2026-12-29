package Games::F1::Telemetry::Packet::Event::Buttons;

use strict;
use warnings;
use utf8;
use Carp ();

use parent 'Games::F1::Telemetry::Struct';
use Games::F1::Telemetry::Struct;
use Games::F1::Telemetry::Enums qw(%BUTTON);

# BUTN

my %MASK = reverse %BUTTON;

@MASK{qw(a y b x menu lb rb lt rt)} = @MASK{qw(cross triangle circle square options l1 r1 l2 r2)};

define_fields({name => 'button_status', type => 'V'});

sub is_pressed {
    my ($self, $button) = @_;
    my $mask = $MASK{$button // ''} // Carp::croak('Unknown button');
    return $self->button_status & $mask ? 1 : 0;
}

sub pressed {
    my $self = shift;
    return [map { $BUTTON{$_} } grep { $self->button_status & $_ } sort { $a <=> $b } keys %BUTTON];
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Packet::Event::Buttons - Details of the "Buttons" event

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Source::UDP;

    my $source = Games::F1::Telemetry::Source::UDP->new;

    $source->on(button_status => sub {
        my ($packet) = @_;
        my $details = $packet->details;
        say $details->button_status;
    });

=head1 DESCRIPTION

L<Games::F1::Telemetry::Packet::Event::Buttons> is returned by
L<Games::F1::Telemetry::Packet::Event/details>.

=head2 METHODS

L<Games::F1::Telemetry::Packet::Event::Buttons> inherits all methods from
L<Games::F1::Telemetry::Struct> and implements the following new ones.

=over

=item $details->button_status

Bit flags of the buttons being pressed. See C<pressed>.

Type: uint32.

=item $details->is_pressed($name)

Return C<1> if the button is pressed, C<0> otherwise. Croak if the name is
unknown. The names are those returned by C<pressed>; C<a>, C<b>, C<x>, C<y>,
C<lb>, C<rb>, C<lt>, C<rt> and C<menu> are also accepted.

=item $details->pressed

Return an array reference with the names of the pressed buttons, such as
C<cross>, C<dpad_up> or C<udp_action_1>. All the names are in C<%BUTTON> of
L<Games::F1::Telemetry::Enums>.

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
