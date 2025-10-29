-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculate_average(grades)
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

-- Calculate average
local average = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Return the table and average for further use
return {
    students = student_grades,
    average = average
}