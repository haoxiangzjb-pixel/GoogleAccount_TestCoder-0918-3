import pandas as pd
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(10))
    return f"{random_string}.py"

def create_and_save_filtered_df():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
        'Age': [25, 30, 35, 40, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame (e.g., Age > 25)
    filtered_df = df[df['Age'] > 25]

    # Generate a random filename
    filename = generate_random_filename()

    # Save the filtered DataFrame to the randomly named .py file
    # This example saves it as a string representation of the DataFrame
    with open(filename, 'w') as f:
        f.write("# Filtered DataFrame\n")
        f.write("import pandas as pd\n\n")
        f.write("filtered_data = ")
        f.write(filtered_df.to_string(index=False))
        f.write("\n\n# Convert string representation back to a DataFrame if needed\n")
        f.write("# df_from_file = pd.DataFrame([line.split() for line in filtered_data.split('\\n')[2:]], columns=['Name', 'Age', 'City'])\n")

    print(f"Filtered DataFrame saved to {filename}")

if __name__ == "__main__":
    create_and_save_filtered_df()
