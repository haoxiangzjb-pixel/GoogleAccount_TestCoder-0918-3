import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total = sum(student["score"] for student in student_grades)
average = total / len(student_grades)

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".lua"

# 创建Lua文件内容
lua_content = "-- 学生成绩数据 (随机生成的文件)\n"
lua_content += "local studentData = {\n"
lua_content += "    students = {\n"

for student in student_grades:
    lua_content += f'        {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += "    },\n"
lua_content += f"    average = {average:.2f}\n"
lua_content += "}\n\n"
lua_content += "return studentData\n"

# 写入文件
with open(random_name, "w", encoding="utf-8") as file:
    file.write(lua_content)

print(f"学生成绩数据已保存到文件: {random_name}")
print(f"平均分: {average:.2f}")

# 显示文件内容以验证
print("\n文件内容预览:")
print(lua_content)