#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

# Sample text containing an email address
my $text = "Please contact us at support\@example.com for assistance.";

# Regular expression to match an email address
# It looks for:
# - One or more word characters, dots, hyphens, or underscores before the @
# - The literal @ symbol
# - One or more word characters, dots, or hyphens after the @
my $email_regex = qr/\b[\w\.\-_]+@[\w\-_]+(?:\.[\w\-_]+)+\b/;

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

# Print the found emails
if (@emails) {
    print "Found email addresses:\n";
    foreach my $email (@emails) {
        print "  - $email\n";
    }
} else {
    print "No email addresses found.\n";
}
