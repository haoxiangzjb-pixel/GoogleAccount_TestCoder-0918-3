// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个点的实例
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名
  val randomFileName = s"point_data_${scala.util.Random.nextInt(10000)}.txt"
  
  // 将点信息写入随机命名的文件
  import java.io.{File, PrintWriter}
  val writer = new PrintWriter(new File(randomFileName))
  writer.write(point.toString)
  writer.close()
  
  println(s"Point $point has been saved to file: $randomFileName")
}