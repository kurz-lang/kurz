from collections import defaultdict

import uvicorn
from fastapi import FastAPI, HTTPException
from sqlmodel import Field, Session, SQLModel, create_engine, select


class Expense(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    person: str
    item: str
    amount: float
    paid: bool = False


class NewExpense(SQLModel):
    person: str
    item: str
    amount: float = Field(gt=0)


engine = create_engine("sqlite:///expenses.db")
SQLModel.metadata.create_all(engine)
app = FastAPI()


def find_expense(session: Session, expense_id: int) -> Expense:
    expense = session.get(Expense, expense_id)
    if expense is None:
        raise HTTPException(404, "there is no such expense")
    return expense


@app.get("/expenses")
def list_expenses():
    with Session(engine) as session:
        return session.exec(select(Expense)).all()


@app.post("/expenses")
def add_expense(new: NewExpense):
    with Session(engine) as session:
        expense = Expense.model_validate(new)
        session.add(expense)
        session.commit()
        session.refresh(expense)
        return expense


@app.post("/expenses/{expense_id}/pay")
def pay_expense(expense_id: int):
    with Session(engine) as session:
        expense = find_expense(session, expense_id)
        expense.paid = True
        session.commit()
        session.refresh(expense)
        return expense


@app.delete("/expenses/{expense_id}", status_code=204)
def remove_expense(expense_id: int):
    with Session(engine) as session:
        session.delete(find_expense(session, expense_id))
        session.commit()


@app.get("/totals")
def unpaid_totals():
    totals = defaultdict(float)
    with Session(engine) as session:
        for expense in session.exec(select(Expense).where(Expense.paid == False)):
            totals[expense.person] += expense.amount
    return totals


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
