import pandas as pd
import random
import string
import os

def create_filtered_dataframe_script():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'George', 'Helen'],
        'Age': [25, 30, 35, 28, 32, 27, 40, 29],
        'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Chicago', 'Boston', 'Miami', 'Seattle'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 80000, 58000]
    }

    df = pd.DataFrame(data)

    # Filter the DataFrame: People older than 29 in cities other than Los Angeles and Boston
    filtered_df = df[(df['Age'] > 29) & (~df['City'].isin(['Los Angeles', 'Boston']))]

    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (Age > 29 and City not in Los Angeles or Boston):")
    print(filtered_df)

    # Generate a random filename
    random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

    # Create the content for the new file
    file_content = f'''# This file was generated with filtered DataFrame data
import pandas as pd

# Filtered DataFrame data
data = {filtered_df.to_dict('records')}

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame loaded from generated file:")
print(filtered_df)
'''

    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)

    print(f"\nFiltered DataFrame has been saved to '{random_filename}'")
    return random_filename

if __name__ == "__main__":
    created_file = create_filtered_dataframe_script()
    print(f"Successfully created: {created_file}")