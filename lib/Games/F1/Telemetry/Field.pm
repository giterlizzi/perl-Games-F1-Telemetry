package Games::F1::Telemetry::Field;

use strict;
use warnings;
use utf8;
use Carp ();

sub new {
    my ($class, %params) = @_;

    my $name = $params{name} // Carp::croak "Missing 'name'";

    if (defined $params{struct}) {
        Carp::croak "'$name' needs 'count'" unless defined $params{count};
        Carp::croak "'$name' has both 'type' and 'struct'" if defined $params{type};
    }
    elsif (!defined $params{type}) {
        Carp::croak "Missing 'type'";
    }

    if (defined $params{decode} && ref $params{decode} ne 'CODE') {
        Carp::croak "$class: 'decode' of '$name' must be a CODE reference";
    }

    if (defined $params{decode} && defined $params{enum}) {
        Carp::croak "$class: '$name' has both 'enum' and 'decode'";
    }

    return bless \%params, $class;
}

sub name        { shift->{name} }
sub type        { shift->{type} }
sub struct      { shift->{struct} }
sub count       { shift->{count} }
sub label       { shift->{label} }
sub description { shift->{description} }
sub enum        { shift->{enum} }
sub decode      { shift->{decode} }
sub min_format  { shift->{min_format} }
sub max_format  { shift->{max_format} }
sub unit        { shift->{unit} }

sub template {
    my ($self, $format) = @_;

    my $type = defined $self->{struct} ? 'a' . $self->{struct}->layout($format)->{size} : $self->{type};
    return defined $self->{count} ? "($type)$self->{count}" : $type;
}

sub available_in {
    my ($self, $format) = @_;
    return (!defined $self->{min_format} || $format >= $self->{min_format})
        && (!defined $self->{max_format} || $format <= $self->{max_format});
}

sub TO_JSON {
    my $self = shift;
    my @KEYS = qw(name type struct count label description enum min_format max_format unit);
    return {map { $_ => $self->{$_} } grep { defined $self->{$_} } @KEYS};
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Field - Definition of a field

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Packet::CarTelemetry::Car;

    my $class = 'Games::F1::Telemetry::Packet::CarTelemetry::Car';
    say $_->name, ' ', $_->type for $class->field_list(2024);

=head1 DESCRIPTION

L<Games::F1::Telemetry::Field> describes a field of a structure. The objects are created by
C<define_fields> and returned by C<field_list> and C<field_info>: see
L<Games::F1::Telemetry::Struct>.

=head2 METHODS

=over

=item Games::F1::Telemetry::Field->new(%params)

Create a field. Croak if the parameters are not valid.

=over

=item * C<name>, name of the field (required)

=item * C<type>, template for L<perlfunc/pack>

=item * C<struct>, class of the items, instead of C<type>. It requires C<count>

=item * C<count>, number of items of an array

=item * C<enum>, hash reference with the names of the values

=item * C<decode>, function that receives the value and returns the one to store. It cannot be
used with C<enum>

=item * C<min_format> and C<max_format>, first and last format with the field

=item * C<unit>, C<label> and C<description>, information about the field

=back

=item $field->name

=item $field->type

=item $field->struct

=item $field->count

=item $field->enum

=item $field->decode

=item $field->min_format

=item $field->max_format

=item $field->unit

=item $field->label

=item $field->description

Return the parameter with the same name, C<undef> if not set.

=item $field->available_in($format)

Return true if the field exists in a format.

=item $field->template($format)

Return the C<unpack> template of the field.

=item $field->TO_JSON

Return a hash reference with the parameters that are set, except C<decode>, for JSON
encoders such as L<JSON::PP> with C<convert_blessed>.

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
