object SumList {
  // Функция для суммирования списка чисел
  def sumList(numbers: List[Double]): Double = {
    numbers.sum
  }

  // Альтернативная реализация с использованием рекурсии и сопоставления с образцом
  def sumListRecursive(numbers: List[Double]): Double = numbers match {
    case Nil => 0.0
    case head :: tail => head + sumListRecursive(tail)
  }

  def main(args: Array[String]): Unit = {
    val testList = List(1.0, 2.0, 3.0, 4.0, 5.0)
    println(s"Сумма элементов списка $testList: ${sumList(testList)}")
    println(s"Рекурсивная сумма: ${sumListRecursive(testList)}")
  }
}