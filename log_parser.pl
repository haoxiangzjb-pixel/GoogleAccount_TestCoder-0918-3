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

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default error pattern is 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR';

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    $line_number++;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, {number => $line_number, content => $line};
    }
}

close($fh);

print "Found $error_count occurrences of '$error_pattern' in '$log_file'\n";

# Generate a random filename for the output script
my $output_filename = generate_random_filename();
print "Saving results to: $output_filename\n";

# Create a new Perl script with the results
open(my $out_fh, '>', $output_filename) or die "Could not create file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Generated script containing error analysis results\n";
print $out_fh "# Log file analyzed: $log_file\n";
print $out_fh "# Error pattern searched: $error_pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error details:\n";
print $out_fh "my \@errors = (\n";
foreach my $error (@error_lines) {
    my $content = $error->{content};
    chomp $content;
    $content =~ s/"/\\"/g;  # Escape quotes
    print $out_fh "    { line => $error->{number}, content => \"$content\" },\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print error summary\n";
print $out_fh "print \"Log Analysis Summary:\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";
print $out_fh "print \"Pattern searched: $error_pattern\\n\";\n";
print $out_fh "print \"Total errors found: $error_count\\n\";\n";
print $out_fh "print \"\\nDetailed errors:\\n\";\n";
print $out_fh "foreach my \$error (\@errors) {\n";
print $out_fh "    print \"Line \$error->{line}: \$error->{content}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Script saved successfully as '$output_filename'\n";
print "To run the generated script: perl $output_filename\n";