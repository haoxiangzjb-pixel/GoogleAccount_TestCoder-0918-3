# This is a simple Makefile to compile and clean a C program.
# It assumes the main source file is named 'main.c' and the executable will be named 'program'.

CC = gcc
CFLAGS = -Wall -g # Include warnings and debug info by default
SRCS = main.c
PROG = program

# The 'all' target is the default goal if 'make' is run without arguments.
all: $(PROG)

# Rule to build the program from its source files.
$(PROG): $(SRCS)
	$(CC) $(CFLAGS) -o $(PROG) $(SRCS)

# The 'clean' target removes the generated executable.
clean:
	rm -f $(PROG)

# The 'help' target prints out available targets.
help:
	@echo "Available targets:"
	@echo "  all     - Builds the program (default)"
	@echo "  clean   - Removes the executable"
	@echo "  help    - Shows this message"