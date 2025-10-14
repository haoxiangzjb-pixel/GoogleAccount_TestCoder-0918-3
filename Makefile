# Makefile for a C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source files
SOURCES = main.cpp utils.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Executable name
TARGET = my_program

# Test executable name
TEST_TARGET = test_$(TARGET)

# Default target
all: $(TARGET)

# Build the main executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build the test executable
test_build: $(OBJECTS)
	$(CXX) $(CXXFLAGS) -DUNIT_TEST $(OBJECTS) -o $(TEST_TARGET)

# Run tests (this is a placeholder, adapt to your testing framework)
test: test_build
	./$(TEST_TARGET)

# Clean built files
clean:
	rm -f *.o $(TARGET) $(TEST_TARGET)

.PHONY: all test_build test clean