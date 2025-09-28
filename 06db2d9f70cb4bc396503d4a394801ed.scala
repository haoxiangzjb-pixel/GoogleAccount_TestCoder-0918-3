object SumListApp {
  // Функция для суммирования списка чисел
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    // Пример использования
    val myList = List(1, 2, 3, 4, 5)
    val result = sumList(myList)
    println(s"Сумма списка $myList равна $result")
  }
}
