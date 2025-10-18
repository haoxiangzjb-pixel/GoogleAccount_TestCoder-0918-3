import random
import string
from dataclasses import dataclass
from typing import NamedTuple

# 使用NamedTuple或dataclass来模拟Scala样例类的功能
@dataclass
class Point:
    x: float
    y: float
    
    def __repr__(self):
        return f"Point({self.x}, {self.y})"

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

# 创建一个点的实例
point = Point(3.5, 4.2)
print(f"Created point: {point}")

# 保存到随机命名的文件
saved_filename = save_point_to_random_file(point)

# 验证文件内容
with open(saved_filename, 'r') as file:
    content = file.read()
    print(f"Content of {saved_filename}: {content}")