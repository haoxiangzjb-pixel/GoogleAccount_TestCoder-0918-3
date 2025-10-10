# Метод для вычисления факториала числа
def factorial(n)
  # Проверяем, является ли число неотрицательным целым
  return nil if n < 0 || n != n.to_i

  # Базовые случаи
  return 1 if n == 0 || n == 1

  # Вычисляем факториал iteratively
  result = 1
  (2..n).each do |i|
    result *= i
  end
  result
end

# Пример использования
puts factorial(5) # Выведет 120