from fastapi import FastAPI
import uvicorn
import random
import string

app = FastAPI()

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_part}.py"

@app.post("/save-data/")
async def save_data(data: dict):
    """Accepts a POST request and saves the data to a randomly named .py file."""
    filename = generate_random_filename()
    with open(filename, 'w') as f:
        f.write("# Data received from POST request\n")
        f.write(f"received_data = {repr(data)}\n")
    return {"message": f"Data saved successfully to {filename}", "filename": filename}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)