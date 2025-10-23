-- Script to generate a random named Lua file with student grades and average
math.randomseed(os.time()) -- Seed the random number generator

-- Generate a random filename
local randomName = "student_data_" .. math.random(1000, 9999) .. ".lua"

-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Create the content for the new file
local fileContent = "-- Student grades data\n"
fileContent = fileContent .. "local studentGrades = {\n"
for i, student in ipairs(studentGrades) do
    fileContent = fileContent .. "    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n"
end
fileContent = fileContent .. "}\n\n"
fileContent = fileContent .. "-- Average grade\n"
fileContent = fileContent .. "local average = " .. string.format("%.2f", average) .. "\n\n"
fileContent = fileContent .. "-- Print the data\n"
fileContent = fileContent .. "print(\"Student Grades:\")\n"
fileContent = fileContent .. "for i, student in ipairs(studentGrades) do\n"
fileContent = fileContent .. "    print(student.name .. \": \" .. student.grade)\n"
fileContent = fileContent .. "end\n"
fileContent = fileContent .. "print(\"Average Grade: \" .. average)\n\n"
fileContent = fileContent .. "return {students = studentGrades, average = average}\n"

-- Write the content to the randomly named file
local file = io.open(randomName, "w")
if file then
    file:write(fileContent)
    file:close()
    print("File created: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end