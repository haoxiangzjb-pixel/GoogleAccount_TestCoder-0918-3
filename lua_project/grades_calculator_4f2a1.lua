-- 学生成绩数据
local student_grades = {
    { name = "张三", chinese = 85, math = 92, english = 78 },
    { name = "李四", chinese =90, math = 88, english = 85 },
    { name = "王五", chinese = 78, math = 95, english = 80 },
    { name = "赵六", chinese = 88, math = 82, english = 90 }
}

-- 计算每个学生的平均分
for i, student in ipairs(student_grades) do
    local total = student.chinese + student.math + student.english
    student.average = total / 3
end

-- 打印结果
print("学生姓名\t语文\t数学\t英语\t平均分")
for i, student in ipairs(student_grades) do
    print(string.format("%s\t\t%d\t%d\t%d\t%.2f", student.name, student.chinese, student.math, student.english, student.average))
end