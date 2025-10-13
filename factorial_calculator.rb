# frozen_string_literal: true

# Метод для вычисления факториала числа
def factorial(n)
  # Проверка на неотрицательное целое число
  raise ArgumentError, "Факториал определен только для неотрицательных целых чисел" if n < 0 || n != n.to_i

  # Базовые случаи
  return 1 if n == 0 || n == 1

  # Рекурсивное вычисление факториала
  n * factorial(n - 1)
end

# Примеры использования
puts factorial(0) # => 1
puts factorial(1) # => 1
puts factorial(5) # => 120
# puts factorial(-1) # => вызовет ArgumentError