import pandas as pd
import random
import string
import os

def filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 32],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 65000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    print("Filtered DataFrame (Age > 29):")
    print(filtered_df)
    
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def save_script_with_random_name():
    # Get the current script content
    script_content = '''import pandas as pd

def filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 32],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 65000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    print("Filtered DataFrame (Age > 29):")
    print(filtered_df)
    
    return filtered_df

# Execute the function
if __name__ == "__main__":
    result = filter_dataframe()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, demonstrate the filtering functionality
    filtered_data = filter_dataframe()
    print()
    
    # Then save the script with a random name
    random_file = save_script_with_random_name()
    print(f"Successfully created {random_file} with filtered DataFrame functionality")