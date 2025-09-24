import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database credentials
    connection_params = {
        'host': 'localhost',      # e.g., 'localhost', '127.0.0.1', or a remote address
        'database': 'your_db',    # your database name
        'user': 'your_user',      # your database username
        'password': 'your_pass',  # your database password
        'port': '5432'            # default PostgreSQL port
    }

    connection = psycopg2.connect(**connection_params)
    print("Successfully connected to the database!")
    return connection

  except psycopg2.OperationalError as e:
    print(f"Error connecting to database: {e}")
    return None

def main():
  conn = connect_to_db()
  if conn:
    # Perform database operations here
    # For example, creating a cursor:
    # cursor = conn.cursor()
    # ... your queries ...
    # cursor.close()
    conn.close()
    print("Connection closed.")

if __name__ == "__main__":
  main()