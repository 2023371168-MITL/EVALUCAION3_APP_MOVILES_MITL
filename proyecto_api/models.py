class Usuario:
    def __init__(self, clave, nombre, correo, password):
        self.clave = clave
        self.nombre = nombre
        self.correo = correo
        self.password = password

    def to_dict(self):
        return {
            "clave": self.clave,
            "nombre": self.nombre,
            "correo": self.correo
        }


class Paquete:
    def __init__(self, clave, direccion, estado):
        self.clave = clave
        self.direccion = direccion
        self.estado = estado

    def to_dict(self):
        return {
            "clave": self.clave,
            "direccion": self.direccion,
            "estado": self.estado
        }


class Entrega:
    def __init__(self, clave, usuario_clave, paquete_clave, foto, latitud, longitud, fecha):
        self.clave = clave
        self.usuario_clave = usuario_clave
        self.paquete_clave = paquete_clave
        self.foto = foto
        self.latitud = latitud
        self.longitud = longitud
        self.fecha = fecha

    def to_dict(self):
        return {
            "clave": self.clave,
            "usuario_clave": self.usuario_clave,
            "paquete_clave": self.paquete_clave,
            "foto": self.foto,
            "latitud": self.latitud,
            "longitud": self.longitud,
            "fecha": self.fecha
        }