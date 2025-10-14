case class Point(x: Int, y: Int)

object Point extends App {
  val p = Point(10, 20)
  val fileName = s"point_data_${scala.util.Random.nextInt(10000)}.txt"
  val writer = new java.io.PrintWriter(fileName)
  writer.write(p.toString)
  writer.close()
  println(s"Point data saved to file: $fileName")
}