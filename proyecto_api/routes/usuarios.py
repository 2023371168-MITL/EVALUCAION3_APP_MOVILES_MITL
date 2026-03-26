from fastapi import APIRouter
from sqlalchemy import text
from database import engine
from schemas import UsuarioCreate
from passlib.context import CryptContext

router = APIRouter()

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

def hash_password(password):
    return pwd_context.hash(password)


@router.post("/registro")
def registrar_usuario(user: UsuarioCreate):
    conn = engine.connect()

    password_encriptada = hash_password(user.password)

    query = text("""
        INSERT INTO usuarios (nombre, correo, password)
        VALUES (:nombre, :correo, :password)
    """)

    conn.execute(query, {
        "nombre": user.nombre,
        "correo": user.correo,
        "password": password_encriptada
    })

    conn.commit()

    return {"mensaje": "Usuario registrado"}