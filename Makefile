# This is a sample Makefile for a C project
# It includes targets for compiling and cleaning the project

CC = gcc
CFLAGS = -Wall -g
OBJ = main.o utils.o
TARGET = myprogram

# The default target
all: $(TARGET)

# Link the object files to create the executable
$(TARGET): $(OBJ)
	$(CC) -o $(TARGET) $(OBJ)

# Compile the main source file
main.o: main.c
	$(CC) $(CFLAGS) -c main.c

# Compile the utils source file
utils.o: utils.c
	$(CC) $(CFLAGS) -c utils.c

# Clean up the generated files
clean:
	rm -f $(OBJ) $(TARGET)

# Run the program (requires the target to be built first)
run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run