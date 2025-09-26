# Makefile for a C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = my_program

# Source files
SOURCES = main.cpp utils.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target name
TEST_TARGET = test_$(TARGET)

# Build the main target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build the test target
test_build: $(TEST_TARGET)

$(TEST_TARGET): test_main.cpp $(OBJECTS)
	$(CXX) $(CXXFLAGS) test_main.cpp $(OBJECTS) -o $(TEST_TARGET)

# Run tests (assuming the test executable runs and returns 0 on success)
test: test_build
	./$(TEST_TARGET)

# Clean object files and the target executable
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

.PHONY: build test_build test clean