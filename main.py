from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def receive_data(data: dict):
    # Generate a random filename using UUID
    random_filename = f"{uuid.uuid4()}.py"
    
    # Save the received data as a string to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write(f"# Data received via POST request\nreceived_data = {repr(data)}\n")
    
    return {"message": "Data saved successfully", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)