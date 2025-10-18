import random
import string
from dataclasses import dataclass
from typing import NamedTuple

# 模拟Scala样例类的特性
@dataclass(frozen=True)  # 使用frozen=True使其不可变，更像Scala样例类
class Point:
    """
    Scala样例类的Python模拟
    具有以下特性：
    - 不可变性
    - 自动生成的相等性比较
    - 自动生成的toString方法
    - copy方法（通过dataclass提供）
    """
    x: float
    y: float
    
    def __repr__(self):
        return f"Point({self.x}, {self.y})"
    
    def copy(self, **kwargs):
        """模拟Scala样例类的copy方法"""
        new_x = kwargs.get('x', self.x)
        new_y = kwargs.get('y', self.y)
        return Point(new_x, new_y)

def generate_random_filename(prefix="point_data_", suffix=".txt"):
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{prefix}{random_part}{suffix}"

def save_point_to_random_file(point: Point):
    """将点保存到随机命名的文件中"""
    filename = generate_random_filename()
    
    with open(filename, 'w') as file:
        file.write(str(point))
    
    print(f"Point {point} has been saved to file: {filename}")
    return filename

# 演示Scala样例类的一些特性
print("=== Scala样例类模拟演示 ===")

# 创建点实例
point1 = Point(3.5, 4.2)
point2 = Point(3.5, 4.2)
point3 = Point(1.0, 2.0)

print(f"创建点: {point1}")
print(f"创建另一个相同坐标的点: {point2}")
print(f"点1和点2相等吗? {point1 == point2}")  # 应该为True，像Scala样例类一样

print(f"\n创建第三个点: {point3}")
print(f"点1和点3相等吗? {point1 == point3}")  # 应该为False

# 演示copy方法（类似Scala样例类的copy）
point4 = point1.copy(x=5.0)  # 复制point1，但修改x坐标
print(f"\n使用copy方法从{point1}创建新点: {point4}")

# 将点保存到随机命名的文件
print("\n=== 保存到随机命名的文件 ===")
saved_filename = save_point_to_random_file(point1)

# 验证文件内容
with open(saved_filename, 'r') as file:
    content = file.read()
    print(f"文件 {saved_filename} 的内容: {content}")