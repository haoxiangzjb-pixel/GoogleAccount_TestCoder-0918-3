import random
import string
import os

# Create a table (dictionary in Python) to store student grades
student_grades = [
    {"name": "Alice", "score": 85},
    {"name": "Bob", "score": 92},
    {"name": "Charlie", "score": 78},
    {"name": "Diana", "score": 96},
    {"name": "Eve", "score": 88}
]

# Function to calculate average grade
def calculate_average(grades):
    total = sum(student["score"] for student in grades)
    count = len(grades)
    return total / count if count > 0 else 0

# Calculate the average
average_grade = calculate_average(student_grades)

# Print the results
print("Student Grades:")
for student in student_grades:
    print(f"  {student['name']}: {student['score']}")

print(f"\nAverage Grade: {average_grade:.2f}")

# Function to generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase, k=8)) + ".lua"
    return random_name

# Function to convert Python data to Lua format and save to a random named file
def save_to_random_lua_file(grades, avg):
    # Generate a random filename
    random_name = generate_random_filename()
    
    # Write the data to the file in Lua format
    with open(random_name, "w") as file:
        file.write("-- Student grades data\n")
        file.write("local student_grades = {\n")
        for student in grades:
            file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
        file.write("}\n\n")
        file.write(f"-- Average grade: {avg:.2f}\n")
        file.write("return student_grades\n")
    
    print(f"\nData saved to file: {random_name}")
    return random_name

# Save to random file
random_filename = save_to_random_lua_file(student_grades, average_grade)