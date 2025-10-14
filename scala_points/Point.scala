case class Point(x: Double, y: Double)

object Point extends App {
  val p1 = Point(1.0, 2.5)
  val p2 = Point(-3.0, 4.2)

  println(s"Point 1: $p1")
  println(s"Point 2: $p2")

  // 将样例类实例写入一个随机命名的文件
  val fileName = s"/workspace/scala_points/random_point_${scala.util.Random.nextInt(10000)}.txt"
  import java.io.PrintWriter
  val writer = new PrintWriter(fileName)
  writer.println(p1)
  writer.println(p2)
  writer.close()
  println(s"Points saved to $fileName")
}