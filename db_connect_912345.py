import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database details
    connection_params = {
        'host': 'localhost',      # e.g., 'localhost' or an IP address
        'database': 'your_db',    # your database name
        'user': 'your_user',      # your database user
        'password': 'your_pass',  # your database password
        'port': '5432'            # default PostgreSQL port
    }

    connection = psycopg2.connect(**connection_params)
    print("Successfully connected to the database!")
    return connection

  except psycopg2.OperationalError as e:
    print(f"Error connecting to database: {e}")
    return None

if __name__ == "__main__":
    conn = connect_to_db()
    if conn:
        cursor = conn.cursor()
        # Example query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        cursor.close()
        conn.close()
        print("Database connection closed.")
    else:
        print("Failed to establish a database connection.")