#!/usr/bin/perl
# Drop DRM master on the given fd:device pairs. Each argument is "fd:device".
use strict;
use warnings;
use Errno qw(EINVAL);

for my $arg (@ARGV) {
  my ($fd, $device) = split(/:/, $arg, 2);
  open(my $fh, "<&=", int($fd)) or die "cannot access fd $fd for $device: $!\n";
  if (ioctl($fh, 0x641F, 0)) {
    print "$device had no DRM master, so its opening made one; dropped it\n";
  } elsif ($! != EINVAL) {
    die "cannot drop DRM master of $device: $!\n";
  }
}
