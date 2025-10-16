#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output script
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";

# Default log file path
my $log_file = $ARGV[0] || '/var/log/syslog';

# Check if log file exists
if (!-e $log_file) {
    die "Error: Log file '$log_file' does not exist.\n";
}

# Initialize error counter
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of errors
    if ($line =~ /error/i) {
        $error_count++;
    }
    if ($line =~ /warning/i) {
        $warning_count++;
    }
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

# Close the file handle
close($fh);

# Prepare the output content
my $timestamp = localtime();
my $output_content = <<EOF;
#!/usr/bin/perl
# Generated log statistics script
# Log file analyzed: $log_file
# Generated on: $timestamp

use strict;
use warnings;

# Error statistics
my \$error_count = $error_count;
my \$warning_count = $warning_count;
my \$critical_count = $critical_count;

print "Log Analysis Results for: $log_file\\n";
print "=" x 40 . "\\n";
print "Error count: \$error_count\\n";
print "Warning count: \$warning_count\\n";
print "Critical count: \$critical_count\\n";
print "Total issues found: " . (\$error_count + \$warning_count + \$critical_count) . "\\n";
print "=" x 40 . "\\n";
EOF

# Write the statistics to the random-named file
open(my $out_fh, '>', $random_name) or die "Cannot create '$random_name': $!";
print $out_fh $output_content;
close($out_fh);

print "Log analysis completed. Results saved to '$random_name'.\n";
print "Found $error_count errors, $warning_count warnings, and $critical_count critical issues.\n";