#!/usr/bin/perl
# Generated log statistics script
# Log file analyzed: /workspace/test.log
# Generated on: Thu Oct 16 06:50:15 2025

use strict;
use warnings;

# Error statistics
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 2;

print "Log Analysis Results for: /workspace/test.log\n";
print "=" x 40 . "\n";
print "Error count: $error_count\n";
print "Warning count: $warning_count\n";
print "Critical count: $critical_count\n";
print "Total issues found: " . ($error_count + $warning_count + $critical_count) . "\n";
print "=" x 40 . "\n";
