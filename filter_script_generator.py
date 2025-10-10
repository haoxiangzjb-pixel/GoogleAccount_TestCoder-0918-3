import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 45],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
}
df = pd.DataFrame(data)

# Filter the DataFrame
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_filename = "filtered_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".py"

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write(f"# Filtered DataFrame saved on {pd.Timestamp.now()}\n\n")
    f.write("import pandas as pd\n\n")
    f.write("# Data\n")
    f.write(f"data = {filtered_df.to_dict('records')}\n")
    f.write("# Convert to DataFrame\n")
    f.write("df = pd.DataFrame(data)\n")
    f.write("print(df)\n")

print(f"Filtered DataFrame saved to {random_filename}")