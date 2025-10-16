#!/usr/bin/perl
use strict;
use warnings;

# Generated script containing error analysis results
# Log file analyzed: /workspace/sample.log
# Error pattern searched: ERROR
# Total errors found: 5

# Error details:
my @errors = (
    { line => 3, content => "2023-10-16 10:00:03 ERROR Database connection failed" },
    { line => 5, content => "2023-10-16 10:00:05 ERROR Failed to connect to database" },
    { line => 7, content => "2023-10-16 10:00:07 ERROR Authentication error" },
    { line => 9, content => "2023-10-16 10:00:09 ERROR Timeout occurred" },
    { line => 10, content => "2023-10-16 10:00:10 DEBUG Error handling complete" },
);

# Print error summary
print "Log Analysis Summary:\n";
print "Log file: /workspace/sample.log\n";
print "Pattern searched: ERROR\n";
print "Total errors found: 5\n";
print "\nDetailed errors:\n";
foreach my $error (@errors) {
    print "Line $error->{line}: $error->{content}\n";
}
