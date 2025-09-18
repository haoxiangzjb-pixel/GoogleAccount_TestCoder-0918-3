import random
import string
import shutil
import os

# Read the VBA macro content
with open('/workspace/format_sheet.vba', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
def generate_random_filename(length=8):
    characters = string.ascii_letters + string.digits
    random_name = ''.join(random.choice(characters) for _ in range(length))
    return random_name + '.vba'

# Generate random filename
random_filename = generate_random_filename()
random_filepath = os.path.join('/workspace', random_filename)

# Save the VBA content to the new file
with open(random_filepath, 'w') as f:
    f.write(vba_content)

print(f"VBA macro has been saved to: {random_filepath}")

# Display the content of the new file
with open(random_filepath, 'r') as f:
    print("\nContent of the VBA file:")
    print(f.read())