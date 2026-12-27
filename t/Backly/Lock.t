#!/usr/bin/env perl

use strict;
use warnings;

use File::Temp qw(tempdir);
use Test::More;
use Backly::Snapshot qw(lock_service);

my $root = tempdir(CLEANUP => 1);

{
	my $lock = lock_service("$root/one");
	ok(-d "$root/one", 'first run creates the service directory');

	eval { lock_service("$root/one") };
	like($@, qr/Backup already running/, 'a second run on the same directory is rejected');

	my $other = lock_service("$root/two");
	ok($other, 'different services can run in parallel');
}

ok(lock_service("$root/one"), 'leaving scope releases the lock');
done_testing();
