-- 定义一个存储学生成绩的表
local student_grades = {
    Alice = { math = 95, english = 87, science = 92 },
    Bob = { math = 78, english = 82, science = 85 },
    Charlie = { math = 90, english = 93, science = 88 },
    Diana = { math = 85, english = 89, science = 91 }
}

-- 计算单个学生的平均分
local function calculate_average(grades)
    local total = 0
    local count = 0
    for _, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    return total / count
end

-- 为每个学生计算并打印平均分
for student, grades in pairs(student_grades) do
    local average = calculate_average(grades)
    print(string.format("%s's average grade: %.2f", student, average))
end