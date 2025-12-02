# Vue Notes UI

A minimal Vue 3 + TypeScript SPA for managing notes with tags and statistics.

## Features

- Create, edit, and delete notes
- Add tags to notes (comma-separated)
- View statistics (total notes and notes per tag)
- Responsive design
- Production-ready Docker setup

## Tech Stack

- Vue 3 (Composition API)
- TypeScript
- Vite
- Axios
- Nginx (for production)

## Prerequisites

- Node.js 20+
- pnpm (or npm)
- Docker (for containerized deployment)

## Development

### Install Dependencies

```bash
pnpm install
```

### Configure Environment

Create a `.env` file in the root directory:

```bash
VITE_API_BASE_URL=http://localhost:8000
```

Replace `http://localhost:8000` with your backend API URL.

### Run Development Server

```bash
pnpm dev
```

The app will be available at `http://localhost:5173`

### Build for Production

```bash
pnpm build
```

The production build will be in the `dist` directory.

## Docker

### Build Docker Image

```bash
docker build -t vue-notes-ui .
```

### Run Docker Container

```bash
docker run -p 8080:80 vue-notes-ui
```

The app will be available at `http://localhost:8080`

### Configure API URL at Runtime

To change the API URL without rebuilding, you can use environment variables with a runtime configuration approach, or rebuild with the desired `VITE_API_BASE_URL` during the build stage:

```bash
docker build --build-arg VITE_API_BASE_URL=http://your-api-url:8000 -t vue-notes-ui .
```

Note: Vite environment variables are embedded at build time. For runtime configuration in production, consider using a config.js file served by nginx or window-based configuration.

## API Endpoints

The application expects the following API endpoints:

- `GET /notes` - Fetch all notes
- `POST /notes` - Create a new note
- `PUT /notes/:id` - Update a note
- `DELETE /notes/:id` - Delete a note
- `GET /stats` - Fetch statistics

### Expected Data Structures

**Note:**

```json
{
  "id": 1,
  "title": "My Note",
  "content": "Note content here",
  "tags": ["work", "important"]
}
```

**Stats:**

```json
{
  "total_notes": 5,
  "notes_per_tag": {
    "work": 3,
    "personal": 2
  }
}
```

## Project Structure

```
vue-notes-ui/
├── src/
│   ├── components/
│   │   ├── NoteForm.vue
│   │   ├── NotesList.vue
│   │   └── Stats.vue
│   ├── api.ts
│   ├── types.ts
│   ├── App.vue
│   ├── main.ts
│   ├── style.css
│   └── vite-env.d.ts
├── Dockerfile
├── nginx.conf
├── index.html
├── package.json
├── tsconfig.json
├── vite.config.ts
└── README.md
```

## Kubernetes Deployment

For Kubernetes deployment, create appropriate manifests (Deployment, Service, Ingress) that reference the Docker image. Ensure the backend API is accessible from within the cluster or configure appropriate network policies.
