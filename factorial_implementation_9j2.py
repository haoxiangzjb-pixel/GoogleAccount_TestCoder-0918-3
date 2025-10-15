def factorial(n):
    if n < 0:
        raise ValueError("Факториал не определен для отрицательных чисел")
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Пример использования
print(factorial(5))