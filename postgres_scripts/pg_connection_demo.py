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
from dotenv import load_dotenv

# Load environment variables from .env file (if it exists)
load_dotenv()

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_postgres():
    """Establish a connection to PostgreSQL database."""
    try:
        # Database connection parameters
        # In production, these should be stored in environment variables
        conn_params = {
            'dbname': os.getenv('DB_NAME', 'testdb'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'host': os.getenv('DB_HOST', 'localhost'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish connection
        print("Connecting to PostgreSQL database...")
        conn = psycopg2.connect(**conn_params)
        print("Connected successfully!")
        
        # Create a cursor
        cur = conn.cursor()
        
        # Execute a simple query
        cur.execute("SELECT version();")
        db_version = cur.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cur.close()
        conn.close()
        print("Connection closed.")
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
    except Exception as e:
        print(f"Unexpected error: {e}")

if __name__ == "__main__":
    # Generate a random table name for demonstration
    random_table_name = generate_random_string(8)
    print(f"Random identifier: {random_table_name}")
    
    # Connect to database
    connect_to_postgres()