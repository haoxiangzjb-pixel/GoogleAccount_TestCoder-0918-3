"""
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
Make sure to install psycopg2 before running this script (pip install psycopg2).
"""

import psycopg2
from psycopg2 import sql

# Database connection parameters
DB_PARAMS = {
    'dbname': 'your_database_name',
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',  # or the host address of your PostgreSQL server
    'port': '5432'        # default PostgreSQL port
}

def connect_to_db():
    """Attempts to connect to the PostgreSQL database."""
    try:
        print("Attempting to connect to the database...")
        connection = psycopg2.connect(**DB_PARAMS)
        print("Connection successful!")
        return connection
    except psycopg2.OperationalError as e:
        print(f"Error connecting to database: {e}")
        return None

def main():
    """Main function to handle the database connection."""
    conn = connect_to_db()
    if conn:
        # Example: Create a cursor and execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL Database Version: {db_version[0]}")

        # Close the cursor and connection
        cursor.close()
        conn.close()
        print("Database connection closed.")

if __name__ == "__main__":
    main()