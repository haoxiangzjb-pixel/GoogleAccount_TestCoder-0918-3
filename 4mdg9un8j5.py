import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL connections using psycopg2
    """
    
    def __init__(self, host: str = None, database: str = None, user: str = None, 
                 password: str = None, port: int = 5432):
        """
        Initialize the PostgreSQL connection parameters
        
        Args:
            host: PostgreSQL server host
            database: Database name
            user: Username
            password: Password
            port: Port number (default 5432)
        """
        # Use environment variables if parameters are not provided
        self.host = host or os.getenv('POSTGRES_HOST', 'localhost')
        self.database = database or os.getenv('POSTGRES_DB', 'postgres')
        self.user = user or os.getenv('POSTGRES_USER', 'postgres')
        self.password = password or os.getenv('POSTGRES_PASSWORD', '')
        self.port = port
        
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish connection to PostgreSQL database
        
        Returns:
            bool: True if connection successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: tuple = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query to execute
            params: Parameters for the query (optional)
            
        Returns:
            List of tuples containing query results
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_update(self, query: str, params: tuple = None) -> bool:
        """
        Execute an INSERT, UPDATE, or DELETE query
        
        Args:
            query: SQL query to execute
            params: Parameters for the query (optional)
            
        Returns:
            bool: True if execution successful, False otherwise
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing update: {e}")
            self.connection.rollback()
            return False
    
    def close(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


def main():
    """
    Example usage of the PostgreSQLConnection class
    """
    # Create a connection instance
    # You can pass connection parameters directly or use environment variables
    db = PostgreSQLConnection(
        host="localhost",      # Replace with your host
        database="your_db",    # Replace with your database name
        user="your_user",      # Replace with your username
        password="your_pass"   # Replace with your password
    )
    
    # Connect to the database
    if db.connect():
        # Example query
        result = db.execute_query("SELECT version();")
        if result:
            print("Database version:", result[0][0])
        
        # Close the connection
        db.close()


if __name__ == "__main__":
    main()