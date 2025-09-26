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

# Build the test executable (example using a hypothetical test framework or simple test)
build_tests: $(OBJECTS)
	$(CXX) $(CXXFLAGS) -D BUILD_TESTS $(SOURCES) test_main.cpp -o $(TEST_TARGET)

# Run tests (example)
test: build_tests
	./$(TEST_TARGET)

# Clean built files
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

.PHONY: all build_tests test clean