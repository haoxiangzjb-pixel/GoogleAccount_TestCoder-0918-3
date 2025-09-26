def factorial(n)
  return 1 if n <= 1
  (1..n).reduce(1, :*)
end

# Пример использования
puts factorial(5) # Выведет 120