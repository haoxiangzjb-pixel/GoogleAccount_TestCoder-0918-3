import pandas as pd
import random
import string

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: people older than 28)
filtered_df = df[df['Age'] > 28]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new .py file
script_content = f'''# This script was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (age > 28)
data = {filtered_df.to_dict(orient='records')}

# Create DataFrame from the filtered data
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)

# Additional operations can be performed here
print("\\nSummary statistics:")
print(filtered_df.describe())
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script saved to: {random_filename}")
print("Content of filtered DataFrame:")
print(filtered_df)