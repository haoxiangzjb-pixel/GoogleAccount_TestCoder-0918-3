#!/usr/bin/perl
use strict;
use warnings;

# Sample text with email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more information. 
You can also reach John at john.doe\@mail.com or Mary at mary_smith\@email.co.uk.";

# Regular expression to match email addresses
my $email_regex = qr/[\w._%+-]+@[\w.-]+\.[a-zA-Z]{2,}/;

print "Searching for email addresses...\n";
print "Text: $text\n\n";

# Find all email addresses
while ($text =~ /($email_regex)/g) {
    print "Found email: $1\n";
}

print "\nSearch complete.\n";