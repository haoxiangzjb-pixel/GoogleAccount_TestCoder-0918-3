def sum_list(numbers):
    """
    Суммирует список чисел.

    Args:
        numbers: Список чисел.

    Returns:
        Сумму чисел в списке.
    """
    total = 0
    for number in numbers:
        total += number
    return total

# Пример использования
example_list = [1, 2, 3, 4, 5]
result = sum_list(example_list)
print(f"Сумма элементов {example_list} равна {result}")