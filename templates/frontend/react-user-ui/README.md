# React User UI

A production-ready React TypeScript SPA for user authentication and profile management.

## Tech Stack

- **React** with TypeScript
- **Vite** - Build tool
- **TanStack Router** - File-based routing
- **Axios** - HTTP client
- **Tailwind CSS** - Styling
- **pnpm** - Package manager

## Features

### Pages

- **`/login`** - User authentication
  - Email and password form
  - Calls `POST /api/login`
  - Stores JWT token in localStorage
- **`/profile`** - User profile management (protected)
  - Requires authentication
  - Fetches user data via `GET /api/profile`
  - Update name and avatar URL
  - Saves changes via `PUT /api/profile`

### Authentication

- Token-based authentication using JWT
- Automatic token injection in API requests via Axios interceptors
- Protected routes with authentication checks

## Getting Started

### Prerequisites

- Node.js 20+
- pnpm (install via `npm install -g pnpm`)

### Installation

```bash
pnpm install
```

### Environment Variables

Create a `.env` file in the root directory:

```bash
VITE_API_BASE_URL=http://localhost:8080
```

Or copy from the example:

```bash
cp .env.example .env
```

### Running Locally

Development mode with hot reload:

```bash
pnpm dev
```

The app will be available at `http://localhost:3000`

### Building for Production

```bash
pnpm build
```

Preview production build:

```bash
pnpm serve
```

## Docker

### Building the Docker Image

```bash
docker build -t react-user-ui:latest .
```

### Running the Docker Container

```bash
docker run -p 8080:80 react-user-ui:latest
```

The app will be available at `http://localhost:8080`

### Setting Environment Variables in Docker

To set the API base URL at runtime, you can use environment variables:

```bash
docker run -p 8080:80 -e VITE_API_BASE_URL=https://api.example.com react-user-ui:latest
```

Note: Environment variables must be set at build time for Vite. For runtime configuration, consider using a configuration file or window object approach.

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
src/
├── components/       # Reusable components
├── lib/             # Utilities and configurations
│   ├── api.ts       # Axios instance with interceptors
│   ├── auth.ts      # Authentication utilities
│   └── utils.ts     # Helper functions
├── routes/          # TanStack Router pages
│   ├── __root.tsx   # Root layout
│   ├── index.tsx    # Home page
│   ├── login.tsx    # Login page
│   └── profile.tsx  # Profile page (protected)
├── types/           # TypeScript type definitions
│   └── user.ts      # User-related types
└── main.tsx         # Application entry point
```

## API Integration

The app expects the following backend endpoints:

### POST /api/login

```json
Request:
{
  "email": "user@example.com",
  "password": "password123"
}

Response:
{
  "token": "jwt-token-here",
  "user": {
    "id": "1",
    "email": "user@example.com",
    "name": "John Doe",
    "avatarUrl": "https://example.com/avatar.jpg"
  }
}
```

### GET /api/profile

```
Headers: Authorization: Bearer <token>

Response:
{
  "id": "1",
  "email": "user@example.com",
  "name": "John Doe",
  "avatarUrl": "https://example.com/avatar.jpg"
}
```

### PUT /api/profile

```json
Headers: Authorization: Bearer <token>

Request:
{
  "name": "Jane Doe",
  "avatarUrl": "https://example.com/new-avatar.jpg"
}

Response:
{
  "id": "1",
  "email": "user@example.com",
  "name": "Jane Doe",
  "avatarUrl": "https://example.com/new-avatar.jpg"
}
```

## Scripts

- `pnpm dev` - Start development server
- `pnpm build` - Build for production
- `pnpm serve` - Preview production build
- `pnpm test` - Run tests
- `pnpm lint` - Lint code
- `pnpm format` - Format code
- `pnpm check` - Format and lint

## Additional TanStack Features

This project uses TanStack Router for file-based routing. Check out the original README sections below for more information on:

- Adding routes
- Using layouts
- Data fetching with loaders
- Integration with React Query
- State management with TanStack Store

---

## Learn More

- [TanStack Router](https://tanstack.com/router)
- [TanStack Query](https://tanstack.com/query)
- [Vite](https://vitejs.dev)
- [React](https://react.dev)
