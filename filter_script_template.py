import pandas as pd
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"filtered_data_{random_chars}.py"

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it"""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 40],
        'City': ['New York', 'London', 'Paris', 'New York', 'London', 'Tokyo'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 80000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    
    # Filter the DataFrame (example: people older than 30 with salary > 60000)
    filtered_df = df[(df['Age'] > 30) & (df['Salary'] > 60000)]
    
    print("\nFiltered DataFrame (Age > 30 and Salary > 60000):")
    print(filtered_df)
    
    return df, filtered_df

def save_script_with_random_name():
    """Save this script with a random filename"""
    filename = generate_random_filename()
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new file
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"\nSaving script as: {filename}")
    return filename

if __name__ == "__main__":
    # Create and filter the DataFrame
    original_df, filtered_df = create_and_filter_dataframe()
    
    # Generate random filename
    filename = save_script_with_random_name()
    
    print(f"\nProcess completed. Script would be saved as: {filename}")