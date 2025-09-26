# This is a simple Makefile to compile and clean a C project.
# It assumes the source file is named 'main.c' and the executable is named 'app'.

CC=gcc
CFLAGS=-Wall -g
TARGET=app
SOURCES=main.c

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(TARGET)