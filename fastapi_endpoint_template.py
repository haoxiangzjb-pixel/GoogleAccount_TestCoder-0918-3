from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/")
async def handle_post_request():
    # Generate a random filename using uuid
    random_filename = f"endpoint_{uuid.uuid4().hex}.py"
    filepath = os.path.join("/workspace", random_filename)

    # Content for the new file
    file_content = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/data")
async def receive_data():
    return {"message": "Data received successfully!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''

    # Write the content to the new file
    with open(filepath, 'w') as f:
        f.write(file_content)

    return {"message": f"FastAPI endpoint created successfully!", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)