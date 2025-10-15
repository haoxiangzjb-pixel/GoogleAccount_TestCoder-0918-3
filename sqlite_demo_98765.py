import sqlite3
import random
import string

def create_sample_database():
    """Creates a SQLite database with a sample table"""
    # Generate random database and table names
    db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=5)) + '.db'
    table_name = 'users_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=4))
    
    # Connect to database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create table
    cursor.execute(f"""
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY,
            username TEXT NOT NULL UNIQUE,
            full_name TEXT,
            age INTEGER,
            registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    """)
    
    # Insert sample records
    sample_users = [
        ("alice123", "Alice Johnson", 28),
        ("bob456", "Bob Wilson", 35),
        ("charlie789", "Charlie Brown", 22)
    ]
    
    cursor.executemany(f"INSERT INTO {table_name} (username, full_name, age) VALUES (?, ?, ?)", sample_users)
    
    # Commit and close
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created with table '{table_name}'")
    print(f"Inserted {len(sample_users)} sample records")

if __name__ == "__main__":
    create_sample_database()