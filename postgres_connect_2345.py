import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database credentials
    connection = psycopg2.connect(
        user="your_username",
        password="your_password",
        host="your_host",  # e.g., 'localhost' or an IP address
        port="5432",       # default PostgreSQL port
        database="your_database_name"
    )

    cursor = connection.cursor()
    # Print PostgreSQL version
    cursor.execute("SELECT version();")
    db_version = cursor.fetchone()
    print(f"Successfully connected to PostgreSQL database. Version: {db_version[0]}")

    # Example: Execute a simple query
    # cursor.execute("SELECT * FROM your_table_name LIMIT 5;")
    # records = cursor.fetchall()
    # for row in records:
    #   print(row)

    return connection, cursor

  except (Exception, psycopg2.Error) as error:
    print(f"Error while connecting to PostgreSQL: {error}")
    return None, None

def close_connection(connection, cursor):
  """Closes the connection to the PostgreSQL database."""
  if connection:
    cursor.close()
    connection.close()
    print("PostgreSQL connection is closed.")

if __name__ == "__main__":
  conn, cur = connect_to_db()
  if conn and cur:
    # Perform database operations here
    close_connection(conn, cur)