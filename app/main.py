from fastapi import Depends, FastAPI, HTTPException, status

from app.auth import require_bearer_token
from app.models import Item, ItemCreate
from app.store import create_item, get_item, list_items

app = FastAPI(
    title="Production Ready API Learning Lab",
    version="1.0.0",
    description="Sample API used to practice design, auth, validation, and architecture.",
)


@app.get("/health")
def health_check() -> dict[str, str]:
    return {"status": "ok"}


@app.get("/items", response_model=list[Item],
         dependencies=[Depends(require_bearer_token)],)
def get_items() -> list[Item]:
    return list_items()


@app.get("/items/{item_id}", response_model=Item,
         dependencies=[Depends(require_bearer_token)],)
def get_item_by_id(item_id: int) -> Item:
    item = get_item(item_id)
    if item is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Item not found",
        )
    return item


@app.post(
    "/items",
    response_model=Item,
    status_code=status.HTTP_201_CREATED,
    dependencies=[Depends(require_bearer_token)],
)
def add_item(payload: ItemCreate) -> Item:
    return create_item(payload)
