import pandas as pd
import random
import string
from io import StringIO

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 32, 18, 47, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'Salary': [50000, 75000, 30000, 90000, 45000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people older than 25 with salary > 40000)
filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 40000)]

print("\nFiltered DataFrame (Age > 25 and Salary > 40000):")
print(filtered_df)

# Save the filtered DataFrame to a new file
# For demonstration, we'll just save it as a CSV string within the Python file
filtered_csv = filtered_df.to_csv(index=False)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase, k=10)) + '.py'

# Create the content for the new Python file
new_file_content = f'''# This file was generated automatically
import pandas as pd
from io import StringIO

# Recreate the filtered DataFrame
data_csv = """{filtered_csv}"""

# Read the CSV data into a DataFrame
filtered_df = pd.read_csv(StringIO(data_csv))

# Display the DataFrame
print("Filtered DataFrame:")
print(filtered_df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(new_file_content)

print(f"\nFiltered DataFrame saved to '{random_filename}'")