#!/usr/bin/perl
use strict;
use warnings;

my $text = "Contact us at support\@example.com or sales\@company.org for more info. Also try admin\@test.net.";
# Fixed regex to capture the full email address using a non-capturing group for the TLD part.
my @emails = $text =~ /[\w\.\-]+\@[\w\-]+(?:\.[\w\-]+)/g;
print "Found emails: @emails\n";
