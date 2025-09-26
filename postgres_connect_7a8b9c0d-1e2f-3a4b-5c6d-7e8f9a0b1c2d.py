#!/usr/bin/env python3
"""
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql


def connect_to_db():
    """
    Connects to the PostgreSQL database.

    Returns:
        conn: A psycopg2 connection object.
    """
    # Replace these connection parameters with your actual database details
    connection_params = {
        'host': 'localhost',  # or the IP address of your database server
        'database': 'your_database_name',
        'user': 'your_username',
        'password': 'your_password',
        'port': '5432'  # default PostgreSQL port
    }

    try:
        print("Attempting to connect to PostgreSQL...")
        conn = psycopg2.connect(**connection_params)
        print("Connection successful!")
        return conn
    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def main():
    """
    Main function to execute the script logic.
    """
    conn = connect_to_db()
    if conn:
        print("Connected to the database successfully.")
        # Example: Create a cursor and execute a simple query
        cur = conn.cursor()
        cur.execute('SELECT version();')
        db_version = cur.fetchone()
        print(f"PostgreSQL Database version: {db_version[0]}")

        # Close the cursor and connection
        cur.close()
        conn.close()
        print("Database connection closed.")
    else:
        print("Failed to establish a database connection.")


if __name__ == "__main__":
    main()