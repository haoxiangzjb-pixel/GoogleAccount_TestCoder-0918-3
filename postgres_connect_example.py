import psycopg2
from psycopg2 import sql

def connect_to_db():
    """Connects to the PostgreSQL database."""
    try:
        # Replace these connection parameters with your actual database details
        connection = psycopg2.connect(
            host="localhost",      # e.g., 'localhost' or an IP address
            database="your_db_name",
            user="your_username",
            password="your_password",
            port=5432              # Default PostgreSQL port
        )
        return connection
    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return None

def main():
    """Main function to demonstrate the connection."""
    conn = connect_to_db()
    if conn:
        print("Successfully connected to the database!")
        # Example: Create a cursor and execute a simple query
        cursor = conn.cursor()
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version}")
        
        # Close connections
        cursor.close()
        conn.close()
        print("Database connection closed.")
    else:
        print("Failed to connect to the database.")

if __name__ == "__main__":
    main()