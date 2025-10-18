import random
import string
import os

def generate_random_filename(extension=".scala"):
    """生成一个随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def read_scala_class():
    """读取已创建的Scala类内容"""
    with open('/workspace/Point.scala', 'r') as f:
        return f.read()

def save_to_random_file():
    """将Scala类保存到随机命名的文件中"""
    scala_content = read_scala_class()
    random_filename = generate_random_filename()
    random_filepath = os.path.join('/workspace', random_filename)
    
    with open(random_filepath, 'w') as f:
        f.write(scala_content)
    
    print(f"Scala类已保存到随机命名的文件: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    save_to_random_file()