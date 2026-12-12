use strict; use warnings; use Test::More tests => 2;
open my $fh, '>', 'slowtail-test.log' or die $!; print {$fh} "duration=120ms statement=SELECT * FROM t WHERE id=1\nduration=80ms statement=SELECT * FROM t WHERE id=2\n"; close $fh;
my $out = `perl slowtail.pl slowtail-test.log 100`; is($? >> 8, 1, 'slow fails'); like($out, qr/slow: 1 120ms SELECT \* FROM t WHERE id=\?/, 'normalizes'); unlink 'slowtail-test.log';
