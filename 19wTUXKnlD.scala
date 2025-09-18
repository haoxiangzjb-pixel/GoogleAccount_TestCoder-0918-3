object SumNumbers {
  def sumList(numbers: List[Double]): Double = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListFold(numbers: List[Double]): Double = {
    numbers.fold(0.0)(_ + _)
  }
  
  def main(args: Array[String]): Unit = {
    val testList = List(1.0, 2.0, 3.0, 4.0, 5.0)
    println(s"Sum using sum method: ${sumList(testList)}")
    println(s"Sum using fold method: ${sumListFold(testList)}")
  }
}