import psycopg2
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_postgres_connection_script():
    """Create a Python script that connects to PostgreSQL using psycopg2"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # PostgreSQL connection script content
    script_content = '''import psycopg2

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    # Connect to the database
    success = connect_to_postgres()
    
    if success:
        print("Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL.")
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created PostgreSQL connection script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_postgres_connection_script()
    print(f"Randomly named .py file created: {created_file}")