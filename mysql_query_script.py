import mysql.connector
from mysql.connector import Error
import uuid

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    Replace the connection details and query with your own.
    """
    connection = None
    try:
        # --- Replace these details with your actual database configuration ---
        connection = mysql.connector.connect(
            host='localhost',          # e.g., 'localhost', '127.0.0.1', or an IP address
            database='your_database',  # e.g., 'myapp', 'test_db'
            user='your_username',      # e.g., 'root', 'myuser'
            password='your_password'   # e.g., 'secret_password'
        )

        if connection.is_connected():
            print("Successfully connected to the database")
            cursor = connection.cursor()
            
            # Replace 'your_table' and 'your_columns' with actual names
            select_query = "SELECT * FROM your_table LIMIT 5;" 
            cursor.execute(select_query)

            records = cursor.fetchall()
            print("Records from the table:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    # Generate a random ID to simulate a "random" file name script characteristic
    random_id = str(uuid.uuid4())
    print(f"--- Executing Query Script (Run ID: {random_id[:8]}) ---")
    execute_select_query()
    print("--- Script Execution Complete ---")
