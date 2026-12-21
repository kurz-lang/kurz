from collections import defaultdict
from pathlib import Path

import uvicorn
from fastapi import FastAPI, HTTPException
from fastapi.responses import HTMLResponse
from pydantic import BaseModel
from sqlmodel import Field, Session, SQLModel, create_engine, select


class ProductBase(SQLModel):
    name: str
    price: float
    stock: int = 0


class Product(ProductBase, table=True):
    id: int | None = Field(default=None, primary_key=True)


class CustomerBase(SQLModel):
    name: str
    email: str


class Customer(CustomerBase, table=True):
    id: int | None = Field(default=None, primary_key=True)


class Order(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    customer_id: int
    total: float = 0
    cancelled: bool = False


class Line(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    order_id: int
    product_id: int
    count: int
    price: float


class StockChange(BaseModel):
    add: int


class Wanted(BaseModel):
    product: int
    count: int


class NewOrder(BaseModel):
    customer: int
    items: list[Wanted]


engine = create_engine("sqlite:///store.db")
SQLModel.metadata.create_all(engine)
app = FastAPI()


def get_or_404(session, model, item_id):
    item = session.get(model, item_id)
    if item is None:
        raise HTTPException(404, f"there is no {model.__name__} with the id {item_id}")
    return item


@app.get("/", response_class=HTMLResponse)
def home():
    return Path("store.html").read_text(encoding="utf-8")


@app.get("/products")
def list_products(max_price: float | None = None, search: str | None = None):
    with Session(engine) as session:
        query = select(Product)
        if max_price is not None:
            query = query.where(Product.price <= max_price)
        if search is not None:
            query = query.where(Product.name.contains(search))
        return session.exec(query).all()


@app.post("/products")
def add_product(new: ProductBase):
    if not new.name.strip():
        raise HTTPException(422, "a product needs a name")
    if new.price <= 0:
        raise HTTPException(422, "the price must be above zero")
    with Session(engine) as session:
        product = Product.model_validate(new)
        session.add(product)
        session.commit()
        session.refresh(product)
        return product


@app.post("/products/{product_id}/stock")
def change_stock(product_id: int, change: StockChange):
    with Session(engine) as session:
        product = get_or_404(session, Product, product_id)
        product.stock += change.add
        if product.stock < 0:
            raise HTTPException(422, "there is not enough stock")
        session.commit()
        session.refresh(product)
        return product


@app.post("/customers")
def add_customer(new: CustomerBase):
    if "@" not in new.email:
        raise HTTPException(422, "this email address is not valid")
    with Session(engine) as session:
        if session.exec(select(Customer).where(Customer.email == new.email)).first():
            raise HTTPException(409, "this email address is already used")
        customer = Customer.model_validate(new)
        session.add(customer)
        session.commit()
        session.refresh(customer)
        return customer


@app.get("/customers/{customer_id}")
def show_customer(customer_id: int):
    with Session(engine) as session:
        customer = get_or_404(session, Customer, customer_id)
        orders = session.exec(select(Order).where(Order.customer_id == customer_id)).all()
        return {"customer": customer, "orders": orders}


@app.post("/orders")
def place_order(new: NewOrder):
    with Session(engine) as session:
        get_or_404(session, Customer, new.customer)
        if not new.items:
            raise HTTPException(422, "an order needs at least one item")
        for item in new.items:
            product = get_or_404(session, Product, item.product)
            if item.count <= 0 or item.count > product.stock:
                raise HTTPException(422, f"there are not enough of {product.name}")
        order = Order(customer_id=new.customer)
        session.add(order)
        session.flush()
        total = 0.0
        for item in new.items:
            product = session.get(Product, item.product)
            product.stock -= item.count
            session.add(Line(order_id=order.id, product_id=product.id, count=item.count, price=product.price))
            total += product.price * item.count
        # Orders of 100 or more get 10% off.
        if total >= 100:
            total = total * 0.9
        order.total = total
        session.commit()
        session.refresh(order)
        return order


@app.post("/orders/{order_id}/cancel")
def cancel_order(order_id: int):
    with Session(engine) as session:
        order = get_or_404(session, Order, order_id)
        if order.cancelled:
            raise HTTPException(409, "this order is already cancelled")
        for line in session.exec(select(Line).where(Line.order_id == order_id)):
            session.get(Product, line.product_id).stock += line.count
        order.cancelled = True
        session.commit()
        session.refresh(order)
        return order


@app.get("/sales")
def sales():
    revenue = defaultdict(float)
    with Session(engine) as session:
        query = select(Line, Product).join(Product, Line.product_id == Product.id).join(Order, Line.order_id == Order.id).where(Order.cancelled == False)
        for line, product in session.exec(query):
            revenue[product.name] += line.price * line.count
    return revenue


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
