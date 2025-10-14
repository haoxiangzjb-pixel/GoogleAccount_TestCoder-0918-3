import pandas as pd
import random
import string
import os

def generate_random_filename(ext=".py"):
    """Generates a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"filtered_data_{random_string}{ext}"

def create_and_save_filtered_df():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 30, 22],
        'City': ['New York', 'London', 'Paris', 'London', 'Tokyo']
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame (example: Age > 25)
    filtered_df = df[df['Age'] > 25]

    # Generate a random filename
    filename = generate_random_filename()

    # Create the Python script content
    script_content = f'''import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}
df = pd.DataFrame(data)

# Save to CSV as an example of using the filtered data
df.to_csv('filtered_output.csv', index=False)

print("Filtered DataFrame saved to {{df}}.")
'''
    # Write the script to the randomly named file
    with open(filename, 'w') as f:
        f.write(script_content)

    print(f"Python script created and saved as {filename}")
    return filename

if __name__ == "__main__":
    # Ensure pandas is available
    try:
        import pandas
    except ImportError:
        print("Pandas is not installed. Installing...")
        import subprocess
        subprocess.check_call(["pip", "install", "pandas"])
        import pandas

    created_file = create_and_save_filtered_df()
    print(f"Script execution complete. File created: {created_file}")
