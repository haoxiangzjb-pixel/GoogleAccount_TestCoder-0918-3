// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

// 将示例代码包装在 object 中以使其可执行
object PointApp {
  def main(args: Array[String]): Unit = {
    val p1 = Point(1.0, 2.0)
    println(p1)
  }
}