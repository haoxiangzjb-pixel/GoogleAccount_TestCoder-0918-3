object NumberSummer {
  /**
   * Sums a list of numbers
   * @param numbers List of integers to sum
   * @return The sum of all numbers in the list
   */
  def sumNumbers(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val myList = List(10, 20, 30, 40, 50)
    val result = sumNumbers(myList)
    println(s"The sum of $myList is $result")
    
    // Test with empty list
    println(s"Sum of empty list: ${sumNumbers(List())}")
    
    // Test with negative numbers
    println(s"Sum of List(-5, 10, -3, 8): ${sumNumbers(List(-5, 10, -3, 8))}")
  }
}