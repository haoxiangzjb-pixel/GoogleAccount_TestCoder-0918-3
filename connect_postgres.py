import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connect to your postgres DB
    conn = psycopg2.connect(
        dbname="your_database_name",
        user="your_username",
        password="your_password",
        host="your_host",  # e.g., 'localhost' or an IP address
        port="5432"        # default PostgreSQL port
    )

    # Open a cursor to perform database operations
    cur = conn.cursor()

    # Execute a query
    cur.execute("SELECT version();")

    # Retrieve query results
    db_version = cur.fetchone()
    print(f"Connected to PostgreSQL database. Version: {db_version[0]}")

    # Close communications with the database
    cur.close()
    conn.close()
    print("Database connection closed.")

  except psycopg2.Error as e:
    print(f"An error occurred while connecting to the database: {e}")
    return None

if __name__ == "__main__":
    connect_to_db()