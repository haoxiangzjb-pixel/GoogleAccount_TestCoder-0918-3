from flask import Flask

app = Flask(__name__)

@app.route('/data')
def get_data():
    return {
        "message": "Hello, JSON data!",
        "status": "success",
        "data": {
            "item_id": 12345,
            "description": "This is a sample data object."
        }
    }

if __name__ == '__main__':
    app.run(debug=True)