import pandas as pd
import random
import string
import os

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_and_filter_data():
    """Creates a sample DataFrame, filters it, and saves the script to a random .py file."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame (e.g., Age > 26)
    filtered_df = df[df['Age'] > 26]

    # Generate a random filename
    filename = generate_random_filename()

    # Content of the script to be saved
    script_content = f'''import pandas as pd

# This script was generated automatically.
# Filtered DataFrame based on Age > 26:
data = {filtered_df.to_dict('records')}
df = pd.DataFrame(data)
print(df)
'''

    # Write the script content to the randomly named file
    with open(filename, 'w') as f:
        f.write(script_content)

    print(f"Script saved to {filename}")
    print("Filtered DataFrame:")
    print(filtered_df)

if __name__ == "__main__":
    create_and_filter_data()
