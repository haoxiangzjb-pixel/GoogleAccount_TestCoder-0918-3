import pandas as pd
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 28, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: filter for Age > 27)
filtered_df = df[df['Age'] > 27]

# Generate a random filename
filename = generate_random_filename()

# Save the filtered DataFrame to the randomly named Python file
# This example saves the DataFrame as a string representation.
# A more common use case might be saving to CSV, JSON, etc.
with open(filename, 'w') as f:
    f.write("# Filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")
    f.write("df = pd.DataFrame(filtered_data)\n")
    f.write("print(df)\n")

print(f"Filtered DataFrame saved to {filename}")
print(filtered_df)
