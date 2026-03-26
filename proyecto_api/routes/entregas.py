from fastapi import APIRouter
from sqlalchemy import text
from database import engine
from schemas import Entrega

router = APIRouter()

@router.post("/entrega")
def guardar_entrega(data: Entrega):
    conn = engine.connect()

    query = text("""
        INSERT INTO entregas 
        (usuario_clave, paquete_clave, foto, latitud, longitud, direccion)
        VALUES 
        (:usuario_clave, :paquete_clave, :foto, :latitud, :longitud, :direccion)
    """)

    conn.execute(query, {
        "usuario_clave": data.usuario_clave,
        "paquete_clave": data.paquete_clave,
        "foto": data.foto,
        "latitud": data.latitud,
        "longitud": data.longitud,
        "direccion": data.direccion  # 🔥 AQUÍ ESTÁ LA CLAVE
    })

    conn.commit()

    return {"mensaje": "Entrega guardada"}