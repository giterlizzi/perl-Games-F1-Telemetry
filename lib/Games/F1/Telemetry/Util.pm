package Games::F1::Telemetry::Util;

use strict;
use warnings;
use utf8;

use List::Util qw(min);

use Exporter 'import';
our @EXPORT_OK = qw(join_time first_items format_time);

sub join_time {
    my ($data, $name) = @_;
    my $ms = $data->{"${name}_ms_part"};
    return undef unless defined $ms;
    return ($data->{"${name}_minutes_part"} // 0) * 60_000 + $ms;
}

sub first_items {
    my ($items, $count) = @_;
    return undef unless defined $items && defined $count;
    return [@{$items}[0 .. min($count, scalar @{$items}) - 1]];
}

sub format_time {
    my $ms      = int((shift // 0) + 0.5) or return '';
    my $hours   = int($ms / 3_600_000);
    my $minutes = int($ms / 60_000) % 60;
    my $seconds = sprintf '%02d.%03d', int($ms / 1000) % 60, $ms % 1000;
    return $hours ? sprintf('%d:%02d:%s', $hours, $minutes, $seconds) : "$minutes:$seconds";
}

1;

=encoding utf-8

=head1 NAME

Games::F1::Telemetry::Util - Utility functions

=head1 SYNOPSIS

    use v5.16;
    use Games::F1::Telemetry::Util qw(format_time);

    say format_time(96_115);       # 1:36.115
    say format_time(3_723_456);    # 1:02:03.456

=head1 DESCRIPTION

Nothing is exported by default.

=head2 FUNCTIONS

=over

=item format_time($milliseconds)

Return a time as text, with the hours only if needed. The milliseconds are rounded.
Return an empty string for C<0> or C<undef>, which mean that there is no time.

=item join_time($data, $name)

Return in milliseconds a time that the game splits in two fields: C<${name}_ms_part>
and C<${name}_minutes_part>. Return C<undef> if the first is missing. Used by methods
such as C<sector1_time_in_ms>.

=item first_items($items, $count)

Return an array reference with the first C<$count> items of an array reference,
C<undef> if one of the two is missing. Used by methods such as
C<active_marshal_zones>.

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
