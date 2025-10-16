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
    return "log_parser_$random_string.pl";
}

# Main script
sub main {
    print "Log File Error Counter\n";
    print "======================\n\n";
    
    # Get log file path from command line argument or prompt user
    my $log_file = shift @ARGV;
    if (!$log_file) {
        print "Enter the path to the log file: ";
        $log_file = <STDIN>;
        chomp $log_file;
    }
    
    # Check if log file exists
    if (!-e $log_file) {
        die "Error: Log file '$log_file' does not exist!\n";
    }
    
    # Open the log file
    open(my $fh, '<', $log_file) or die "Error: Could not open file '$log_file': $!\n";
    
    # Counters for different types of errors
    my %error_counts = (
        'ERROR' => 0,
        'FATAL' => 0,
        'WARN' => 0,
        'CRITICAL' => 0,
        'EXCEPTION' => 0
    );
    
    my $total_lines = 0;
    
    # Process each line in the log file
    while (my $line = <$fh>) {
        $total_lines++;
        
        # Convert to uppercase for case-insensitive matching
        my $upper_line = uc($line);
        
        # Count different types of errors
        if ($upper_line =~ /\bERROR\b/) {
            $error_counts{'ERROR'}++;
        }
        if ($upper_line =~ /\bFATAL\b/) {
            $error_counts{'FATAL'}++;
        }
        if ($upper_line =~ /\bWARN\b/ && $upper_line !~ /\bWARNING\b/) {
            $error_counts{'WARN'}++;
        }
        if ($upper_line =~ /\bCRITICAL\b/) {
            $error_counts{'CRITICAL'}++;
        }
        if ($upper_line =~ /\bEXCEPTION\b/) {
            $error_counts{'EXCEPTION'}++;
        }
    }
    
    close($fh);
    
    # Calculate total errors
    my $total_errors = 0;
    for my $count (values %error_counts) {
        $total_errors += $count;
    }
    
    # Print results
    print "Log file: $log_file\n";
    print "Total lines processed: $total_lines\n\n";
    
    print "Error Summary:\n";
    print "--------------\n";
    for my $error_type (sort keys %error_counts) {
        if ($error_counts{$error_type} > 0) {
            print sprintf("%-10s: %d\n", $error_type, $error_counts{$error_type});
        }
    }
    
    print "\nTotal errors found: $total_errors\n";
    
    # Create a new script file with random name
    my $random_filename = generate_random_filename();
    
    # Write the script to the new file
    open(my $out_fh, '>', $random_filename) or die "Error: Could not create file '$random_filename': $!\n";
    
    print $out_fh <<'SCRIPT_EOF';
#!/usr/bin/perl
use strict;
use warnings;

# This is a generated log parsing script
# It counts different types of errors in a log file

sub count_errors_in_log {
    my ($log_file) = @_;
    
    # Open the log file
    open(my $fh, '<', $log_file) or die "Error: Could not open file '$log_file': $!\n";
    
    # Counters for different types of errors
    my %error_counts = (
        'ERROR' => 0,
        'FATAL' => 0,
        'WARN' => 0,
        'CRITICAL' => 0,
        'EXCEPTION' => 0
    );
    
    # Process each line in the log file
    while (my $line = <$fh>) {
        # Convert to uppercase for case-insensitive matching
        my $upper_line = uc($line);
        
        # Count different types of errors
        if ($upper_line =~ /\bERROR\b/) {
            $error_counts{'ERROR'}++;
        }
        if ($upper_line =~ /\bFATAL\b/) {
            $error_counts{'FATAL'}++;
        }
        if ($upper_line =~ /\bWARN\b/ && $upper_line !~ /\bWARNING\b/) {
            $error_counts{'WARN'}++;
        }
        if ($upper_line =~ /\bCRITICAL\b/) {
            $error_counts{'CRITICAL'}++;
        }
        if ($upper_line =~ /\bEXCEPTION\b/) {
            $error_counts{'EXCEPTION'}++;
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    die "Error: Log file '$log_file' does not exist!\n";
}

my %results = count_errors_in_log($log_file);

print "Error Summary for: $log_file\n";
print "-----------------------------\n";
for my $error_type (sort keys %results) {
    if ($results{$error_type} > 0) {
        print sprintf("%-10s: %d\n", $error_type, $results{$error_type});
    }
}

# Calculate and print total
my $total_errors = 0;
for my $count (values %results) {
    $total_errors += $count;
}
print "\nTotal errors found: $total_errors\n";
SCRIPT_EOF

    close($out_fh);
    
    print "\nA new script has been created: $random_filename\n";
    print "This script can be used to parse log files in the future.\n";
}

# Run the main function
main();