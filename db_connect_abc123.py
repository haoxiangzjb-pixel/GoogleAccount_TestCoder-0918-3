import psycopg2
from psycopg2 import sql

# Database connection parameters
DB_PARAMS = {
    'dbname': 'your_database_name',
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',  # or the host address of your database
    'port': '5432'        # default PostgreSQL port
}

def connect_to_db():
    """
    Connects to the PostgreSQL database using psycopg2.
    Returns the connection object if successful, otherwise None.
    """
    try:
        print("Connecting to the database...")
        connection = psycopg2.connect(**DB_PARAMS)
        print("Connection successful!")
        return connection
    except psycopg2.OperationalError as e:
        print(f"Error connecting to database: {e}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None

def main():
    conn = connect_to_db()
    if conn:
        print("Connected to the database successfully.")
        # Example: Execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close connections
        cursor.close()
        conn.close()
        print("Database connection closed.")
    else:
        print("Failed to connect to the database.")

if __name__ == "__main__":
    main()