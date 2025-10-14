#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: @.com, another valid one: admin\@sub.domain.co.uk";

# Regular expression breakdown:
# [\w\.\-]+ : Matches one or more word characters (letters, digits, underscore), dots, or hyphens for the local part.
# @         : Matches the literal '@' symbol.
# [\w\-]+   : Matches one or more word characters or hyphens for the domain name.
# \.        : Matches the literal dot before the TLD.
# [\w\-]+   : Matches one or more word characters or hyphens for the TLD.
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "  $email\n";
}
