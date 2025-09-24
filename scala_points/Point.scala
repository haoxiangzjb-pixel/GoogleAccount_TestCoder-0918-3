case class Point(x: Double, y: Double)

object Point {
  def main(args: Array[String]): Unit = {
    val point = Point(3.5, 7.2)
    println(s"Created point: $point")
  }
}