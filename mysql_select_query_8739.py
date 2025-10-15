import mysql.connector
from mysql.connector import Error
import os
import random
import string

def generate_random_table_name():
    """Generate a random table name for demonstration purposes"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified based on your MySQL setup
        host = os.getenv('MYSQL_HOST', 'localhost')
        database = os.getenv('MYSQL_DATABASE', 'testdb')
        user = os.getenv('MYSQL_USER', 'root')
        password = os.getenv('MYSQL_PASSWORD', 'password')
        port = os.getenv('MYSQL_PORT', 3306)
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            # For demonstration, let's assume there's a table called 'users'
            select_query = "SELECT * FROM users LIMIT 10;"
            
            # Execute the query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            for row in records:
                print(row)
                
            return records, column_names
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None, None
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")

def execute_custom_select_query(query, params=None):
    """
    Execute a custom SELECT query with optional parameters
    
    Args:
        query (str): The SQL SELECT query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: List of records returned by the query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('MYSQL_HOST', 'localhost')
        database = os.getenv('MYSQL_DATABASE', 'testdb')
        user = os.getenv('MYSQL_USER', 'root')
        password = os.getenv('MYSQL_PASSWORD', 'password')
        port = os.getenv('MYSQL_PORT', 3306)
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            cursor = connection.cursor(dictionary=True)  # Use dictionary cursor for easier access
            cursor.execute(query, params or ())
            
            records = cursor.fetchall()
            return records
            
    except Error as e:
        print(f"Error while executing query: {e}")
        return []
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    
    # Example 1: Basic SELECT
    records, columns = execute_mysql_select()
    
    # Example 2: Custom SELECT with parameters (uncomment to use)
    # query = "SELECT id, name, email FROM users WHERE age > %s"
    # params = (18,)
    # results = execute_custom_select_query(query, params)
    # print(f"Custom query results: {results}")