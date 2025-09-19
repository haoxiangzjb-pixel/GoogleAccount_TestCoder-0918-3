#!/usr/bin/env python3
"""
PostgreSQL Connection Script
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql

def connect_to_postgres():
    """
    Establishes a connection to a PostgreSQL database.
    
    Returns:
        connection: A connection object to the PostgreSQL database
    """
    try:
        # Database connection parameters
        # Please update these with your actual database credentials
        connection = psycopg2.connect(
            host="localhost",        # Database host
            database="your_database", # Database name
            user="your_username",     # Database user
            password="your_password", # User password
            port="5432"              # Database port (default is 5432)
        )
        
        print("Connected to PostgreSQL database successfully!")
        return connection
        
    except (Exception, psycopg2.Error) as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return None

def close_connection(connection):
    """
    Closes the database connection.
    
    Args:
        connection: The connection object to close
    """
    if connection:
        connection.close()
        print("PostgreSQL connection is closed.")

def main():
    """
    Main function to demonstrate database connection.
    """
    # Connect to the database
    conn = connect_to_postgres()
    
    if conn:
        # You can perform database operations here
        # For example, create a cursor and execute queries
        cursor = conn.cursor()
        
        # Example query to get database version
        cursor.execute("SELECT version();")
        record = cursor.fetchone()
        print(f"PostgreSQL version: {record}")
        
        # Close cursor
        cursor.close()
        
        # Close connection
        close_connection(conn)

if __name__ == "__main__":
    main()