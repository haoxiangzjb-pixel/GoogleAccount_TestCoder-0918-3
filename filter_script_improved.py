import pandas as pd
import random
import string
import os
import json

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (for example, people older than 29)
filtered_df = df[df['Age'] > 29]

print("\nFiltered DataFrame (Age > 29):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
# Convert DataFrame to a format that can be properly reconstructed in Python
df_dict = filtered_df.to_dict(orient='list')
df_rows = filtered_df.to_dict('records')

with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("# DataFrame as a list of dictionaries (rows)\n")
    f.write("data_rows = ")
    f.write(json.dumps(df_rows, indent=4))
    f.write("\n\n# Create DataFrame from the saved data\n")
    f.write("filtered_data = pd.DataFrame(data_rows)")
    f.write("\n\n# End of file\n")

print(f"\nFiltered DataFrame saved to: {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")

# Verify by reading the saved file back
print(f"\nVerifying by reading the saved file back:")
with open(random_filename, 'r') as f:
    print(f.read())