import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 32, 18, 47, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'Salary': [50000, 65000, 30000, 80000, 45000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people older than 25)
filtered_df = df[df['Age'] > 25]
print("\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Generate a random filename
def generate_random_filename(length=10):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for _ in range(length)) + '.py'

# Save the filtered DataFrame to a randomly named .py file
filename = generate_random_filename()
with open(filename, 'w') as f:
    f.write("# Filtered DataFrame Results\n")
    f.write(f"filtered_data = {filtered_df.to_dict('records')}\n")
    f.write(f"print('Filtered data: {filtered_df.shape[0]} records')\n")

print(f"\nFiltered DataFrame saved to {filename}")