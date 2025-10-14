import pandas as pd
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_and_save_filtered_data():
    # Sample data
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame (example: age greater than 26)
    filtered_df = df[df['Age'] > 26]

    # Generate a random filename
    filename = generate_random_filename()

    # Save the filtered DataFrame to the randomly named Python file as a string representation
    with open(filename, 'w') as f:
        f.write("# Filtered DataFrame saved as a string representation\n")
        f.write("import pandas as pd\n\n")
        f.write(f"filtered_data = {filtered_df.to_string()}\n")
        f.write(f"print('Filtered data saved in {filename}')\n")
        f.write("print(filtered_data)\n")

    print(f"Script created and saved as {filename}")

if __name__ == "__main__":
    create_and_save_filtered_data()
