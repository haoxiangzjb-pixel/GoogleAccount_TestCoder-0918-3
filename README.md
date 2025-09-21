# Flask JSON API

This is a simple Flask application that provides JSON endpoints.

## Files

- `flask_app_12345.py`: The main Flask application with JSON routes
- `test_flask_app.py`: Test script to verify the application works correctly

## Routes

1. `GET /` - Returns a welcome message in JSON format
2. `GET /api/data` - Returns sample data in JSON format

## Sample Response

The `/api/data` endpoint returns data in this format:

```json
{
  "message": "Hello, World!",
  "status": "success",
  "data": {
    "id": 123,
    "name": "Sample Data",
    "items": ["item1", "item2", "item3"]
  }
}
```

## How to Run

1. Install Flask: `pip install flask`
2. Run the application: `python flask_app_12345.py`
3. Access the endpoints at:
   - http://localhost:5000/
   - http://localhost:5000/api/data

## How to Test

Run the test script: `python test_flask_app.py`