from fastapi import APIRouter, HTTPException, status
from typing import List, Dict
from datetime import datetime
from bson import ObjectId

from app.models import NoteCreate, NoteUpdate, NoteResponse
from app.db import get_notes_collection

router = APIRouter()


@router.get("/health")
async def health_check():
    return {"status": "ok"}


@router.get("/notes", response_model=List[NoteResponse])
async def list_notes():
    collection = get_notes_collection()
    notes = []
    async for note in collection.find():
        note["id"] = str(note["_id"])
        notes.append(NoteResponse(**note))
    return notes


@router.post("/notes", response_model=NoteResponse, status_code=status.HTTP_201_CREATED)
async def create_note(note: NoteCreate):
    collection = get_notes_collection()
    now = datetime.utcnow()
    note_dict = note.model_dump()
    note_dict["created_at"] = now
    note_dict["updated_at"] = now
    
    result = await collection.insert_one(note_dict)
    created_note = await collection.find_one({"_id": result.inserted_id})
    created_note["id"] = str(created_note["_id"])
    
    return NoteResponse(**created_note)


@router.get("/notes/{note_id}", response_model=NoteResponse)
async def get_note(note_id: str):
    if not ObjectId.is_valid(note_id):
        raise HTTPException(status_code=400, detail="Invalid note ID")
    
    collection = get_notes_collection()
    note = await collection.find_one({"_id": ObjectId(note_id)})
    
    if not note:
        raise HTTPException(status_code=404, detail="Note not found")
    
    note["id"] = str(note["_id"])
    return NoteResponse(**note)


@router.put("/notes/{note_id}", response_model=NoteResponse)
async def update_note(note_id: str, note_update: NoteUpdate):
    if not ObjectId.is_valid(note_id):
        raise HTTPException(status_code=400, detail="Invalid note ID")
    
    collection = get_notes_collection()
    
    update_data = {k: v for k, v in note_update.model_dump().items() if v is not None}
    if not update_data:
        raise HTTPException(status_code=400, detail="No fields to update")
    
    update_data["updated_at"] = datetime.utcnow()
    
    result = await collection.update_one(
        {"_id": ObjectId(note_id)},
        {"$set": update_data}
    )
    
    if result.matched_count == 0:
        raise HTTPException(status_code=404, detail="Note not found")
    
    updated_note = await collection.find_one({"_id": ObjectId(note_id)})
    updated_note["id"] = str(updated_note["_id"])
    
    return NoteResponse(**updated_note)


@router.delete("/notes/{note_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_note(note_id: str):
    if not ObjectId.is_valid(note_id):
        raise HTTPException(status_code=400, detail="Invalid note ID")
    
    collection = get_notes_collection()
    result = await collection.delete_one({"_id": ObjectId(note_id)})
    
    if result.deleted_count == 0:
        raise HTTPException(status_code=404, detail="Note not found")
    
    return None


@router.get("/stats")
async def get_stats() -> Dict:
    collection = get_notes_collection()
    
    total_notes = await collection.count_documents({})
    
    pipeline = [
        {"$unwind": "$tags"},
        {"$group": {"_id": "$tags", "count": {"$sum": 1}}},
        {"$sort": {"count": -1}}
    ]
    
    notes_per_tag = {}
    async for doc in collection.aggregate(pipeline):
        notes_per_tag[doc["_id"]] = doc["count"]
    
    return {
        "total_notes": total_notes,
        "notes_per_tag": notes_per_tag
    }
