import mysql.connector
import os
import uuid

# Generate a random filename for the output
random_filename = f"query_results_{uuid.uuid4().hex}.txt"

# Database connection details (these would typically come from environment variables or a config file)
config = {
    'user': os.getenv('DB_USER', 'your_username'),
    'password': os.getenv('DB_PASSWORD', 'your_password'),
    'host': os.getenv('DB_HOST', 'localhost'),
    'database': os.getenv('DB_NAME', 'your_database'),
    'raise_on_warnings': True
}

try:
    # Establish the connection
    cnx = mysql.connector.connect(**config)
    cursor = cnx.cursor()

    # Example SELECT query - modify this as needed
    query = "SELECT * FROM your_table_name LIMIT 10;"
    cursor.execute(query)

    # Fetch all results
    results = cursor.fetchall()

    # Optionally, get column names
    column_names = [i[0] for i in cursor.description]

    # Write results to the randomly named file
    with open(random_filename, 'w') as f:
        # Write column headers
        f.write("\t".join(column_names) + "\n")
        # Write rows
        for row in results:
            f.write("\t".join(str(col) for col in row) + "\n")

    print(f"Query results saved to {random_filename}")

except mysql.connector.Error as err:
    print(f"Error: {err}")
finally:
    # Close connections
    if 'cursor' in locals():
        cursor.close()
    if 'cnx' in locals() and cnx.is_connected():
        cnx.close()
        print("MySQL connection is closed.")