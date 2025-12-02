# React User UI

A production-ready React TypeScript SPA with authentication and user profile management.

## Tech Stack

- React 18 with TypeScript
- Vite for build tooling
- React Router 7 for routing
- Axios for HTTP requests
- Tailwind CSS for styling
- pnpm for package management

## Features

- **Login Page** (`/login`): Email/password authentication with token storage
- **Profile Page** (`/profile`): Protected route with user profile management
- **Protected Routes**: Automatic redirect to login for unauthenticated users
- **API Integration**: Axios with automatic Bearer token injection

## Local Development

### Prerequisites

- Node.js 20+
- pnpm (install with `npm install -g pnpm`)

### Setup

1. Install dependencies:

```bash
pnpm install
```

2. Create `.env` file:

```bash
cp .env.example .env
```

3. Set your API base URL in `.env`:

```
VITE_API_BASE_URL=http://localhost:8080
```

4. Start development server:

```bash
pnpm dev
```

The app will be available at `http://localhost:3000`

### Available Scripts

- `pnpm dev` - Start development server
- `pnpm build` - Build for production
- `pnpm preview` - Preview production build locally

## Docker

### Build Docker Image

```bash
docker build -t react-user-ui .
```

### Run Docker Container

```bash
docker run -p 8080:80 react-user-ui
```

The app will be available at `http://localhost:8080`

### Environment Variables in Docker

To set the API base URL at build time, use build args:

```bash
docker build --build-arg VITE_API_BASE_URL=https://api.example.com -t react-user-ui .
```

## API Endpoints

The application expects the following backend endpoints:

- `POST /api/login` - Login with email and password

  - Request: `{ email: string, password: string }`
  - Response: `{ token: string }`

- `GET /api/profile` - Get user profile (requires authentication)

  - Response: `{ name: string, email: string, avatarUrl: string }`

- `PUT /api/profile` - Update user profile (requires authentication)
  - Request: `{ name: string, avatarUrl: string }`
  - Response: `{ name: string, email: string, avatarUrl: string }`

All protected endpoints require `Authorization: Bearer <token>` header.

## Kubernetes Deployment

The Docker image is ready for Kubernetes deployment. Example deployment:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: react-user-ui
spec:
  replicas: 3
  selector:
    matchLabels:
      app: react-user-ui
  template:
    metadata:
      labels:
        app: react-user-ui
    spec:
      containers:
        - name: react-user-ui
          image: react-user-ui:latest
          ports:
            - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: react-user-ui
spec:
  selector:
    app: react-user-ui
  ports:
    - port: 80
      targetPort: 80
  type: LoadBalancer
```

## Project Structure

```
react-user-ui/
├── src/
│   ├── components/
│   │   └── ProtectedRoute.tsx
│   ├── lib/
│   │   ├── api.ts
│   │   └── auth.ts
│   ├── pages/
│   │   ├── Login.tsx
│   │   └── Profile.tsx
│   ├── App.tsx
│   ├── main.tsx
│   └── index.css
├── Dockerfile
├── nginx.conf
├── package.json
└── vite.config.ts
```
