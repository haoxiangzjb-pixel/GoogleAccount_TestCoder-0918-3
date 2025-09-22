#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. 
Invalid emails like \@invalid.com or test@.com should not match.
Also try john.doe\@mail.uk or admin\@test-site.co.in";

# Regular expression to match email addresses
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

print "Found email addresses:\n";

# Find and print all matching email addresses
while ($text =~ /($email_regex)/g) {
    print "$1\n";
}