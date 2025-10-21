import sqlite3
import os

def create_table():
    # Connect to SQLite database (creates the file if it doesn't exist)
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Commit the changes
    conn.commit()
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 'alice@example.com', 30),
        ('Bob Smith', 'bob@example.com', 25),
        ('Charlie Brown', 'charlie@example.com', 35)
    ]
    
    cursor.executemany('INSERT OR IGNORE INTO users (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit the changes
    conn.commit()
    
    # Query the data to confirm
    cursor.execute('SELECT * FROM users')
    rows = cursor.fetchall()
    
    print(f"Table 'users' created successfully with {len(rows)} sample records:")
    for row in rows:
        print(row)
    
    # Close the connection
    conn.close()
    
    print(f"Database file: {os.path.abspath('example.db')}")
    
if __name__ == "__main__":
    create_table()