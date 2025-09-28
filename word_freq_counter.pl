#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open my $fh, '<', $filename or die "Cannot open file '$filename': $!";

my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # Words are defined as sequences of alphanumeric characters and apostrophes
    my @words = map { lc $_ } $line =~ /[\w']+/g;

    # Count each word
    foreach my $word (@words) {
        $word_count{$word}++;
    }
}

# Close the file handle
close $fh;

# Print the word counts, sorted alphabetically
print "Word frequencies in '$filename':\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}
