# frozen_string_literal: true

# Метод для вычисления факториала числа
def factorial(n)
  # Проверяем, является ли число неотрицательным
  raise ArgumentError, "Факториал определен только для неотрицательных чисел" if n < 0

  # Базовые случаи
  return 1 if n == 0 || n == 1

  # Вычисляем факториал итеративно
  result = 1
  (2..n).each do |i|
    result *= i
  end
  result
end

# Пример использования
puts factorial(5) # Выведет 120