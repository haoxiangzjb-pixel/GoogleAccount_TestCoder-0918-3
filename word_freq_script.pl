#!/usr/bin/perl
use strict;
use warnings;

my %word_count;

# Check if a filename is provided as an argument
if (@ARGV != 1) {
    die "Usage: $0 <filename>\n";
}

my $filename = $ARGV[0];

# Open the file for reading
open(my $fh, "<", $filename) or die "Could not open file '$filename': $!";

# Read the file line by line
while (my $line = <$fh>) {
    chomp $line;
    # Split the line into words based on whitespace
    my @words = split /\s+/, $line;

    # Process each word
    for my $word (@words) {
        # Remove non-word characters (punctuation) and convert to lowercase
        $word =~ s/[^\w]//g;
        $word = lc($word);

        # Increment the count for the word if it's not empty
        if ($word) {
            $word_count{$word}++;
        }
    }
}

# Close the file handle
close($fh);

# Print the word counts, sorted alphabetically by word
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}