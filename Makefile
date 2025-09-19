# Makefile for C++ project

# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -g

# Directories
SRCDIR = src
TESTDIR = tests
BUILDDIR = build

# Source files
SOURCES = $(SRCDIR)/main.cpp
TEST_SOURCES = $(TESTDIR)/test_main.cpp

# Target executables
TARGET = $(BUILDDIR)/main
TEST_TARGET = $(BUILDDIR)/test_main

# Default target
all: build-app

# Create build directory
$(BUILDDIR):
	mkdir -p $(BUILDDIR)

# Build the main executable
build-app: $(BUILDDIR) $(TARGET)

$(TARGET): $(SOURCES)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Build and run tests
test: $(BUILDDIR) $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): $(TEST_SOURCES)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Clean build artifacts
clean:
	rm -rf $(BUILDDIR)

# Phony targets
.PHONY: all build-app test clean