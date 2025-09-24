# This is a simple Makefile with 'build' and 'clean' targets.
# It compiles C++ source files in the current directory.

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -g

# Source files (change these to match your project)
SOURCES = main.cpp helper.cpp

# Target executable name
TARGET = my_program

# Build target: compiles the source files into the target executable
build: $(TARGET)

$(TARGET): $(SOURCES)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCES)
	@echo "Build complete. Executable is '$(TARGET)'."

# Clean target: removes the generated executable
clean:
	rm -f $(TARGET)
	@echo "Clean complete. Executable '$(TARGET)' removed."

# Phony targets are not real files, just actions
.PHONY: build clean