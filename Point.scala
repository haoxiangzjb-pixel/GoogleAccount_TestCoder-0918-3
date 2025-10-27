// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例用法
object PointExample extends App {
  val point1 = Point(3.5, 4.2)
  val point2 = Point(-1.0, 2.7)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
}