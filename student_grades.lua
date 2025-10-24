-- Lua表存储学生成绩并计算平均分
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "David", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分
local total = 0
local count = 0
for i, student in ipairs(student_grades) do
    total = total + student.score
    count = count + 1
end

local average = total / count

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("\n平均分: " .. average)

-- 返回结果（可用于其他脚本调用）
return {
    students = student_grades,
    average = average
}