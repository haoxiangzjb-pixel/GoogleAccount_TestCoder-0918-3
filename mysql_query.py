import mysql.connector
from mysql.connector import Error
import uuid

# Generate a random filename
random_filename = f"query_result_{uuid.uuid4().hex}.txt"

try:
    # Establish the connection
    connection = mysql.connector.connect(
        host='localhost',  # Replace with your host
        database='your_database',  # Replace with your database name
        user='your_username',  # Replace with your MySQL username
        password='your_password'  # Replace with your MySQL password
    )

    if connection.is_connected():
        cursor = connection.cursor()
        # Execute the SELECT query
        query = "SELECT * FROM your_table;"  # Replace with your query
        cursor.execute(query)

        # Fetch all results
        records = cursor.fetchall()

        # Write results to the randomly named file
        with open(random_filename, 'w') as file:
            for row in records:
                file.write(str(row) + '\n')

        print(f"Query results saved to {random_filename}")

except Error as e:
    print(f"Error while connecting to MySQL: {e}")

finally:
    # Close the connection
    if connection.is_connected():
        cursor.close()
        connection.close()
        print("MySQL connection is closed")