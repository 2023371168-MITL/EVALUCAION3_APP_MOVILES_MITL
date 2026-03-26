from fastapi import FastAPI
from routes import login, paquetes, entregas, usuarios

app = FastAPI()

app.include_router(login.router)
app.include_router(paquetes.router)
app.include_router(entregas.router)
app.include_router(usuarios.router)