import os
import random
import string

def generate_random_filename(extension=".scala"):
    """生成一个随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def save_scala_code_to_random_file():
    # Scala样例类代码
    scala_code = '''// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 可以创建多个点进行演示
  val origin = Point(0.0, 0.0)
  val point2 = Point(-2.3, 5.7)
  
  println(s"原点: $origin")
  println(s"另一个点: $point2")
}'''
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 保存到随机命名的文件
    filepath = os.path.join("/workspace", random_filename)
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(scala_code)
    
    print(f"Scala代码已保存到随机命名的文件: {filepath}")
    return filepath

if __name__ == "__main__":
    save_scala_code_to_random_file()