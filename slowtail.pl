use strict; use warnings;
my ($path,$limit) = @ARGV; die "usage: perl slowtail.pl <log> <milliseconds>\n" unless defined $limit; open my $fh, '<', $path or die "$path: $!\n"; my %groups;
while (my $line = <$fh>) { next unless $line =~ /duration=(\d+(?:\.\d+)?)ms\s+statement=(.+)$/; my ($ms,$sql) = ($1+0,$2); next unless $ms >= $limit; $sql =~ s/\s+/ /g; $sql =~ s/\b\d+\b/?/g; my $row = $groups{$sql} //= {count=>0,total=>0}; $row->{count}++; $row->{total} += $ms; }
for my $sql (sort keys %groups) { print "slow: $groups{$sql}{count} $groups{$sql}{total}ms $sql\n"; } exit keys(%groups) ? 1 : 0;
