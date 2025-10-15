import mysql.connector
from mysql.connector import Error
import random
import string

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',  # Change this to your MySQL host
            database='your_database',  # Change this to your database name
            user='your_username',  # Change this to your MySQL username
            password='your_password'  # Change this to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify this according to your table structure
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change 'your_table' to your actual table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_table_name():
    """
    Generates a random table name for demonstration purposes
    """
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    execute_select_query()