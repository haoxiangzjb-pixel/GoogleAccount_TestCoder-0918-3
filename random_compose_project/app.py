from flask import Flask
import psycopg2
import os

app = Flask(__name__)

@app.route('/')
def hello():
    # Simple check to see if we can connect to the database
    try:
        conn = psycopg2.connect(os.environ.get('DATABASE_URL'))
        conn.close()
        return "Hello! Successfully connected to the database."
    except Exception as e:
        return f"Hello! But couldn't connect to the database: {e}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)