// Функция для суммирования списка чисел
def sumList(numbers: List[Int]): Int = {
  numbers.sum
}

// Пример использования
val myList = List(1, 2, 3, 4, 5)
val total = sumList(myList)
println(s"Сумма элементов списка $myList равна $total")