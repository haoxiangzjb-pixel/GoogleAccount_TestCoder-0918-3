import mysql.connector
from mysql.connector import Error

def execute_select_query():
    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual query
            select_query = "SELECT * FROM your_table LIMIT 10"
            
            cursor.execute(select_query)
            records = cursor.fetchall()
            
            print(f'Number of records: {len(records)}')
            for row in records:
                print(row)
                
    except Error as e:
        print(f'Error while connecting to MySQL: {e}')
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print('MySQL connection is closed')

if __name__ == '__main__':
    execute_select_query()
