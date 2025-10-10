# This is a sample Makefile with 'build' and 'clean' targets.
# It simulates a build process by creating and removing a dummy file.

# Define the target executable name
TARGET = my_program

# Define the compiler (not used in this dummy example)
CC = gcc

# Define source files (not used in this dummy example)
SRCS = main.c helper.c

# Define object files (not used in this dummy example)
OBJS = $(SRCS:.c=.o)

# Default target
all: build

# Build target: creates a dummy executable
build:
	@echo "Compiling..."
	@touch $(TARGET)
	@echo "Build complete. Created $(TARGET)"

# Clean target: removes the dummy executable and object files
clean:
	@echo "Cleaning..."
	@rm -f $(TARGET) $(OBJS)
	@echo "Clean complete."

# Phony targets for clarity
.PHONY: all build clean