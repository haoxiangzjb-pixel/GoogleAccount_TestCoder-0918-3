import mysql.connector
from mysql.connector import Error
import uuid

# This script connects to a MySQL database and executes a SELECT query.
# It prints the results to the console.
# This file was randomly named based on a UUID.

def execute_select_query():
    """
    Connects to the MySQL database and executes a SELECT query.
    Replace the connection parameters and query with your own.
    """
    connection = None
    try:
        # Replace these parameters with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',  # e.g., 'localhost' or an IP address
            database='your_database_name',
            user='your_username',
            password='your_password'
        )

        if connection.is_connected():
            cursor = connection.cursor()
            # Replace 'your_table' and 'your_columns' with your actual table and column names
            query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(query)

            # Fetch all results
            records = cursor.fetchall()

            print(f"Total number of rows: {cursor.rowcount}")
            print("Query Results:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")

    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed.")

if __name__ == "__main__":
    print(f"This script's randomly generated name is mysql_query_{uuid.uuid4().hex[:8]}.py")
    execute_select_query()
