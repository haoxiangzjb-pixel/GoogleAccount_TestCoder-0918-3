#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: @.com, another valid one: admin\@sub.domain.co.uk";

# Final Regular expression breakdown:
# \b              : Word boundary to ensure we match complete addresses.
# [\w\.\-]+       : Matches one or more word characters (letters, digits, underscore), dots, or hyphens for the local part.
# @               : Matches the literal '@' symbol.
# (               : Start of a non-capturing group to match the domain.
#   [\w\-]+       : Matches one or more word characters or hyphens for a domain part.
#   \.            : Matches the literal dot separator.
# )+              : The group (domain part + dot) must occur one or more times.
# [\w\-]+         : Matches the final domain part (TLD).
# \b              : Word boundary at the end.
# The parentheses in the regex are non-capturing (?:...), so the full match is the email.
my @emails = $text =~ /\b[\w\.\-]+@(?:[\w\-]+\.)+[\w\-]+\b/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "  $email\n";
}
