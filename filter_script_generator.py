import pandas as pd
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.py"

def create_filter_script():
    """Creates the content for the filtering script."""
    script_content = '''import pandas as pd

# Sample DataFrame
data = {
    "Name": ["Alice", "Bob", "Charlie", "David", "Eve"],
    "Age": [25, 30, 35, 28, 22],
    "City": ["New York", "London", "Paris", "Tokyo", "Sydney"]
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., Age > 27)
filtered_df = df[df['Age'] > 27]

print("Filtered DataFrame:")
print(filtered_df)

# Save the filtered DataFrame to a new CSV file
filtered_df.to_csv('filtered_output.csv', index=False)
print("\\nFiltered DataFrame saved to 'filtered_output.csv'.")
'''
    return script_content

if __name__ == "__main__":
    script_content = create_filter_script()
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script created: {random_filename}")
