from flask import Flask, jsonify
import json
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'active',
        'items': [
            {'item_id': 1, 'name': 'Item 1', 'value': 100},
            {'item_id': 2, 'name': 'Item 2', 'value': 200},
            {'item_id': 3, 'name': 'Item 3', 'value': 300}
        ]
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask app with JSON route is running!'})

if __name__ == '__main__':
    # Run the Flask app
    app.run(debug=True, host='0.0.0.0', port=5000)