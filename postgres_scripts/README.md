# PostgreSQL Connection Script

This directory contains a Python script that demonstrates how to connect to a PostgreSQL database using the psycopg2 library.

## Files

- `pg_connection_demo.py` - The main script that connects to PostgreSQL

## Requirements

- Python 3.x
- psycopg2-binary
- python-dotenv (optional, for environment variable support)

## Installation

```bash
pip install psycopg2-binary python-dotenv
```

## Usage

1. Make sure you have a PostgreSQL server running
2. Update the connection parameters in the script or set environment variables:
   - DB_NAME (default: testdb)
   - DB_USER (default: postgres)
   - DB_PASSWORD (default: password)
   - DB_HOST (default: localhost)
   - DB_PORT (default: 5432)
3. Run the script:

```bash
python pg_connection_demo.py
```

## What the Script Does

1. Generates a random string identifier
2. Connects to a PostgreSQL database using the provided credentials
3. Executes a simple query to get the PostgreSQL version
4. Closes the connection

This is a basic example that can be extended for more complex database operations.