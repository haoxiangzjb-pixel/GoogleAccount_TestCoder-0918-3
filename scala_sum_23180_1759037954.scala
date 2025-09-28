object ListSummer {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Пример использования
  def main(args: Array[String]): Unit = {
    val myList = List(1, 2, 3, 4, 5)
    val total = sumList(myList)
    println(s"Сумма элементов списка $myList равна $total")
  }
}