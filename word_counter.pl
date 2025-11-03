#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to count words in
my $text = "The quick brown fox jumps over the lazy dog. The dog was sleeping under the tree. The fox was quick and clever.";

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
my @words = split(/\s+/, lc($text));

# Remove punctuation and count words
foreach my $word (@words) {
    $word =~ s/[^\w]//g;  # Remove punctuation
    next if $word eq '';   # Skip empty strings
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Saving word counts to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed and saved to $filename\n";

# Print the results to the console as well
print "\nWord counts:\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}