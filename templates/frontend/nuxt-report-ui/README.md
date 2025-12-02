# nuxt-report-ui

A Nuxt 4 TypeScript application for generating reports from numeric data.

## Features

- Input comma-separated numbers and iterations
- Calls backend Go service to generate report
- Displays sum, average, max, min, and duration
- Clean, responsive UI
- Production-ready Docker setup

## Prerequisites

- Node.js 20+
- pnpm (or npm/yarn)
- Docker (for containerized deployment)

## Local Development

### 1. Install Dependencies

```bash
pnpm install
```

### 2. Set Environment Variables

Create a `.env` file in the root directory:

```bash
NUXT_PUBLIC_API_BASE_URL=http://localhost:8080
```

Or export it directly:

```bash
export NUXT_PUBLIC_API_BASE_URL=http://localhost:8080
```

### 3. Run Development Server

```bash
pnpm dev
```

The application will be available at `http://localhost:3000`

## Production Build

### Build Locally

```bash
pnpm build
pnpm start
```

## Docker Deployment

### Build Docker Image

```bash
docker build -t nuxt-report-ui .
```

### Run Docker Container

```bash
docker run -p 3000:3000 \
  -e NUXT_PUBLIC_API_BASE_URL=http://backend-service:8080 \
  nuxt-report-ui
```

### Docker Compose Example

```yaml
version: "3.8"
services:
  frontend:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NUXT_PUBLIC_API_BASE_URL=http://backend:8080
    depends_on:
      - backend
```

## Kubernetes Deployment

### Example Deployment YAML

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nuxt-report-ui
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nuxt-report-ui
  template:
    metadata:
      labels:
        app: nuxt-report-ui
    spec:
      containers:
        - name: nuxt-report-ui
          image: nuxt-report-ui:latest
          ports:
            - containerPort: 3000
          env:
            - name: NUXT_PUBLIC_API_BASE_URL
              value: "http://backend-service:8080"
---
apiVersion: v1
kind: Service
metadata:
  name: nuxt-report-ui
spec:
  selector:
    app: nuxt-report-ui
  ports:
    - port: 80
      targetPort: 3000
  type: LoadBalancer
```

## Environment Variables

| Variable                   | Description          | Default                 |
| -------------------------- | -------------------- | ----------------------- |
| `NUXT_PUBLIC_API_BASE_URL` | Backend API base URL | `http://localhost:8080` |

## API Integration

The application expects a backend service with the following endpoint:

**POST /report**

Request body:

```json
{
  "items": [1, 2, 3, 4, 5],
  "iterations": 10
}
```

Response:

```json
{
  "sum": 15,
  "average": 3.0,
  "max": 5,
  "min": 1,
  "duration": "1.23ms"
}
```

## Project Structure

```
nuxt-report-ui/
├── pages/
│   └── index.vue          # Main page with form and results
├── app.vue                # Root component
├── nuxt.config.ts         # Nuxt configuration
├── tsconfig.json          # TypeScript configuration
├── package.json           # Dependencies and scripts
├── Dockerfile             # Multi-stage Docker build
├── .dockerignore          # Docker ignore rules
├── .gitignore             # Git ignore rules
├── .env.example           # Environment variables example
└── README.md              # This file
```

## License

MIT
