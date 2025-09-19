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

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_db():
    """Establish a connection to the PostgreSQL database."""
    try:
        # Database connection parameters
        # Note: In a production environment, you should use environment variables
        # or a configuration file to store these credentials
        connection = psycopg2.connect(
            host="localhost",
            database="testdb",
            user="postgres",
            password="password",
            port="5432"
        )
        
        print("Connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        
        # Fetch result
        record = cursor.fetchone()
        print("You are connected to - ", record, "\n")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed")
        
    except (Exception, psycopg2.Error) as error:
        print("Error while connecting to PostgreSQL", error)
        
def create_sample_table():
    """Create a sample table in the database."""
    try:
        connection = psycopg2.connect(
            host="localhost",
            database="testdb",
            user="postgres",
            password="password",
            port="5432"
        )
        
        cursor = connection.cursor()
        
        # Create table query
        create_table_query = '''
        CREATE TABLE IF NOT EXISTS employees (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            department VARCHAR(50),
            salary DECIMAL(10, 2)
        );
        '''
        
        # Execute the query
        cursor.execute(create_table_query)
        connection.commit()
        print("Table 'employees' created successfully")
        
        # Insert sample data
        insert_query = '''
        INSERT INTO employees (name, department, salary) VALUES
        ('John Doe', 'Engineering', 75000.00),
        ('Jane Smith', 'Marketing', 65000.00),
        ('Mike Johnson', 'Sales', 55000.00);
        '''
        
        cursor.execute(insert_query)
        connection.commit()
        print("Sample data inserted successfully")
        
        # Query the data
        cursor.execute("SELECT * FROM employees;")
        records = cursor.fetchall()
        
        print("Employee records:")
        for row in records:
            print(f"ID: {row[0]}, Name: {row[1]}, Department: {row[2]}, Salary: {row[3]}")
            
        cursor.close()
        connection.close()
        
    except (Exception, psycopg2.Error) as error:
        print("Error while connecting to PostgreSQL", error)

if __name__ == "__main__":
    # Generate a random string for demonstration
    random_str = generate_random_string()
    print(f"Random string: {random_str}")
    
    # Connect to database
    connect_to_db()
    
    # Create sample table and data
    create_sample_table()