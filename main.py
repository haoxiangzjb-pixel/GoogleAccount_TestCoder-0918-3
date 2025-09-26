from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data/")
async def receive_post_data():
    # Generate a random filename using uuid
    random_filename = f"endpoint_{uuid.uuid4().hex}.py"
    filepath = os.path.join("/workspace", random_filename)

    # Example content to save (this could be the request body or any data)
    content_to_save = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/")
async def root():
    return {"message": "Hello from a dynamically saved endpoint!"}
'''

    # Write the content to the randomly named file
    with open(filepath, "w") as f:
        f.write(content_to_save)

    return {"message": "POST request received and endpoint saved.", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
