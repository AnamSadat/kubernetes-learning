from motor.motor_asyncio import AsyncIOMotorClient
from typing import Optional
import os

mongodb_client: Optional[AsyncIOMotorClient] = None


async def connect_to_mongo():
    global mongodb_client
    # change localhost to mongo if implement k8s
    mongodb_uri = os.getenv("MONGODB_URI", "mongodb://localhost:27017")
    mongodb_client = AsyncIOMotorClient(mongodb_uri)


async def close_mongo_connection():
    global mongodb_client
    if mongodb_client:
        mongodb_client.close()


def get_database():
    db_name = os.getenv("MONGODB_DB_NAME", "notes_db")
    return mongodb_client[db_name]


def get_notes_collection():
    db = get_database()
    return db["notes"]
