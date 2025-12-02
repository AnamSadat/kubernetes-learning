from fastapi import FastAPI
from contextlib import asynccontextmanager
import os

from app.db import connect_to_mongo, close_mongo_connection
from app.routes import router


@asynccontextmanager
async def lifespan(app: FastAPI):
    await connect_to_mongo()
    yield
    await close_mongo_connection()


app = FastAPI(
    title="FastAPI Notes Service",
    description="A simple notes API with MongoDB",
    version="1.0.0",
    lifespan=lifespan
)

app.include_router(router)


if __name__ == "__main__":
    import uvicorn
    port = int(os.getenv("PORT", 8000))
    uvicorn.run("app.main:app", host="0.0.0.0", port=port, reload=True)
