#!/usr/bin/perl
use strict;
use warnings;

my $log_file = '/workspace/sample.log';
my $error_count = 0;

open my $fh, '<', $log_file or die "Cannot open $log_file: $!";

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /ERROR/) {
        $error_count++;
    }
}

close $fh;

print "Total ERROR entries found in $log_file: $error_count\n";

# Optionally, write the result to a new file
my $output_file = '/workspace/error_count_result.txt';
open my $out_fh, '>', $output_file or die "Cannot open $output_file: $!";
print $out_fh "Total ERROR entries found in $log_file: $error_count\n";
close $out_fh;

print "Result also saved to $output_file\n";