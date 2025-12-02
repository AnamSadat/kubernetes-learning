# Next.js Task UI

A minimal, production-ready Next.js 16 application for task management with authentication.

## Tech Stack

- Next.js 16 (App Router)
- TypeScript
- Tailwind CSS
- Axios for API calls

## Features

- User authentication (login)
- Task management (create, read, update, delete)
- JWT token storage
- Protected routes
- Responsive UI with Tailwind CSS

## Prerequisites

- Node.js 20 or higher
- pnpm (recommended) or npm
- Backend API running (NestJS task API)

## Environment Variables

Create a `.env.local` file in the root directory:

```env
NEXT_PUBLIC_API_BASE_URL=http://localhost:3000
```

This should point to your backend API base URL.

## Running Locally

### Install dependencies

```bash
pnpm install
# or
npm install
```

### Run development server

```bash
pnpm dev
# or
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

### Build for production

```bash
pnpm build
# or
npm run build
```

### Start production server

```bash
pnpm start
# or
npm start
```

## Running with Docker

### Build the Docker image

```bash
docker build -t nextjs-task-ui .
```

### Run the container

```bash
docker run -p 3000:3000 -e NEXT_PUBLIC_API_BASE_URL=http://localhost:3000 nextjs-task-ui
```

Replace `http://localhost:3000` with your actual backend API URL.

## API Endpoints

The application expects the following backend endpoints:

- `POST /auth/login` - Login with email and password
- `GET /tasks` - Get all tasks (requires authentication)
- `POST /tasks` - Create a new task (requires authentication)
- `PUT /tasks/:id` - Update a task (requires authentication)
- `DELETE /tasks/:id` - Delete a task (requires authentication)

## Project Structure

```
nextjs-task-ui/
├── src/
│   ├── app/
│   │   ├── login/
│   │   │   └── page.tsx
│   │   ├── tasks/
│   │   │   └── page.tsx
│   │   ├── globals.css
│   │   ├── layout.tsx
│   │   └── page.tsx
│   ├── components/
│   │   ├── Navigation.tsx
│   │   ├── TaskForm.tsx
│   │   └── TaskList.tsx
│   └── lib/
│       └── api.ts
├── Dockerfile
├── next.config.js
├── package.json
├── tailwind.config.js
├── tsconfig.json
└── README.md
```

## Deployment to Kubernetes

The Docker image is optimized for Kubernetes deployment with:

- Multi-stage build for smaller image size
- Non-root user for security
- Standalone output mode for optimal performance
- Health check ready on port 3000

Example Kubernetes deployment:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nextjs-task-ui
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nextjs-task-ui
  template:
    metadata:
      labels:
        app: nextjs-task-ui
    spec:
      containers:
        - name: nextjs-task-ui
          image: nextjs-task-ui:latest
          ports:
            - containerPort: 3000
          env:
            - name: NEXT_PUBLIC_API_BASE_URL
              value: "http://your-backend-service:3000"
```

## License

MIT
