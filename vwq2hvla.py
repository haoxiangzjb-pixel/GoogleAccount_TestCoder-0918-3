import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    This is a template that can be customized for specific use cases.
    """
    try:
        # Establish connection - update these parameters for your MySQL server
        connection = mysql.connector.connect(
            host='localhost',  # Change as needed
            database='your_database',  # Change as needed
            user='your_username',  # Change as needed
            password='your_password'  # Change as needed
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch results
            records = cursor.fetchall()
            
            print(f"Total number of rows: {cursor.rowcount}")
            print("Column names:", [desc[0] for desc in cursor.description])
            
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()