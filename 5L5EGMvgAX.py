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

def generate_random_string(length=8):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_postgresql():
    """Establish a connection to PostgreSQL database."""
    try:
        # Database connection parameters
        # Note: In production, these should be stored in environment variables
        connection_params = {
            'host': os.environ.get('DB_HOST', 'localhost'),
            'port': os.environ.get('DB_PORT', '5432'),
            'database': os.environ.get('DB_NAME', 'postgres'),
            'user': os.environ.get('DB_USER', 'postgres'),
            'password': os.environ.get('DB_PASSWORD', 'password')
        }
        
        # Establishing the connection
        conn = psycopg2.connect(**connection_params)
        print("Connected to PostgreSQL database successfully!")
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        
        # Fetch result
        record = cursor.fetchone()
        print("You are connected to - ", record, "\n")
        
        # Close the connection
        cursor.close()
        conn.close()
        print("PostgreSQL connection is closed")
        
    except (Exception, psycopg2.Error) as error:
        print("Error while connecting to PostgreSQL", error)

if __name__ == "__main__":
    print("PostgreSQL Connection Test")
    print("=" * 30)
    connect_to_postgresql()