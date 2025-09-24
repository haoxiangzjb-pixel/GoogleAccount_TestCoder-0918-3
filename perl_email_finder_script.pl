#!/usr/bin/perl
use strict;
use warnings;

# This script demonstrates using a regex to find an email address in a string.
# It defines a sample text, applies a regex, and prints the first found email.

my $sample_text = "Contact us at support\@example.com or sales\@company.org for more info.";

# The regex (\w+@\w+\.\w{2,}) captures an email pattern.
# \w+ : matches one or more word characters (letters, digits, underscore) for the local part.
# @ : matches the literal '@' symbol.
# \w+ : matches one or more word characters for the domain name.
# \. : matches the literal dot before the TLD.
# \w{2,} : matches two or more word characters for the top-level domain (TLD).
if ($sample_text =~ /(\w+@\w+\.\w{2,})/) {
    print "Found email: $1\n";
}

# To find all emails, one would typically use a while loop with the /g (global) flag:
# while ($sample_text =~ /(\w+@\w+\.\w{2,})/g) {
#     print "Found email: $1\n";
# }
