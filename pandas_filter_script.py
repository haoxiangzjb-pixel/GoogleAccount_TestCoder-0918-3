import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new Python file
file_content = f'''# This file was generated with filtered data
# Generated on: {pd.Timestamp.now()}

import pandas as pd

# Filtered DataFrame (Age > 28)
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from this file:")
print(filtered_df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print(f"File content preview:")
print(file_content)