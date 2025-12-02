# FastAPI Notes Service

A production-ready FastAPI microservice for managing notes with MongoDB.

## Features

- CRUD operations for notes (title, content, tags)
- Statistics endpoint with aggregation
- Async MongoDB driver (motor)
- Docker-ready
- Kubernetes-ready

## Tech Stack

- Python 3.12
- FastAPI
- MongoDB (motor async driver)
- Uvicorn
- Pydantic v2

## Project Structure

```
fastapi-notes-service/
├── app/
│   ├── __init__.py
│   ├── main.py          # FastAPI app initialization
│   ├── models.py        # Pydantic models
│   ├── routes.py        # API endpoints
│   └── db.py            # MongoDB connection
├── Dockerfile
├── requirements.txt
├── .env.example
└── README.md
```

## Environment Variables

Create a `.env` file or set these environment variables:

```
MONGODB_URI=mongodb://mongo:27017
MONGODB_DB_NAME=notes_db
PORT=8000
```

## Running Locally

### Option 1: With Docker Compose (Recommended)

Create a `docker-compose.yml`:

```yaml
version: "3.8"

services:
  mongo:
    image: mongo:7
    ports:
      - "27017:27017"
    volumes:
      - mongo_data:/data/db

  api:
    build: .
    ports:
      - "8000:8000"
    environment:
      - MONGODB_URI=mongodb://mongo:27017
      - MONGODB_DB_NAME=notes_db
      - PORT=8000
    depends_on:
      - mongo

volumes:
  mongo_data:
```

Then run:

```bash
docker-compose up --build
```

### Option 2: Local Python Environment

1. Install dependencies:

```bash
pip install -r requirements.txt
```

2. Start MongoDB (ensure it's running on localhost:27017)

3. Run the application:

```bash
python -m app.main
```

Or with uvicorn directly:

```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## API Endpoints

### Health Check

```
GET /health
Response: {"status": "ok"}
```

### List All Notes

```
GET /notes
Response: [{"id": "...", "title": "...", "content": "...", "tags": [...], "created_at": "...", "updated_at": "..."}]
```

### Create Note

```
POST /notes
Body: {
  "title": "My Note",
  "content": "Note content here",
  "tags": ["work", "important"]
}
Response: {"id": "...", "title": "...", ...}
```

### Get Single Note

```
GET /notes/{id}
Response: {"id": "...", "title": "...", ...}
```

### Update Note

```
PUT /notes/{id}
Body: {
  "title": "Updated Title",
  "content": "Updated content",
  "tags": ["updated"]
}
Response: {"id": "...", "title": "Updated Title", ...}
```

### Delete Note

```
DELETE /notes/{id}
Response: 204 No Content
```

### Get Statistics

```
GET /stats
Response: {
  "total_notes": 10,
  "notes_per_tag": {
    "work": 5,
    "personal": 3,
    "important": 2
  }
}
```

## API Documentation

Once running, visit:

- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

## Docker Build

```bash
docker build -t fastapi-notes-service .
docker run -p 8000:8000 \
  -e MONGODB_URI=mongodb://host.docker.internal:27017 \
  -e MONGODB_DB_NAME=notes_db \
  fastapi-notes-service
```

## Kubernetes Deployment

Example deployment manifest:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: notes-service
spec:
  replicas: 3
  selector:
    matchLabels:
      app: notes-service
  template:
    metadata:
      labels:
        app: notes-service
    spec:
      containers:
        - name: notes-service
          image: fastapi-notes-service:latest
          ports:
            - containerPort: 8000
          env:
            - name: MONGODB_URI
              value: "mongodb://mongo-service:27017"
            - name: MONGODB_DB_NAME
              value: "notes_db"
            - name: PORT
              value: "8000"
---
apiVersion: v1
kind: Service
metadata:
  name: notes-service
spec:
  selector:
    app: notes-service
  ports:
    - port: 80
      targetPort: 8000
  type: LoadBalancer
```

## Example Usage

```bash
# Create a note
curl -X POST http://localhost:8000/notes \
  -H "Content-Type: application/json" \
  -d '{"title": "My First Note", "content": "Hello World", "tags": ["test"]}'

# List all notes
curl http://localhost:8000/notes

# Get stats
curl http://localhost:8000/stats
```

## License

MIT
