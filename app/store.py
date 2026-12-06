from app.models import Item, ItemCreate

items_db: list[Item] = [
    Item(
        id=1,
        name="Starter Notebook",
        description="A simple item to bootstrap the lab",
        price=9.99,
        in_stock=True,
    )
]


def list_items() -> list[Item]:
    return items_db


def get_item(item_id: int) -> Item | None:
    return next((item for item in items_db if item.id == item_id), None)


def create_item(payload: ItemCreate) -> Item:
    next_id = max((item.id for item in items_db), default=0) + 1
    item = Item(id=next_id, **payload.model_dump())
    items_db.append(item)
    return item
