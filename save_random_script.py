import random
import string
import os

# Read the template script
with open('/workspace/filter_script_template.py', 'r') as f:
    script_content = f.read()

# Generate a random filename
def generate_random_filename(length=10):
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}.py"

# Generate random filename
random_filename = generate_random_filename()
file_path = f"/workspace/{random_filename}"

# Save the script to the random filename
with open(file_path, 'w') as f:
    f.write(script_content)

print(f"Script saved to: {file_path}")

# Let's also create a few more random files for demonstration
for i in range(3):
    extra_filename = generate_random_filename()
    extra_file_path = f"/workspace/{extra_filename}"
    with open(extra_file_path, 'w') as f:
        f.write(script_content)
    print(f"Additional script saved to: {extra_file_path}")