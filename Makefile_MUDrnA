# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile .cpp files to .o files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example - you would customize this based on your test framework)
test:
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./unit_tests
	# Or if using a framework like Google Test:
	# ./run_tests

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Additional clean target that removes all generated files
distclean: clean
	rm -f $(TARGET)

.PHONY: all build test clean distclean