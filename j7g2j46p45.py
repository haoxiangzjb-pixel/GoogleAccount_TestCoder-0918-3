from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uvicorn

app = FastAPI()

# Define a request body model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    """
    Accepts a POST request with JSON data containing:
    - name (str)
    - description (optional str)
    - price (float)
    - tax (optional float)
    
    Returns the received item data with an ID.
    """
    item_dict = item.dict()
    item_dict.update({"id": 123})  # Simulate an ID assignment
    return item_dict

# Health check endpoint
@app.get("/")
def read_root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)