# Makefile для компиляции программы на C
# Предполагается, что исходный файл называется hello.c, а исполняемый файл будет hello

CC = gcc
CFLAGS = -Wall -g # Флаги для компилятора: предупреждения и отладочная информация
TARGET = hello
SOURCE = hello.c

$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

clean:
	rm -f $(TARGET)

.PHONY: clean