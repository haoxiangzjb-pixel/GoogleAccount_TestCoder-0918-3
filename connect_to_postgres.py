import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to a PostgreSQL database and prints the connection status."""
  try:
    # Replace these connection parameters with your actual database credentials
    connection = psycopg2.connect(
        host="localhost",      # e.g., "localhost" or an IP address
        database="your_db_name",
        user="your_username",
        password="your_password",
        port=5432              # default PostgreSQL port
    )

    cursor = connection.cursor()
    # Execute a simple query to test the connection
    cursor.execute('SELECT version();')
    db_version = cursor.fetchone()
    print("Successfully connected to PostgreSQL database!")
    print(f"PostgreSQL database version: {db_version[0]}")

    # Close the cursor and connection
    cursor.close()
    connection.close()

  except (Exception, psycopg2.Error) as error:
    print(f"Error while connecting to PostgreSQL: {error}")

if __name__ == "__main__":
    connect_to_db()