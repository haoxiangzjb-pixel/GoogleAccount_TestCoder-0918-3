import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 45],
    'City': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'Salary': [50000, 60000, 75000, 80000, 90000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (e.g., get rows where Age > 30)
filtered_df = df[df['Age'] > 30]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 30):")
print(filtered_df)

# Generate a random filename
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"filtered_data_{random_suffix}.py"

# Save the filtered DataFrame to a Python file
with open(filename, 'w') as f:
    f.write("# Filtered DataFrame saved from Pandas script\n")
    f.write("import pandas as pd\n\n")
    f.write(f"data = {filtered_df.to_dict()}\n")
    f.write("filtered_df = pd.DataFrame(data)\n")
    f.write("print(filtered_df)\n")

print(f"\nFiltered DataFrame saved to: {filename}")
