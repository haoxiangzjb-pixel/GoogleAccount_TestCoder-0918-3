import random

# 学生成绩数据
student_scores_data = {
    "Alice": 95,
    "Bob": 87,
    "Charlie": 92,
    "Diana": 88,
    "Edward": 90
}

# 计算平均分
total_score = sum(student_scores_data.values())
student_count = len(student_scores_data)
average_score = total_score / student_count

# 生成随机文件名
random_number = random.randint(10000, 99999)
filename = f"scores_{random_number}.lua"

# 生成Lua表格式的字符串
lua_table_str = "{\n"
for name, score in student_scores_data.items():
    lua_table_str += f'    ["{name}"] = {score},\n'
lua_table_str += "}"

# 写入文件
with open(filename, 'w') as f:
    f.write(f"local studentScores = {lua_table_str}\n")
    f.write(f"local averageScore = {average_score:.2f}\n")
    f.write('print("Average Score: " .. averageScore)\n')
    f.write("return {scores = studentScores, average = averageScore}\n")

print(f"Data written to {filename}")