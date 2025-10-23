import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would typically come from environment variables or config
        connection_params = {
            'host': 'localhost',      # or your PostgreSQL server address
            'database': 'your_database_name',
            'user': 'your_username',
            'password': 'your_password',
            'port': '5432'            # default PostgreSQL port
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed")
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    connect_to_postgres()