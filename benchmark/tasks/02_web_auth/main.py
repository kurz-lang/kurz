import hashlib
import hmac
import os
import secrets

import uvicorn
from fastapi import Depends, FastAPI, HTTPException
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from pydantic import BaseModel, Field

app = FastAPI()
bearer = HTTPBearer()
passwords = {}
sessions = {}


class Login(BaseModel):
    email: str = Field(pattern="@")
    password: str = Field(min_length=8)


def hash_password(password, salt):
    return hashlib.scrypt(password.encode(), salt=salt, n=16384, r=8, p=1)


@app.post("/register", status_code=201)
def register(login: Login):
    if login.email in passwords:
        raise HTTPException(409)
    salt = os.urandom(16)
    passwords[login.email] = salt, hash_password(login.password, salt)
    return {"email": login.email}


@app.post("/login")
def log_in(login: Login):
    salt, expected = passwords.get(login.email, (b"", b""))
    if not hmac.compare_digest(hash_password(login.password, salt), expected):
        raise HTTPException(401)
    token = secrets.token_urlsafe(32)
    sessions[token] = login.email
    return {"token": token}


@app.get("/me")
def me(auth: HTTPAuthorizationCredentials = Depends(bearer)):
    if auth.credentials not in sessions:
        raise HTTPException(401)
    return {"email": sessions[auth.credentials]}


uvicorn.run(app, port=8000)
