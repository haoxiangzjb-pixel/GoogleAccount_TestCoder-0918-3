# Makefile for C++ project
# Targets: build, test, clean

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Executable name
TARGET = main

# Test executable name
TEST_TARGET = test_main

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build_test run_test

.PHONY: build_test
build_test: $(TEST_TARGET)

$(TEST_TARGET): $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp)
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -o $(TEST_TARGET) $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp)

.PHONY: run_test
run_test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILDDIR) $(TARGET) $(TEST_TARGET)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Build and run tests"
	@echo "  clean - Remove build artifacts"
	@echo "  help  - Show this help message"