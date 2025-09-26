-- Lua script to store student grades and calculate average

-- Table to store student data
local student_grades = {
    { name = "Alice", grade = 92 },
    { name = "Bob", grade = 85 },
    { name = "Charlie", grade = 78 },
    { name = "Diana", grade = 96 },
    { name = "Eve", grade = 88 }
}

-- Function to calculate the average grade
local function calculate_average(grades_table)
    local sum = 0
    local count = 0
    for i, student in ipairs(grades_table) do
        sum = sum + student.grade
        count = count + 1
    end
    if count == 0 then
        return 0 -- Avoid division by zero
    end
    return sum / count
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Print the table and the average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Return the table and average for potential further use if this script is required by another
return {
    grades = student_grades,
    average = average_grade
}