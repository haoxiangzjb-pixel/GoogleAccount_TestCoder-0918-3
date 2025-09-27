#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach john.doe+newsletter\@personal-site.net.";

# Regular expression to find emails
# [\w\.\-]+ : matches the username part (alphanumeric, dots, hyphens)
# @ : matches the literal @ symbol
# [\w\-]+ : matches the domain name part (alphanumeric, hyphens)
# (\.[\w\-]+)+ : matches one or more groups of a dot followed by alphanumeric/ hyphen parts (like .com, .org, .net, .co.uk)
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)+/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "  - $email\n";
}

# Write the results to a file with a random name
my $random_filename = "found_emails_" . int(rand(10000)) . ".txt";
open my $fh, '>', $random_filename or die "Could not open file '$random_filename' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;
print "\nEmails saved to '$random_filename'.\n";