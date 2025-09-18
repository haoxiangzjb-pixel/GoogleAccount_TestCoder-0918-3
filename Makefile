# A Makefile for a C++ project with build, test, and clean targets

# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -g
INCLUDES = -Iinclude

# Directories
SRC_DIR = src
INC_DIR = include
TEST_DIR = tests
BUILD_DIR = build
BIN_DIR = bin

# Default target
.PHONY: all
all: build

# Build target - compiles the main application
.PHONY: build
build: $(BIN_DIR)/main

# Find all source files
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Create necessary directories
$(shell mkdir -p $(BUILD_DIR) $(BIN_DIR))

# Main executable
$(BIN_DIR)/main: $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile source files to object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

# Test target - compiles and runs tests
.PHONY: test
test: $(BIN_DIR)/test_runner
	./$(BIN_DIR)/test_runner

# Test object files
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)
TEST_OBJECTS = $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Test executable
$(BIN_DIR)/test_runner: $(TEST_OBJECTS) $(filter-out $(BUILD_DIR)/main.o, $(OBJECTS))
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile test files
$(BUILD_DIR)/%.o: $(TEST_DIR)/%.cpp
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

# Clean target - removes build artifacts
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

# Help target - shows available targets
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all     - Build the main application (default)"
	@echo "  build   - Build the main application"
	@echo "  test    - Build and run tests"
	@echo "  clean   - Remove build artifacts"
	@echo "  help    - Show this help message"