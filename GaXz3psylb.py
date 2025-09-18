from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import uuid

app = FastAPI()

# Define a model for our POST request data
class Item(BaseModel):
    name: str
    description: str
    price: float
    tax: float = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    # In a real application, you would save this to a database
    # For now, we'll just return the item with an ID
    item_dict = item.dict()
    item_dict["id"] = str(uuid.uuid4())
    
    if item.tax:
        item_dict["price_with_tax"] = item.price + item.tax
    else:
        item_dict["price_with_tax"] = item.price
    
    return {"item": item_dict, "message": "Item created successfully"}

# Health check endpoint
@app.get("/health")
async def health_check():
    return {"status": "OK"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)