import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 28, 32],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)

# Filter the DataFrame (example: people older than 30)
filtered_df = df[df['Age'] > 30]

print("\nFiltered DataFrame (Age > 30):")
print(filtered_df)

# Generate a random filename
def generate_random_filename(length=10):
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for _ in range(length))
    return random_name + '.py'

# Generate random filename
filename = generate_random_filename()
print(f"\nSaving to file: {filename}")

# Save the script to the randomly named file
with open(filename, 'w') as f:
    f.write("# This script was generated automatically\n")
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame\n")
    f.write("data = ")
    f.write(filtered_df.to_dict().__str__())
    f.write("\nfiltered_df = pd.DataFrame(data)\n")
    f.write("print(filtered_df)\n")

print("File saved successfully!")