package Games::F1::Telemetry::Struct;

use strict;
use warnings;
use utf8;
use Carp ();

use List::Util qw(uniq sum0);

use Games::F1::Telemetry::Field;

use Exporter 'import';
our @EXPORT = qw(define_fields);

my %LAYOUT = ();
my %FIELDS = ();

sub define_fields {
    my $class = caller;
    return define_struct($class, @_);
}

sub define_struct {
    my ($class, @fields) = @_;
    $FIELDS{$class} = [map { Games::F1::Telemetry::Field->new(%{$_}) } @fields];
    _build_accessors($class);
    return;
}

sub field_list {
    my ($self, $format) = @_;
    my $layout = ref $self ? $self->{_layout} : $self->layout($format);
    return @{$layout->{fields}};
}

sub field_info {
    my ($self, $name, $format) = @_;
    my ($field) = grep { $_->name eq $name } $self->field_list($format);
    return $field;
}

sub _build_accessors {
    my $class  = shift;
    my @fields = @{$FIELDS{$class}};

    for my $name (uniq map { $_->{name} } @fields) {
        no strict 'refs';
        *{"${class}::${name}"} = sub {
            my $self = shift;
            return $self->{$name};
        };
    }

    for my $name (uniq map { $_->{name} } grep { defined $_->{enum} } @fields) {
        no strict 'refs';
        *{"${class}::${name}_name"} = sub {
            my $self  = shift;
            my $value = $self->{$name};
            return undef unless defined $value;
            return $self->{_layout}{enum}{$name}{$value} // "unknown ($value)";
        };
    }
}

sub layout {
    my ($class, $format) = @_;
    return $LAYOUT{$class}{$format} //= _build_layout($class, $format);
}

sub _build_layout {
    my ($class, $format) = @_;

    my @fields   = grep { $_->available_in($format) } @{$FIELDS{$class}};
    my @names    = map  { $_->{name} } @fields;
    my $template = join ' ', map { $_->template($format) } @fields;
    my $enum     = {map { $_->{name} => $_->{enum} } grep { defined $_->{enum} } @fields};
    my @decode   = grep     { defined $_->{decode} } @fields;
    my $values   = sum0 map { $_->{count} // 1 } @fields;
    my @arrays   = grep     { defined $_->{count} } @fields;
    my @structs  = grep     { defined $_->{struct} } @fields;

    return {
        format   => $format,
        fields   => \@fields,
        names    => \@names,
        template => $template,
        enum     => $enum,
        size     => length(pack $template, (0) x $values),
        arrays   => \@arrays,
        structs  => \@structs,
        decode   => \@decode,
    };
}

sub has_field {
    my ($self, $field) = @_;
    return exists $self->{$field};
}

sub parse {
    my ($class, $raw, $layout) = @_;

    my %self = (_layout => $layout);

    my @values = unpack $layout->{template}, $raw;

    if (@{$layout->{arrays}}) {
        @values = _group_arrays($layout->{fields}, @values);
    }

    @self{@{$layout->{names}}} = @values;

    for my $field (@{$layout->{structs}}) {
        my $name          = $field->{name};
        my $struct        = $field->{struct};
        my $struct_layout = $struct->layout($layout->{format});

        $self{$name} = [map { $struct->parse($_, $struct_layout) } @{$self{$name}}];
    }

    for my $field (@{$layout->{decode}}) {
        my $name = $field->{name};
        $self{$name} = $field->{decode}->($self{$name});
    }

    return bless \%self, $class;
}


sub _group_arrays {
    my ($fields, @values) = @_;
    my @grouped = ();

    for my $field (@{$fields}) {
        if (defined $field->{count}) {
            push @grouped, [splice @values, 0, $field->{count}];
        }
        else {
            push @grouped, shift @values;
        }
    }

    return @grouped;
}

sub TO_JSON {
    my $self = shift;
    return {map { $_ => $self->{$_} } @{$self->{_layout}{names}}};
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Struct - Base class for the structures of a packet

=head1 SYNOPSIS

    package My::Point;

    use parent 'Games::F1::Telemetry::Struct';
    use Games::F1::Telemetry::Struct;

    define_fields(
        {name => 'x',    type => 'f<', unit => 'm'},
        {name => 'y',    type => 'f<', unit => 'm'},
        {name => 'flag', type => 'C', min_format => 2024, enum => {0 => 'off', 1 => 'on'}}
    );

    package main;

    my $point = My::Point->parse(pack('f<2 C', 1.5, 2, 1), My::Point->layout(2024));
    print $point->x, ' ', $point->flag_name, "\n";    # 1.5 on

=head1 DESCRIPTION

L<Games::F1::Telemetry::Struct> is the base class of the header, of the packets and of the
objects they contain. The methods to read the fields are created from their
definitions.

=head2 METHODS

=over

=item $struct->has_field($name)

Return true if the field exists in the format of the packet. If it does not, its method
returns C<undef>.

=item $struct->field_list

=item $class->field_list($format)

Return the list of the fields as L<Games::F1::Telemetry::Field> objects, in the order sent by
the game. On a class the format is required.

=item $struct->field_info($name)

=item $class->field_info($name, $format)

Return the L<Games::F1::Telemetry::Field> object of a field, C<undef> if it does not exist in the
format.

=item $struct->TO_JSON

Return a hash reference with the fields, for JSON encoders such as L<JSON::PP> with
C<convert_blessed>.

=item $class->layout($format)

Return the layout of the structure in a format: a hash reference with its size in bytes
(C<size>) and the data used by C<parse>.

=item $class->parse($data, $layout)

Decode the data and return an object.

=back

=head2 FUNCTIONS

=over

=item define_fields(@fields)

Define the fields of the calling package and create a method for each. Each field is a
hash reference with the parameters of L<Games::F1::Telemetry::Field/new>. A field with C<enum>
also gets a method ending in C<_name>, which returns C<unknown (value)> for the values
without a name.

A field that changes with the format is defined more than once, with C<min_format> and
C<max_format>.

Exported by default.

=item define_struct($class, @fields)

Like C<define_fields>, for another package. Not exported.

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
