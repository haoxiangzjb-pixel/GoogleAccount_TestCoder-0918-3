#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: @.com, another valid one: admin\@sub.domain.co.uk";

# Improved Regular expression breakdown:
# \b              : Word boundary to ensure we match complete addresses.
# [\w\.\-]+       : Matches one or more word characters (letters, digits, underscore), dots, or hyphens for the local part.
# @               : Matches the literal '@' symbol.
# ([\w\-]+\.)+    : Matches one or more groups of (domain part followed by a dot). This handles sub.domains.
# [\w\-]+         : Matches the final domain part (TLD).
# \b              : Word boundary at the end.
my @emails = $text =~ /\b[\w\.\-]+@([\w\-]+\.)+[\w\-]+\b/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "  $email\n";
}
