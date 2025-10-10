from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns a simple JSON response."""
    return jsonify({
        "message": "Hello, this is your JSON data!",
        "status": "success",
        "data": {
            "item_id": 123,
            "name": "Sample Item"
        }
    })

if __name__ == '__main__':
    app.run(debug=True)