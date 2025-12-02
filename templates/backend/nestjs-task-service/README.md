# NestJS Task Service

A production-ready REST API for task management built with NestJS, TypeScript, PostgreSQL, and Prisma.

## Features

- JWT-based authentication
- User registration and login
- CRUD operations for tasks
- Task status management (todo, in_progress, done)
- PostgreSQL database with Prisma ORM
- Docker support
- TypeScript

## Tech Stack

- **Framework**: NestJS
- **Language**: TypeScript
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Authentication**: JWT (Passport)
- **Validation**: class-validator
- **Runtime**: Node.js 20

## Prerequisites

- Node.js 20+
- pnpm (or npm/yarn)
- PostgreSQL
- Docker (optional)

## Getting Started

### 1. Clone and Install

```bash
pnpm install
```

### 2. Environment Variables

Create a `.env` file in the root directory:

```env
PORT=3000
DATABASE_URL=postgresql://user:password@localhost:5432/tasks_db
JWT_SECRET=your-secret-key-change-in-production
NODE_ENV=development
```

### 3. Database Setup

```bash
# Generate Prisma Client
pnpm prisma:generate

# Run migrations
pnpm prisma:migrate

# Or push schema directly (for development)
npx prisma db push
```

### 4. Run Locally

```bash
# Development mode
pnpm run start:dev

# Production mode
pnpm run build
pnpm run start:prod
```

The API will be available at `http://localhost:3000`

## Docker Deployment

### Build and Run

```bash
# Build image
docker build -t nestjs-task-service .

# Run with PostgreSQL
docker run -d \
  -p 3000:3000 \
  -e DATABASE_URL=postgresql://user:password@postgres:5432/tasks_db \
  -e JWT_SECRET=your-secret-key \
  nestjs-task-service
```

### Docker Compose (Recommended)

Create a `docker-compose.yml`:

```yaml
version: "3.8"
services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: user
      POSTGRES_PASSWORD: password
      POSTGRES_DB: tasks_db
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      DATABASE_URL: postgresql://user:password@postgres:5432/tasks_db
      JWT_SECRET: your-secret-key-change-in-production
      NODE_ENV: production
    depends_on:
      - postgres

volumes:
  postgres_data:
```

Run with:

```bash
docker-compose up -d
```

## API Endpoints

### Authentication

#### Register

```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe"
}
```

Response:

```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "name": "John Doe",
    "createdAt": "2024-01-01T00:00:00.000Z"
  },
  "access_token": "jwt-token"
}
```

#### Login

```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

Response:

```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "name": "John Doe"
  },
  "access_token": "jwt-token"
}
```

### Tasks (Protected Routes)

All task endpoints require JWT authentication:

```
Authorization: Bearer <your-jwt-token>
```

#### Get All Tasks

```http
GET /tasks
Authorization: Bearer <token>
```

#### Create Task

```http
POST /tasks
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Complete project",
  "description": "Finish the NestJS API",
  "status": "todo",
  "dueDate": "2024-12-31T23:59:59.000Z"
}
```

#### Update Task

```http
PUT /tasks/:id
Authorization: Bearer <token>
Content-Type: application/json

{
  "status": "in_progress",
  "description": "Updated description"
}
```

#### Delete Task

```http
DELETE /tasks/:id
Authorization: Bearer <token>
```

## Task Status Values

- `todo` - Task not started
- `in_progress` - Task in progress
- `done` - Task completed

## Database Schema

### User

- `id` (UUID, Primary Key)
- `email` (String, Unique)
- `password` (String, Hashed)
- `name` (String)
- `createdAt` (DateTime)
- `updatedAt` (DateTime)

### Task

- `id` (UUID, Primary Key)
- `userId` (UUID, Foreign Key)
- `title` (String)
- `description` (String, Optional)
- `status` (Enum: todo | in_progress | done)
- `dueDate` (DateTime, Optional)
- `createdAt` (DateTime)
- `updatedAt` (DateTime)

## Project Structure

```
nestjs-task-service/
├── prisma/
│   └── schema.prisma
├── src/
│   ├── auth/
│   │   ├── dto/
│   │   ├── auth.controller.ts
│   │   ├── auth.module.ts
│   │   ├── auth.service.ts
│   │   └── jwt.strategy.ts
│   ├── common/
│   │   ├── decorators/
│   │   └── guards/
│   ├── prisma/
│   │   ├── prisma.module.ts
│   │   └── prisma.service.ts
│   ├── tasks/
│   │   ├── dto/
│   │   ├── tasks.controller.ts
│   │   ├── tasks.module.ts
│   │   └── tasks.service.ts
│   ├── users/
│   │   ├── users.module.ts
│   │   └── users.service.ts
│   ├── app.module.ts
│   └── main.ts
├── Dockerfile
├── package.json
├── tsconfig.json
└── README.md
```

## Kubernetes Deployment

For Kubernetes deployment, create deployment and service manifests:

```yaml
# deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nestjs-task-service
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nestjs-task-service
  template:
    metadata:
      labels:
        app: nestjs-task-service
    spec:
      containers:
        - name: app
          image: nestjs-task-service:latest
          ports:
            - containerPort: 3000
          env:
            - name: DATABASE_URL
              valueFrom:
                secretKeyRef:
                  name: app-secrets
                  key: database-url
            - name: JWT_SECRET
              valueFrom:
                secretKeyRef:
                  name: app-secrets
                  key: jwt-secret
```

## License

MIT
