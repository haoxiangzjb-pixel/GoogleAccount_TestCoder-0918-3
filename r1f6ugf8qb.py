import mysql.connector

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Establish MySQL connection
        connection = mysql.connector.connect(
            host='localhost',  # Change this to your MySQL host
            database='your_database',  # Change this to your database name
            user='your_username',  # Change this to your MySQL username
            password='your_password'  # Change this to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query
            # You can modify this query as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change your_table to actual table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print the records
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()
