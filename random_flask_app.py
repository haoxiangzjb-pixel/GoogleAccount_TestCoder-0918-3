from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

def generate_random_filename():
    """Generates a random string suitable for a filename."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'

@app.route('/data', methods=['GET'])
def get_data():
    # Generate a random ID for the response
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    data = {
        "id": random_id,
        "message": "Hello, this is your JSON data!",
        "status": "success",
        "random_file_name": generate_random_filename() # Example of a random name
    }
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)