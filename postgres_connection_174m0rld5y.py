#!/usr/bin/env python3
"""
PostgreSQL Connection Script
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import random
import string
import os

def generate_random_filename():
    """Generate a random filename for our script"""
    chars = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(chars) for _ in range(10))
    return f"postgres_connection_{random_string}.py"

def connect_to_postgres():
    """Establish a connection to PostgreSQL database"""
    try:
        # Database connection parameters
        # Note: In a real application, you should use environment variables or a config file
        connection_params = {
            'host': os.environ.get('DB_HOST', 'localhost'),
            'database': os.environ.get('DB_NAME', 'postgres'),
            'user': os.environ.get('DB_USER', 'postgres'),
            'password': os.environ.get('DB_PASSWORD', ''),
            'port': os.environ.get('DB_PORT', '5432')
        }
        
        # Establish connection
        connection = psycopg2.connect(**connection_params)
        cursor = connection.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("Connected to PostgreSQL successfully!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close connections
        cursor.close()
        connection.close()
        print("Connection closed.")
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

def main():
    """Main function"""
    print("PostgreSQL Connection Test")
    print("=" * 30)
    connect_to_postgres()

if __name__ == "__main__":
    main()