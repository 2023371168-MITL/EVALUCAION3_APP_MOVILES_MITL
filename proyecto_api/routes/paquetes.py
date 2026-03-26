from fastapi import APIRouter
from sqlalchemy import text
from database import engine
from models import Paquete

router = APIRouter()

@router.get("/paquetes")
def obtener_paquetes():
    conn = engine.connect()

    result = conn.execute(text("SELECT * FROM paquetes")).fetchall()

    paquetes = []
    for p in result:
        paquete = Paquete(p.clave, p.direccion, p.estado)
        paquetes.append(paquete.to_dict())

    return paquetes