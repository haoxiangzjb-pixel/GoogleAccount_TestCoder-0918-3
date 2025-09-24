#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact the team at team\@website.net or admin\@example.org for assistance. Do not send spam to spam\@junk.com.";

# Regular expression to find email addresses
# This regex looks for:
# - One or more word characters, dots, or hyphens ([\w\.\-]+)
# - Followed by an @ symbol
# - Followed by one or more word characters or hyphens ([\w\-]+)
# - Followed by a dot (\.)
# - Followed by one or more word characters or hyphens ([\w\-]+)
my @emails = $text =~ /([\w\.\-]+@[\w\-]+\.[\w\-]+)/g;

print "Found the following email addresses:\n";
foreach my $email (@emails) {
    print " - $email\n";
}

# Save the found emails to a file with a random name
my $random_filename = "emails_found_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmail addresses saved to '$random_filename'.\n";