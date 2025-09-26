case class Point(x: Double, y: Double)

object Point {
  def main(args: Array[String]): Unit = {
    val p = Point(1.0, 2.0)
    println(s"Created point: $p")
  }
}