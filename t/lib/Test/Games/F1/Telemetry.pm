package Test::Games::F1::Telemetry;

use strict;
use warnings;

use Games::F1::Telemetry::Header;

use Exporter 'import';
our @EXPORT_OK = qw(build);

sub build {
    my ($name, $format, %values) = @_;
    my $class = "Games::F1::Telemetry::Packet::$name";
    eval "require $class; 1" or die $@;

    my $pack;
    $pack = sub {
        my ($struct, $prefix, $i) = @_;
        return join '', map {
            my $field = $_;
            my $path  = $prefix . $field->name;
            my $count = $field->count  // 1;
            my $value = $values{$path} // 0;
            defined $field->struct
                ? join('', map { $pack->($field->struct, "$path.", $_) } 0 .. $count - 1)
                : pack($field->template($format), map { ref $value ? $value->($i, $_) : $value } 0 .. $count - 1);
        } $struct->field_list($format);
    };

    my $start  = $format == 2022 ? 'v x4' : 'v x5';
    my $header = Games::F1::Telemetry::Header->parse(pack("$start Q< x20", $format, $values{session_uid} // 0));
    return $class->parse($header, $pack->($class, '', 0));
}

1;
