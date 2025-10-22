-- 生成随机文件名的函数
local function generateRandomFileName()
    local randomName = ""
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890"
    math.randomseed(os.time())
    for i = 1, 10 do
        randomName = randomName .. chars:sub(math.random(1, #chars), math.random(1, #chars))
    end
    return randomName .. ".lua"
end

-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.score
end
local average = total / #studentGrades

-- 生成随机文件名
local fileName = generateRandomFileName()

-- 打开文件进行写入
local file = io.open(fileName, "w")
if file then
    -- 写入Lua表数据
    file:write("-- 学生成绩数据 (随机生成的文件)\n")
    file:write("local studentData = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write(string.format('        {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    average = %.2f\n", average))
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. fileName)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. fileName)
end