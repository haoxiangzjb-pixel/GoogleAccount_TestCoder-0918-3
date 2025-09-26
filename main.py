from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data/")
async def receive_post(request_data: dict):
    # Generate a random filename
    random_filename = f"request_{uuid.uuid4().hex}.json"
    
    # Save the received data to the file
    with open(random_filename, 'w') as f:
        f.write(str(request_data))
    
    return {"message": "Data received and saved", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)