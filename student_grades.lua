-- Lua script to store student grades in a table and calculate average
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- Function to calculate average grade
local function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Function to save the table to a random named file
local function save_to_random_file(grades, avg)
    -- Generate a random filename
    local random_name = ""
    for i = 1, 8 do
        random_name = random_name .. string.char(math.random(97, 122)) -- a-z
    end
    random_name = random_name .. ".lua"
    
    -- Write the data to the file
    local file = io.open(random_name, "w")
    if file then
        file:write("-- Student grades data\n")
        file:write("local student_grades = {\n")
        for i, student in ipairs(grades) do
            file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
        end
        file:write("}\n\n")
        file:write("-- Average grade: " .. string.format("%.2f", avg) .. "\n")
        file:write("return student_grades\n")
        file:close()
        
        print("\nData saved to file: " .. random_name)
    else
        print("Error: Could not create file " .. random_name)
    end
end

-- Initialize random seed and save to random file
math.randomseed(os.time())
save_to_random_file(student_grades, average_grade)