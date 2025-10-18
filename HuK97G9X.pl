#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to count errors in log file
sub count_errors {
    my ($log_file) = @_;
    my %error_counts;
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing ERROR
        if ($line =~ /ERROR/) {
            # Extract the error message part (after timestamp and "ERROR")
            if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} ERROR (.+)/) {
                my $error_msg = $1;
                $error_counts{$error_msg}++;
                $total_errors++;
            } else {
                # If format is different, count the whole line as error type
                $error_counts{$line}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Default log file or from command line argument
my $log_file = $ARGV[0] || 'sample.log';

if (!-e $log_file) {
    print "Log file '$log_file' does not exist. Using default sample.log\n";
    $log_file = 'sample.log';
    if (!-e $log_file) {
        die "No log file found. Please provide a log file as an argument.\n";
    }
}

# Count errors
my ($error_counts_ref, $total_errors) = count_errors($log_file);
my %error_counts = %$error_counts_ref;

print "Log file: $log_file\n";
print "Total errors found: $total_errors\n\n";

print "Error breakdown:\n";
print "-" x 50 . "\n";

for my $error (sort keys %error_counts) {
    printf "%-30s : %d\n", $error, $error_counts{$error};
}

print "\nSaving this script to a randomly named file...\n";

# Generate random filename
my $random_filename = generate_random_filename();

# Save this script to the random filename
open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
open(my $in_fh, '<', __FILE__) or die "Could not open current script: $!";

while (my $line = <$in_fh>) {
    print $out_fh $line;
}

close($in_fh);
close($out_fh);

print "Script saved as: $random_filename\n";
print "You can run it again with: perl $random_filename [log_file_path]\n";