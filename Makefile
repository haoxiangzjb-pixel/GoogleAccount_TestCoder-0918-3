# This is a simple Makefile to compile and clean a C project.
# It assumes the source file is named hello.c and the executable is hello.

CC = gcc
CFLAGS = -Wall -g
TARGET = hello
SRCS = hello.c
OBJS = $(SRCS:.c=.o)

# Default target
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $(TARGET)

# Compile source files into object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean up generated files
clean:
	rm -f $(OBJS) $(TARGET)

# Run the program (requires compilation first)
run: all
	./$(TARGET)

.PHONY: all clean run