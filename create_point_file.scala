import java.io.PrintWriter
import scala.util.Random

// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

object PointApp extends App {
  // 创建一个 Point 实例
  val myPoint = Point(3.5, 7.2)

  // 生成一个随机文件名
  val randomFileName = s"point_data_${Random.nextInt(10000)}.txt"

  // 将 Point 实例的信息写入随机命名的文件
  val writer = new PrintWriter(randomFileName)
  writer.write(s"Point coordinates: (${myPoint.x}, ${myPoint.y})\n")
  writer.close()

  println(s"Point data saved to file: $randomFileName")
}