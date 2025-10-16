#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    $random_name .= $chars[rand @chars] for 1..$length;
    return $random_name . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Initialize error counter
my %error_counts;
my $total_lines = 0;
my $error_lines = 0;

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    $total_lines++;
    
    # Look for common error patterns (case-insensitive)
    if ($line =~ /error|exception|fatal|critical|warning/i) {
        $error_lines++;
        
        # Extract the specific error type
        if ($line =~ /(error|exception|fatal|critical|warning)/i) {
            my $error_type = lc($1);
            $error_counts{$error_type}++;
        }
    }
}

close($fh);

# Print the results
print "Log file analysis results:\n";
print "Total lines processed: $total_lines\n";
print "Lines with errors: $error_lines\n";
print "\nError breakdown:\n";

for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}

# Generate a random filename for the output script
my $random_filename = generate_random_name();

# Write the script that contains the results
open(my $output_fh, '>', $random_filename) or die "Cannot create '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "use strict;\n";
print $output_fh "use warnings;\n\n";

print $output_fh "# Generated script with log analysis results\n";
print $output_fh "# Analyzed log file: $log_file\n";
print $output_fh "# Total lines: $total_lines\n";
print $output_fh "# Error lines: $error_lines\n\n";

print $output_fh "# Error counts:\n";
for my $error_type (sort keys %error_counts) {
    print $output_fh "my \$${error_type}_count = $error_counts{$error_type};\n";
}
print $output_fh "\n";

print $output_fh "# Print results\n";
print $output_fh "print \"Log Analysis Results for: $log_file\\n\";\n";
print $output_fh "print \"Total lines: $total_lines\\n\";\n";
print $output_fh "print \"Error lines: $error_lines\\n\";\n";
for my $error_type (sort keys %error_counts) {
    print $output_fh "print \"${error_type} count: \$${error_type}_count\\n\";\n";
}
print $output_fh "\n";

close($output_fh);

print "\nA new Perl script has been created: $random_filename\n";
print "This script contains the analysis results and can be run separately.\n";