from pydantic import BaseModel

class Login(BaseModel):
    correo: str
    password: str


class UsuarioCreate(BaseModel):
    nombre: str
    correo: str
    password: str


class Entrega(BaseModel):
    usuario_clave: int
    paquete_clave: int
    foto: str
    latitud: float
    longitud: float
    direccion: str  # 🔥 AGREGAR