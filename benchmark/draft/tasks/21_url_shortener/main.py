import secrets

import uvicorn
from fastapi import FastAPI, HTTPException
from fastapi.responses import RedirectResponse
from pydantic import BaseModel, Field

app = FastAPI()
links = {}


class Link(BaseModel):
    url: str = Field(pattern="://")


@app.post("/links", status_code=201)
def shorten(link: Link):
    code = secrets.token_urlsafe(6)
    links[code] = link.url
    return {"code": code}


@app.get("/{code}")
def follow(code: str):
    if code not in links:
        raise HTTPException(404)
    return RedirectResponse(links[code])


uvicorn.run(app, port=8000)
