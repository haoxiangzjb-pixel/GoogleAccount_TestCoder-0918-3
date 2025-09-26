import mysql.connector
import uuid

def execute_select_query():
    # Configuration for connecting to the database
    config = {
        'user': 'your_username',
        'password': 'your_password',
        'host': 'localhost',  # or your host address
        'database': 'your_database_name',
        'raise_on_warnings': True
    }

    # Establish the connection
    cnx = mysql.connector.connect(**config)
    cursor = cnx.cursor()

    # Example SELECT query
    query = "SELECT * FROM your_table_name LIMIT 10;"
    cursor.execute(query)

    # Fetch all results
    results = cursor.fetchall()

    # Print results (or process them as needed)
    for row in results:
        print(row)

    # Close connections
    cursor.close()
    cnx.close()

if __name__ == "__main__":
    execute_select_query()