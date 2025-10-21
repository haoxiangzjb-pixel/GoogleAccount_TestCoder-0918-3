-- 加载学生成绩数据
local student_data = require("student_grades")

-- 生成随机文件名
local random_name = "grades_" .. tostring(math.random(10000, 99999)) .. ".lua"

-- 将学生成绩数据写入随机命名的文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_data.students) do
        file:write(string.format('        {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    total_score = %d,\n", student_data.total_score))
    file:write(string.format("    student_count = %d,\n", student_data.student_count))
    file:write(string.format("    average_score = %.2f\n", student_data.average_score))
    file:write("}\n\n")
    file:write("return data\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end