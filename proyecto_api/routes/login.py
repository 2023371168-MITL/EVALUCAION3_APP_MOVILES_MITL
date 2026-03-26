from fastapi import APIRouter
from sqlalchemy import text
from database import engine
from schemas import Login
from passlib.context import CryptContext

router = APIRouter()

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

def verify_password(password, hashed):
    return pwd_context.verify(password, hashed)


@router.post("/login")
def login(user: Login):
    conn = engine.connect()

    query = text("SELECT * FROM usuarios WHERE correo = :correo")
    result = conn.execute(query, {"correo": user.correo}).fetchone()

    if result:
        if verify_password(user.password, result.password):
            return {"mensaje": "Login correcto"}

    return {"error": "Credenciales incorrectas"}