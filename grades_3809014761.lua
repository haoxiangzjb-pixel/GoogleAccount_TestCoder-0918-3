-- Lua script to store student grades and calculate average

-- Table to store student data
local studentGrades = {
    { name = "Alice", grade = 95 },
    { name = "Bob", grade = 87 },
    { name = "Charlie", grade = 92 },
    { name = "Diana", grade = 88 },
    { name = "Eve", grade = 90 }
}

-- Function to calculate average grade
local function calculateAverage(gradesTable)
    local sum = 0
    for i, student in ipairs(gradesTable) do
        sum = sum + student.grade
    end
    return sum / #gradesTable
end

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Return the data if needed for other scripts
return {
    grades = studentGrades,
    average = average
}