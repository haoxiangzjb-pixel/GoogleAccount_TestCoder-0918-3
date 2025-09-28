import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database details
    connection = psycopg2.connect(
        host="localhost",      # e.g., "localhost" or an IP address
        database="your_db_name",
        user="your_username",
        password="your_password",
        port="5432"          # Default PostgreSQL port
    )

    cursor = connection.cursor()

    # Example: Print PostgreSQL version
    cursor.execute('SELECT version();')
    db_version = cursor.fetchone()
    print(f"Connected to PostgreSQL database. Version: {db_version[0]}")

    return connection, cursor

  except (Exception, psycopg2.Error) as error:
    print(f"Error while connecting to PostgreSQL: {error}")
    return None, None

def close_connection(connection, cursor):
  """Closes the database connection and cursor."""
  if cursor:
    cursor.close()
  if connection:
    connection.close()
    print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    conn, cur = connect_to_db()
    if conn and cur:
        # Perform database operations here
        # For example, querying data
        # cur.execute("SELECT * FROM your_table_name;")
        # records = cur.fetchall()
        # print(records)
        close_connection(conn, cur)
