#!/usr/bin/env python3
"""
MySQL SELECT Query Script

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def connect_to_mysql(
    host: str = "localhost",
    database: str = "testdb",
    user: str = "root",
    password: str = ""
) -> Optional[mysql.connector.connection.MySQLConnection]:
    """
    Establish a connection to the MySQL database.
    
    Args:
        host: MySQL server host
        database: Database name
        user: MySQL username
        password: MySQL password
    
    Returns:
        MySQLConnection object or None if connection fails
    """
    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None


def execute_select_query(connection: mysql.connector.connection.MySQLConnection, query: str) -> List[Tuple]:
    """
    Execute a SELECT query on the provided MySQL connection.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully. Found {len(records)} records.")
        print("Columns:", column_names)
        
        return records
        
    except Error as e:
        print(f"Error executing query: {e}")
        return []
    
    finally:
        if cursor:
            cursor.close()


def print_results(results: List[Tuple], limit: int = 10):
    """
    Print query results in a formatted way.
    
    Args:
        results: List of tuples containing query results
        limit: Maximum number of rows to print
    """
    if not results:
        print("No results to display.")
        return
    
    print("\nQuery Results:")
    print("-" * 50)
    
    # Print up to 'limit' results
    for i, row in enumerate(results[:limit]):
        print(f"Row {i+1}: {row}")
    
    if len(results) > limit:
        print(f"... and {len(results) - limit} more rows")


def main():
    """
    Main function to demonstrate MySQL SELECT query execution.
    """
    # Connection parameters - you may want to set these as environment variables
    host = os.getenv("MYSQL_HOST", "localhost")
    database = os.getenv("MYSQL_DATABASE", "testdb")
    user = os.getenv("MYSQL_USER", "root")
    password = os.getenv("MYSQL_PASSWORD", "")
    
    # Connect to MySQL
    connection = connect_to_mysql(host, database, user, password)
    
    if not connection:
        print("Failed to connect to MySQL. Exiting.")
        return
    
    try:
        # Example SELECT query - you can modify this as needed
        select_query = "SELECT * FROM users LIMIT 10;"  # Replace 'users' with your table name
        
        # Execute the SELECT query
        results = execute_select_query(connection, select_query)
        
        # Print the results
        print_results(results)
        
    finally:
        # Close the connection
        if connection.is_connected():
            connection.close()
            print("\nMySQL connection closed.")


if __name__ == "__main__":
    main()