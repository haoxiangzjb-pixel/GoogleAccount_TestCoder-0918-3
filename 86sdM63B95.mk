# Компиляция программы на C
CC = gcc
CFLAGS = -Wall -Wextra -std=c99

# Имя исполняемого файла
TARGET = program

# Исходный файл
SOURCE = main.c

# Правило по умолчанию
all: $(TARGET)

# Правило компиляции
$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

# Правило очистки
clean:
	rm -f $(TARGET)

# Правило для запуска программы
run: $(TARGET)
	./$(TARGET)