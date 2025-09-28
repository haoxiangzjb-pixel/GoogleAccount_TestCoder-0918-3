object SumList {
  def sumList(numbers: List[Int]): Int = numbers match {
    case Nil => 0
    case head :: tail => head + sumList(tail)
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Сумма элементов списка $exampleList равна ${sumList(exampleList)}")
  }
}