# Log Error Counter

This Perl script parses log files and counts error occurrences, saving the results to a randomly named `.pl` file.

## Features

- Parses log files for errors, warnings, and info messages
- Counts occurrences of each type
- Saves results to a randomly named Perl file
- Preserves the actual error lines found in the log

## Usage

```bash
perl log_error_counter.pl <log_file_path>
```

## Example

```bash
perl log_error_counter.pl test.log
```

This will create a randomly named `.pl` file (e.g., `RBrCC7j8.pl`) containing:

- The count of errors, warnings, and info messages
- An array of all lines containing errors
- A summary script that prints the results

## Output

The generated file will contain:

- Variables with counts for errors, warnings, and info messages
- An array with all lines that contained errors
- A simple script to print the summary