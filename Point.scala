case class Point(x: Double, y: Double)

object Point {
  def main(args: Array[String]): Unit = {
    val point = Point(3.5, 7.2)
    println(s"Created point: $point")

    import java.io.PrintWriter
    import scala.util.Random

    val fileName = s"point_data_${Random.nextInt(10000)}.txt"
    val writer = new PrintWriter(fileName)
    writer.println(point)
    writer.close()
    println(s"Point data saved to $fileName")
  }
}