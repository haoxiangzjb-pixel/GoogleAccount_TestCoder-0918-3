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

# Hash to store word counts
my %word_count;

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

while (my $line = <$fh>) {
    chomp $line;
    # Split the line into words based on whitespace
    my @words = split /\s+/, $line;
    # Increment the count for each word
    $word_count{$_}++ for @words;
}

close($fh);

# Print the word counts
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}
