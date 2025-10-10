from fastapi import FastAPI

app = FastAPI()

@app.post("/data")
async def receive_data():
    return {"message": "Data received successfully!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
