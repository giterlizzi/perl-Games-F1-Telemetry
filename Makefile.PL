#!perl

use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME               => 'Games::F1::Telemetry',
    AUTHOR             => q{Giuseppe Di Terlizzi <gdt@cpan.org>},
    VERSION_FROM       => 'lib/Games/F1/Telemetry.pm',
    ABSTRACT_FROM      => 'lib/Games/F1/Telemetry.pm',
    LICENSE            => 'artistic_2',
    EXE_FILES          => [],
    MIN_PERL_VERSION   => 5.016,
    PL_FILES           => {},
    CONFIGURE_REQUIRES => {'ExtUtils::MakeMaker' => '0'},
    TEST_REQUIRES      => {'Test::More'          => '0'},
    PREREQ_PM          => {'IO::Socket::INET'    => '0', 'List::Util' => '1.45'},
    META_MERGE         => {
        'meta-spec' => {version => 2},
        'resources' => {
            bugtracker => {web => 'https://github.com/giterlizzi/perl-Games-F1-Telemetry/issues'},
            repository => {
                type => 'git',
                url  => 'git://github.com/giterlizzi/perl-Games-F1-Telemetry',
                web  => 'https://github.com/giterlizzi/perl-Games-F1-Telemetry'
            },
        },
        x_purl => 'pkg:cpan/Games-F1-Telemetry'
    },
    dist  => {COMPRESS => 'gzip -9f', SUFFIX => 'gz'},
    clean => {FILES    => 'Games-F1-Telemetry-*'},
);
