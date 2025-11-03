object SumList {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Альтернативная реализация с использованием рекурсии
  def sumListRecursive(numbers: List[Int]): Int = {
    numbers match {
      case Nil => 0
      case head :: tail => head + sumListRecursive(tail)
    }
  }

  // Пример использования
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Сумма списка $numbers равна ${sumList(numbers)}")
    println(s"Сумма списка $numbers (рекурсивно) равна ${sumListRecursive(numbers)}")
  }
}